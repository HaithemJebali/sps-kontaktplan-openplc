/**
 * Builds OpenPLC Editor v4 projects from book recipes through the editor's own UI code path
 * (rails, placeholders, addNewElement, relayout), saves them with the editor's serializers,
 * reloads them with the project parser and transpiles them with the editor's LD -> ST transpiler.
 *
 * BOOK_RECIPES: folder of *.json recipes; BOOK_OUT: output folder.
 * @jest-environment node
 */
import { mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'

import { buildProjectFileContent } from '@root/backend/shared/project/create-project-files'
import { transpileToSt } from '@root/backend/shared/transpilers/st-transpiler'
import { fromPortShape } from '@root/backend/shared/transpilers/transpile-from-port'
import { parseProjectFiles } from '@root/backend/shared/utils/parse-project-files'
import { defaultCustomNodesStyles, nodesBuilder } from '@root/frontend/components/_atoms/graphical-editor/ladder/node-builders'
import type { BlockVariant } from '@root/frontend/components/_atoms/graphical-editor/ladder/utils/types'
import { addNewElement } from '@root/frontend/components/_molecules/graphical-editor/ladder/rung/ladder-utils/elements'
import { renderPlaceholderElements } from '@root/frontend/components/_molecules/graphical-editor/ladder/rung/ladder-utils/elements/placeholder'
import { createTestStore } from '@root/frontend/store/testing'
import { serializePouToText } from '@root/frontend/utils/PLC/pou-text-serializer'
import type { PLCPou, PLCVariable, RungLadderState } from '@root/middleware/shared/ports/types'
import { relayoutRung } from '@root/middleware/shared/utils/ladder-layout'
import type { Node } from '@xyflow/react'
import { v4 as uuidv4 } from 'uuid'

type Leaf =
  | { kind: 'contact'; var: string; variant?: string }
  | { kind: 'coil'; var: string; variant?: string }
  | { kind: 'block'; type: string; instance?: string; pins?: Record<string, string> }
type Elem = Leaf | { kind: 'par'; branches: Elem[][] }
interface RecipeRung {
  comment?: string
  series: Elem[]
}
interface RecipeVar {
  name: string
  class?: PLCVariable['class']
  type: string
  location?: string
  init?: string
  doc?: string
  flag?: 'constant' | 'retain'
}
interface RecipePou {
  name: string
  type: 'program' | 'function-block' | 'function'
  language: 'ld' | 'st'
  returnType?: string
  doc?: string
  vars: RecipeVar[]
  rungs?: RecipeRung[]
  st?: string
}
interface Recipe {
  name: string
  interval?: string
  pous: RecipePou[]
  globals?: RecipeVar[]
}

const BASE_TYPES = new Set([
  'BOOL', 'SINT', 'INT', 'DINT', 'LINT', 'USINT', 'UINT', 'UDINT', 'ULINT', 'REAL', 'LREAL', 'TIME', 'DATE',
  'TOD', 'DT', 'STRING', 'BYTE', 'WORD', 'DWORD', 'LWORD',
])

function toVariable(v: RecipeVar, fallbackClass: PLCVariable['class']): PLCVariable {
  const upper = v.type.toUpperCase()
  const variable: PLCVariable = {
    id: uuidv4(),
    name: v.name,
    class: v.class ?? fallbackClass,
    type: BASE_TYPES.has(upper)
      ? { definition: 'base-type', value: upper as never }
      : { definition: 'derived', value: v.type },
    location: v.location ?? '',
    documentation: v.doc ?? '',
    debug: false,
  } as PLCVariable
  if (v.init !== undefined) (variable as { initialValue?: string }).initialValue = v.init
  if (v.flag !== undefined) (variable as { flag?: string }).flag = v.flag
  return variable
}

let resolveBlock: (name: string, pous: RecipePou[], vars: Map<string, RecipeVar[]>) => BlockVariant

function systemResolver() {
  const store = createTestStore()
  const system = store.getState().libraries.system
  return (name: string, pous: RecipePou[], vars: Map<string, RecipeVar[]>): BlockVariant => {
    const user = pous.find((p) => p.name.toLowerCase() === name.toLowerCase() && p.type !== 'program')
    if (user) {
      const variables: BlockVariant['variables'] = (vars.get(user.name) ?? [])
        .filter((v) => v.class === 'input' || v.class === 'output' || v.class === 'inOut')
        .map((v) => ({
          name: v.name,
          class: v.class as string,
          type: { definition: BASE_TYPES.has(v.type.toUpperCase()) ? 'base-type' : 'derived', value: v.type.toUpperCase() },
        }))
      if (user.type === 'function')
        variables.push({ name: 'OUT', class: 'output', type: { definition: 'base-type', value: (user.returnType ?? 'BOOL').toUpperCase() } })
      return { name: user.name, type: user.type, variables, documentation: user.doc ?? '', extensible: false }
    }
    const pou = system.flatMap((lib) => lib.pous).find((p) => p.name.toLowerCase() === name.toLowerCase())
    if (!pou) throw new Error(`block ${name} not in library`)
    return {
      name: pou.name,
      type: pou.type,
      variables: pou.variables.map((v) => ({ name: v.name, class: v.class, type: v.type })),
      documentation: pou.documentation,
      extensible: pou.extensible ?? false,
    } as BlockVariant
  }
}

/** Places elements the way a user does: a placeholder next to (or below) a node, then the element. */
class RungRobot {
  rung: RungLadderState
  constructor(
    rungId: string,
    comment: string,
    private readonly variables: PLCVariable[],
    private readonly blockFor: (type: string) => BlockVariant,
  ) {
    const bounds: [number, number] = [300, 100]
    const { powerRail } = defaultCustomNodesStyles
    const left = nodesBuilder.powerRail({
      id: `left-rail-${rungId}`, posX: 0, posY: bounds[1] / 2 - powerRail.height / 2, connector: 'right',
      handleX: powerRail.width, handleY: bounds[1] / 2,
    })
    const right = nodesBuilder.powerRail({
      id: `right-rail-${rungId}`, posX: bounds[0], posY: bounds[1] / 2 - powerRail.height / 2, connector: 'left',
      handleX: bounds[0] - powerRail.width, handleY: bounds[1] / 2,
    })
    this.rung = {
      id: rungId, comment, defaultBounds: bounds, reactFlowViewport: bounds, selectedNodes: [],
      nodes: [left, right],
      edges: [{
        id: `e_${left.id}_${right.id}`, source: left.id, target: right.id,
        sourceHandle: left.data.handles[0].id, targetHandle: right.data.handles[0].id, type: 'smoothstep',
      }],
    } as RungLadderState
  }

  private variable(name: string): PLCVariable {
    const found = this.variables.find((v) => v.name.toLowerCase() === name.toLowerCase())
    if (!found) throw new Error(`variable ${name} not declared`)
    return found
  }

  /** Drop `leaf` on the placeholder at `position` of node `relatedId`; returns the new node id. */
  place(leaf: Leaf, relatedId: string, position: 'left' | 'right' | 'bottom'): string {
    const withPlaceholders = renderPlaceholderElements(this.rung)
    const target = withPlaceholders.find((n) => {
      if (n.type !== 'placeholder' && n.type !== 'parallelPlaceholder') return false
      const data = n.data as { relatedNode?: Node; position?: string }
      return data.relatedNode?.id === relatedId && data.position === position
    })
    if (!target) throw new Error(`no ${position} placeholder at ${relatedId} in ${this.rung.id}`)
    const rung = {
      ...this.rung,
      nodes: withPlaceholders.map((n) => (n.id === target.id ? { ...n, selected: true } : { ...n, selected: false })),
    }
    const spec =
      leaf.kind === 'block'
        ? { elementType: 'block', blockVariant: this.blockFor(leaf.type) }
        : { elementType: leaf.kind === 'contact' ? 'contact' : 'coil' }
    const result = addNewElement(rung, spec)
    if (!result.newNode) throw new Error(`element not placed at ${relatedId}`)
    const id = result.newNode.id
    let nodes = result.nodes
    nodes = nodes.map((n) => {
      if (n.id !== id) return n
      if (leaf.kind === 'contact' || leaf.kind === 'coil') {
        return { ...n, data: { ...n.data, variant: leaf.variant ?? 'default', variable: this.variable(leaf.var) } }
      }
      const variant = (n.data as { variant: BlockVariant }).variant
      const inputs = (n.data as { inputHandles: { id: string }[] }).inputHandles.map((h) => h.id)
      const outputs = (n.data as { outputHandles: { id: string }[] }).outputHandles.map((h) => h.id)
      const connectedVariables = Object.entries(leaf.pins ?? {}).map(([pin, value]) => {
        if (!variant.variables.some((v) => v.name === pin)) throw new Error(`pin ${pin} not on ${leaf.type}`)
        if (pin === inputs[0] || pin === outputs[0]) throw new Error(`pin ${pin} of ${leaf.type} is the rail connector`)
        const declared = this.variables.find((v) => v.name.toLowerCase() === value.toLowerCase())
        return { handleId: pin, type: inputs.includes(pin) ? 'input' : 'output', variable: declared ?? { name: value } }
      })
      return {
        ...n,
        data: {
          ...n.data,
          variable: leaf.instance ? this.variable(leaf.instance) : (n.data as { variable: unknown }).variable,
          connectedVariables,
        },
      }
    })
    this.rung = { ...this.rung, nodes, edges: result.edges }
    if (result.handleBranches) this.rung.handleBranches = result.handleBranches
    return id
  }

  private firstLeaf(elem: Elem): Leaf {
    if (elem.kind !== 'par') return elem
    return this.firstLeaf(elem.branches[0][0])
  }

  /** Places `elem` after node `afterId`; returns the id after which the next element goes. */
  element(elem: Elem, afterId: string): { head: string; tail: string } {
    if (elem.kind !== 'par') {
      const id = this.place(elem, afterId, 'right')
      return { head: id, tail: id }
    }
    const heads: string[] = []
    const first = elem.branches[0][0]
    if (first.kind === 'par') throw new Error('a group may not start with a group')
    heads.push(this.place(first, afterId, 'right'))
    for (let k = 1; k < elem.branches.length; k++) {
      const head = elem.branches[k][0]
      if (head.kind === 'par') throw new Error('a branch may not start with a group')
      heads.push(this.place(head, heads[k - 1], 'bottom'))
    }
    elem.branches.forEach((branch, k) => {
      let tail = heads[k]
      for (const next of branch.slice(1)) tail = this.element(next, tail).tail
    })
    // the close node of the outermost group that wraps heads[0]
    const close = this.closeAfter(heads[0])
    return { head: heads[0], tail: close }
  }

  /** The closing parallel node of the group opened just before `nodeId`. */
  private closeAfter(nodeId: string): string {
    const incoming = this.rung.edges.find((e) => e.target === nodeId)
    const open = this.rung.nodes.find((n) => n.id === incoming?.source)
    if (!open || open.type !== 'parallel') throw new Error(`no group before ${nodeId}`)
    const ref = (open.data as { parallelCloseReference?: string }).parallelCloseReference
    if (!ref) throw new Error(`open ${open.id} has no close reference`)
    return ref
  }

  build(series: Elem[]): RungLadderState {
    let after = this.rung.nodes[0].id
    for (const elem of series) after = this.element(elem, after).tail
    const src = { pouVariables: this.variables, globalVariables: [] }
    const laid = relayoutRung(this.rung, src)
    return { ...this.rung, ...laid, nodes: laid.nodes.map((n) => ({ ...n, selected: false })) }
  }
}

const folder = (type: RecipePou['type']) =>
  type === 'program' ? 'programs' : type === 'function-block' ? 'function-blocks' : 'functions'

function buildProject(recipe: Recipe, outDir: string): { st: string; warnings: readonly string[] } {
  const base = buildProjectFileContent({ language: 'ld', time: recipe.interval ?? 'T#20ms', type: 'plc-project', name: recipe.name })
  const dir = join(outDir, recipe.name)
  rmSync(dir, { recursive: true, force: true })
  for (const sub of ['devices', 'pous/programs', 'pous/function-blocks', 'pous/functions']) mkdirSync(join(dir, sub), { recursive: true })
  const globals = (recipe.globals ?? []).map((g) => toVariable(g, 'global'))
  base.project.data.configuration.resource.globalVariables = globals as never
  writeFileSync(join(dir, 'project.json'), JSON.stringify(base.project, null, 2))
  writeFileSync(join(dir, 'devices', 'configuration.json'), JSON.stringify(base.deviceConfiguration, null, 2))
  writeFileSync(join(dir, 'devices', 'pin-mapping.json'), JSON.stringify(base.devicePinMapping, null, 2))
  const varsByPou = new Map(recipe.pous.map((p) => [p.name, p.vars]))
  const raw: { relativePath: string; content: string }[] = []
  for (const pou of recipe.pous) {
    const variables = pou.vars.map((v) => toVariable(v, 'local'))
    const visible = [...variables, ...globals.map((g) => ({ ...g, class: 'external' as const }))]
    let value: unknown
    if (pou.language === 'ld') {
      const rungs = (pou.rungs ?? []).map((r) => {
        const robot = new RungRobot(`rung_${pou.name}_${uuidv4()}`, r.comment ?? '', visible, (t) => resolveBlock(t, recipe.pous, varsByPou))
        return robot.build(r.series)
      })
      value = { name: pou.name, rungs }
    } else value = pou.st ?? ''
    const flat = {
      name: pou.name,
      pouType: pou.type,
      interface: { returnType: pou.returnType, variables },
      body: { language: pou.language, value },
      documentation: pou.doc ?? '',
    } as unknown as PLCPou
    const relativePath = `pous/${folder(pou.type)}/${pou.name}.${pou.language}`
    const content = serializePouToText(flat)
    writeFileSync(join(dir, relativePath), content)
    raw.push({ relativePath, content })
  }
  // reload as the editor opens a project
  const parsed = parseProjectFiles(
    dir,
    readFileSync(join(dir, 'project.json'), 'utf8'),
    readFileSync(join(dir, 'devices', 'configuration.json'), 'utf8'),
    readFileSync(join(dir, 'devices', 'pin-mapping.json'), 'utf8'),
    raw.sort((a, b) => (a.relativePath < b.relativePath ? -1 : 1)),
    [],
    [],
  )
  const result = transpileToSt(fromPortShape(parsed.projectData))
  if (result.errors.length > 0) throw new Error(`${recipe.name}: ${result.errors.join('; ')}`)
  return { st: result.programSt ?? '', warnings: result.warnings }
}

describe('book projects', () => {
  const recipesDir = process.env.BOOK_RECIPES ?? ''
  const outDir = process.env.BOOK_OUT ?? ''
  const files = recipesDir ? readdirSync(recipesDir).filter((f) => f.endsWith('.json')).sort() : []
  beforeAll(() => {
    resolveBlock = systemResolver()
  })
  it.each(files.length ? files : ['(none)'])('%s', (file) => {
    if (file === '(none)') return
    const recipe = JSON.parse(readFileSync(join(recipesDir, file), 'utf8')) as Recipe
    const { st, warnings } = buildProject(recipe, outDir)
    writeFileSync(join(outDir, recipe.name, 'program.st'), st)
    if (warnings.length) writeFileSync(join(outDir, recipe.name, 'warnings.txt'), warnings.join('\n'))
  })
})

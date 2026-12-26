PROGRAM main
  VAR
    S1_Ein : BOOL AT %IX0.0; (* Antrieb ein *)
    Drehzahl_Soll : REAL := 1500.0; (* Enddrehzahl in 1/min *)
    Drehzahl_Ziel : REAL;
    Drehzahl_Rampe : REAL; (* an den Umrichter *)
    R1 : Rampe;
    Hochgelaufen : BOOL;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a",
      "comment": "Ziel: Solldrehzahl, solange ein",
      "defaultBounds": [
        385.4,
        90
      ],
      "reactFlowViewport": [
        385.4,
        90
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "4027073",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_c6d2788c-5238-4030-8506-ba3d9d10443e",
          "type": "contact",
          "position": {
            "x": 22.599999999999994,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 22.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 44.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2166992",
            "variable": {
              "id": "0feb5698-70a3-4719-a788-ead9b42ff899",
              "name": "S1_Ein",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.0",
              "documentation": "Antrieb ein",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
          "type": "block",
          "position": {
            "x": 191.79999999999998,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 191.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 191.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 260.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 260.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 191.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 191.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 260.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 260.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 191.79999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 260.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 69,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "1657480",
            "variant": {
              "name": "MOVE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "id": "1fdcf0e8-fa0a-4f99-965e-187883110e90",
                  "name": "Drehzahl_Soll",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "Enddrehzahl in 1/min",
                  "debug": false,
                  "initialValue": "1500.0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "118dca31-b50f-4573-bf30-3263f7306095",
                  "name": "Drehzahl_Ziel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a",
          "type": "powerRail",
          "position": {
            "x": 385.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 385.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 385.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 385.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "6355006",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_3148b5d0-4320-4b0d-8460-83e6c37956c6",
          "type": "variable",
          "position": {
            "x": 81.19999999999999,
            "y": 56
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 179.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 179.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 179.79999999999998,
                "y": 65
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "2717828",
            "variable": {
              "id": "1fdcf0e8-fa0a-4f99-965e-187883110e90",
              "name": "Drehzahl_Soll",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "Enddrehzahl in 1/min",
              "debug": false,
              "initialValue": "1500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_5482f54b-f720-42cb-800d-355274ff5fc6",
          "type": "variable",
          "position": {
            "x": 272.79999999999995,
            "y": 56
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 272.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 272.79999999999995,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 272.79999999999995,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5799193",
            "variable": {
              "id": "118dca31-b50f-4573-bf30-3263f7306095",
              "name": "Drehzahl_Ziel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a_CONTACT_c6d2788c-5238-4030-8506-ba3d9d10443e__left-rail_input",
          "source": "left-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a",
          "target": "CONTACT_c6d2788c-5238-4030-8506-ba3d9d10443e",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_c6d2788c-5238-4030-8506-ba3d9d10443e_BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a__output_EN",
          "source": "CONTACT_c6d2788c-5238-4030-8506-ba3d9d10443e",
          "target": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a_right-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a__ENO_right-rail",
          "source": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
          "target": "right-rail-rung_main_12106ed0-af70-4815-88ec-1e4f30e9432a",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_3148b5d0-4320-4b0d-8460-83e6c37956c6_BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a__output_IN",
          "source": "VARIABLE_3148b5d0-4320-4b0d-8460-83e6c37956c6",
          "target": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a_VARIABLE_5482f54b-f720-42cb-800d-355274ff5fc6__OUT_input",
          "source": "BLOCK_8da14fb8-6569-4000-b05b-f8d8d93f383a",
          "target": "VARIABLE_5482f54b-f720-42cb-800d-355274ff5fc6",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_4489434d-31a5-4e52-8a25-35566b8f727b",
      "comment": "Ziel: null, solange aus",
      "defaultBounds": [
        313.4,
        90
      ],
      "reactFlowViewport": [
        313.4,
        90
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "7762030",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_15721df7-7aa0-4e83-88b3-d22a305ff362",
          "type": "contact",
          "position": {
            "x": 22.599999999999994,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 44.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 22.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 44.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7982241",
            "variable": {
              "id": "0feb5698-70a3-4719-a788-ead9b42ff899",
              "name": "S1_Ein",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.0",
              "documentation": "Antrieb ein",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
          "type": "block",
          "position": {
            "x": 119.79999999999998,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 119.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 119.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 188.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 188.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 119.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 119.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 188.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 188.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 119.79999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 188.79999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 69,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2201540",
            "variant": {
              "name": "MOVE",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "0.0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "118dca31-b50f-4573-bf30-3263f7306095",
                  "name": "Drehzahl_Ziel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b",
          "type": "powerRail",
          "position": {
            "x": 313.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 313.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 313.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 313.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "9445485",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_6672cecc-1e92-4287-b3d8-3f9a8c026939",
          "type": "variable",
          "position": {
            "x": 81.19999999999999,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 107.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 107.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 107.79999999999998,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "9524217",
            "variable": {
              "name": "0.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_b65a608d-e774-496b-aecc-0a762e3f550b",
          "type": "variable",
          "position": {
            "x": 200.79999999999998,
            "y": 56
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 200.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 200.79999999999998,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 200.79999999999998,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4421247",
            "variable": {
              "id": "118dca31-b50f-4573-bf30-3263f7306095",
              "name": "Drehzahl_Ziel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b_CONTACT_15721df7-7aa0-4e83-88b3-d22a305ff362__left-rail_input",
          "source": "left-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b",
          "target": "CONTACT_15721df7-7aa0-4e83-88b3-d22a305ff362",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_15721df7-7aa0-4e83-88b3-d22a305ff362_BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9__output_EN",
          "source": "CONTACT_15721df7-7aa0-4e83-88b3-d22a305ff362",
          "target": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9_right-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b__ENO_right-rail",
          "source": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
          "target": "right-rail-rung_main_4489434d-31a5-4e52-8a25-35566b8f727b",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_6672cecc-1e92-4287-b3d8-3f9a8c026939_BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9__output_IN",
          "source": "VARIABLE_6672cecc-1e92-4287-b3d8-3f9a8c026939",
          "target": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9_VARIABLE_b65a608d-e774-496b-aecc-0a762e3f550b__OUT_input",
          "source": "BLOCK_28f76f4d-3a09-4adb-ba3a-d841fc4a00f9",
          "target": "VARIABLE_b65a608d-e774-496b-aecc-0a762e3f550b",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb",
      "comment": "Rampe: 500 1/min pro Sekunde",
      "defaultBounds": [
        398,
        131.2
      ],
      "reactFlowViewport": [
        398,
        131.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "8376012",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 131.2,
          "measured": {
            "width": 0,
            "height": 131.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "type": "block",
          "position": {
            "x": 124.6,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Ziel",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "Steigung",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 82
                },
                "id": "Zyklus_s",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Wert",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 64
                },
                "id": "Erreicht",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Ziel",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "Steigung",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 82
                },
                "id": "Zyklus_s",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Wert",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 266.2,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 64
                },
                "id": "Erreicht",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 124.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 266.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 141.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9422153",
            "variant": {
              "name": "Rampe",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ziel",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Steigung",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Zyklus_s",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Wert",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Erreicht",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "Sollwertrampe für Drehzahl oder Temperatur",
              "extensible": false
            },
            "variable": {
              "id": "960e42f6-005e-4e5c-b222-9cd8579f3e57",
              "name": "R1",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Rampe"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "Ziel",
                "type": "input",
                "variable": {
                  "id": "118dca31-b50f-4573-bf30-3263f7306095",
                  "name": "Drehzahl_Ziel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Steigung",
                "type": "input",
                "variable": {
                  "name": "500.0"
                }
              },
              {
                "handleId": "Zyklus_s",
                "type": "input",
                "variable": {
                  "name": "0.02"
                }
              },
              {
                "handleId": "Wert",
                "type": "output",
                "variable": {
                  "id": "08edd89a-8fbc-4a0c-ad43-9d9789391831",
                  "name": "Drehzahl_Rampe",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "an den Umrichter",
                  "debug": false
                }
              },
              {
                "handleId": "Erreicht",
                "type": "output",
                "variable": {
                  "id": "57268975-9019-4425-abbc-3626fc9f9a4a",
                  "name": "Hochgelaufen",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 141.6,
          "height": 95,
          "measured": {
            "width": 141.6,
            "height": 95
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb",
          "type": "powerRail",
          "position": {
            "x": 398,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 398,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 398,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 398,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "10376353",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 131.2,
          "measured": {
            "width": 0,
            "height": 131.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_f9092aa0-42f7-43b8-9b6c-d6820ccd7708",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 61.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 112.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "6442525",
            "variable": {
              "id": "118dca31-b50f-4573-bf30-3263f7306095",
              "name": "Drehzahl_Ziel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
              "handleId": "Ziel",
              "variableType": {
                "name": "Ziel",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "REAL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_e3e72328-745f-4b4f-9c4a-505522ad0367",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 79.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 112.6,
                "y": 88.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "7166924",
            "variable": {
              "name": "500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
              "handleId": "Steigung",
              "variableType": {
                "name": "Steigung",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "REAL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_58a79664-78d5-4721-a3c5-5d43c06e4c57",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 97.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 112.6,
                "y": 106.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "10744247",
            "variable": {
              "name": "0.02"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
              "handleId": "Zyklus_s",
              "variableType": {
                "name": "Zyklus_s",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "REAL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_11472730-0f7e-40c8-bb44-0ee100700188",
          "type": "variable",
          "position": {
            "x": 278.2,
            "y": 61.2
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 278.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 278.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 278.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "7269880",
            "variable": {
              "id": "08edd89a-8fbc-4a0c-ad43-9d9789391831",
              "name": "Drehzahl_Rampe",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "an den Umrichter",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
              "handleId": "Wert",
              "variableType": {
                "name": "Wert",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "REAL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_f51d7799-30f3-49d8-8012-c7b18038e0a5",
          "type": "variable",
          "position": {
            "x": 278.2,
            "y": 79.2
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 278.2,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 278.2,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 278.2,
                "y": 88.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4959160",
            "variable": {
              "id": "57268975-9019-4425-abbc-3626fc9f9a4a",
              "name": "Hochgelaufen",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
              "handleId": "Erreicht",
              "variableType": {
                "name": "Erreicht",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd__left-rail_EN",
          "source": "left-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb",
          "target": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd_right-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb__ENO_right-rail",
          "source": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "target": "right-rail-rung_main_6e5c597b-7cf5-4e90-ba35-1ffe35e427cb",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_f9092aa0-42f7-43b8-9b6c-d6820ccd7708_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd__output_Ziel",
          "source": "VARIABLE_f9092aa0-42f7-43b8-9b6c-d6820ccd7708",
          "target": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "sourceHandle": "output",
          "targetHandle": "Ziel"
        },
        {
          "id": "e_VARIABLE_e3e72328-745f-4b4f-9c4a-505522ad0367_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd__output_Steigung",
          "source": "VARIABLE_e3e72328-745f-4b4f-9c4a-505522ad0367",
          "target": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "sourceHandle": "output",
          "targetHandle": "Steigung"
        },
        {
          "id": "e_VARIABLE_58a79664-78d5-4721-a3c5-5d43c06e4c57_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd__output_Zyklus_s",
          "source": "VARIABLE_58a79664-78d5-4721-a3c5-5d43c06e4c57",
          "target": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "sourceHandle": "output",
          "targetHandle": "Zyklus_s"
        },
        {
          "id": "e_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd_VARIABLE_11472730-0f7e-40c8-bb44-0ee100700188__Wert_input",
          "source": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "target": "VARIABLE_11472730-0f7e-40c8-bb44-0ee100700188",
          "sourceHandle": "Wert",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd_VARIABLE_f51d7799-30f3-49d8-8012-c7b18038e0a5__Erreicht_input",
          "source": "BLOCK_ad38ee9e-4147-4a0c-8c09-a0da5f90b9cd",
          "target": "VARIABLE_f51d7799-30f3-49d8-8012-c7b18038e0a5",
          "sourceHandle": "Erreicht",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
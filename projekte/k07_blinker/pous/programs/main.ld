PROGRAM main
  VAR
    H2_Stoerung : BOOL AT %QX0.0; (* blinkt *)
    S1 : BOOL AT %IX0.0; (* Störung steht an *)
    Takt : BOOL; (* Blinktakt 1 Hz *)
    Pause_um : BOOL; (* Ende der Dunkelphase *)
    T_Hell : TON;
    T_Dunkel : TON;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266",
      "comment": "Hellphase",
      "defaultBounds": [
        330.8,
        95.2
      ],
      "reactFlowViewport": [
        330.8,
        95.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266",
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
            "numericId": "9111339",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_1e0b4b35-c942-418f-9dee-aa78f5fc3a8d",
          "type": "contact",
          "position": {
            "x": 29.799999999999997,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 29.799999999999997,
                  "y": 52.2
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
                  "x": 51.8,
                  "y": 52.2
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
                  "x": 29.799999999999997,
                  "y": 52.2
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
                  "x": 51.8,
                  "y": 52.2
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
                "x": 29.799999999999997,
                "y": 52.2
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
                "x": 51.8,
                "y": 52.2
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
            "numericId": "9811156",
            "variable": {
              "id": "80b8fd39-3c89-4ac3-ab1c-85956d09ec8a",
              "name": "Pause_um",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Ende der Dunkelphase",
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
          "id": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
          "type": "block",
          "position": {
            "x": 163,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 163,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 163,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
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
                  "x": 225.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 225.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                  "x": 163,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 163,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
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
                  "x": 225.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 225.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                "x": 163,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "IN",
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
                "x": 225.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4946587",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "documentation": "The on-delay timer can be used to delay setting an output true, for fixed period after an input becomes true.",
              "extensible": false
            },
            "variable": {
              "id": "a7037108-7d7c-43ce-9bc4-467216b58e41",
              "name": "T_Hell",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "TON"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#500ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_a3a43fcf-691c-43d1-a47a-12c6db93a4b2",
          "type": "coil",
          "position": {
            "x": 293.4,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 293.4,
                  "y": 52.2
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
                  "x": 315.4,
                  "y": 52.2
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
                  "x": 293.4,
                  "y": 52.2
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
                  "x": 315.4,
                  "y": 52.2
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
                "x": 293.4,
                "y": 52.2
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
                "x": 315.4,
                "y": 52.2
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
            "numericId": "5455752",
            "variable": {
              "id": "2f86c1cd-76a2-408b-9d1c-3c46aeeee0e3",
              "name": "Takt",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Blinktakt 1 Hz",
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
          "id": "right-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266",
          "type": "powerRail",
          "position": {
            "x": 330.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 330.8,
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
                  "x": 330.8,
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
                "x": 330.8,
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
            "numericId": "2449628",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_8314b3a0-239b-48d1-ac2d-1469318c1be4",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 61.2
          },
          "width": 55.400000000000006,
          "height": 18,
          "measured": {
            "width": 55.400000000000006,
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
                  "x": 151,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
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
                  "x": 151,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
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
                "x": 151,
                "y": 70.2
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "4463261",
            "variable": {
              "name": "T#500ms"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
              "handleId": "PT",
              "variableType": {
                "name": "PT",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "VARIABLE_e00c6c0b-2cb4-45a5-ae45-e050980d8f18",
          "type": "variable",
          "position": {
            "x": 237.4,
            "y": 61.2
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 237.4,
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
                  "x": 237.4,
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
                "x": 237.4,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8071096",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
              "handleId": "ET",
              "variableType": {
                "name": "ET",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "e_left-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266_CONTACT_1e0b4b35-c942-418f-9dee-aa78f5fc3a8d__left-rail_input",
          "source": "left-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266",
          "target": "CONTACT_1e0b4b35-c942-418f-9dee-aa78f5fc3a8d",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_1e0b4b35-c942-418f-9dee-aa78f5fc3a8d_BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9__output_IN",
          "source": "CONTACT_1e0b4b35-c942-418f-9dee-aa78f5fc3a8d",
          "target": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9_COIL_a3a43fcf-691c-43d1-a47a-12c6db93a4b2__Q_input",
          "source": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
          "target": "COIL_a3a43fcf-691c-43d1-a47a-12c6db93a4b2",
          "sourceHandle": "Q",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_a3a43fcf-691c-43d1-a47a-12c6db93a4b2_right-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266__output_right-rail",
          "source": "COIL_a3a43fcf-691c-43d1-a47a-12c6db93a4b2",
          "target": "right-rail-rung_main_cbb8a8b6-c2d7-4eda-bc2d-3238f60d9266",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_8314b3a0-239b-48d1-ac2d-1469318c1be4_BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9__output_PT",
          "source": "VARIABLE_8314b3a0-239b-48d1-ac2d-1469318c1be4",
          "target": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
          "sourceHandle": "output",
          "targetHandle": "PT"
        },
        {
          "id": "e_BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9_VARIABLE_e00c6c0b-2cb4-45a5-ae45-e050980d8f18__ET_input",
          "source": "BLOCK_3f99079e-4675-4379-a6af-a6cd2e1588b9",
          "target": "VARIABLE_e00c6c0b-2cb4-45a5-ae45-e050980d8f18",
          "sourceHandle": "ET",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7",
      "comment": "Dunkelphase",
      "defaultBounds": [
        330.79999999999995,
        95.2
      ],
      "reactFlowViewport": [
        330.79999999999995,
        95.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7",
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
            "numericId": "1726957",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_93a1d006-e35b-4615-b294-5c114791311c",
          "type": "contact",
          "position": {
            "x": 15.399999999999999,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 15.399999999999999,
                  "y": 52.2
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
                  "x": 37.4,
                  "y": 52.2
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
                  "x": 15.399999999999999,
                  "y": 52.2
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
                  "x": 37.4,
                  "y": 52.2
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
                "x": 15.399999999999999,
                "y": 52.2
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
                "x": 37.4,
                "y": 52.2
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
            "numericId": "7267423",
            "variable": {
              "id": "2f86c1cd-76a2-408b-9d1c-3c46aeeee0e3",
              "name": "Takt",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Blinktakt 1 Hz",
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
          "id": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
          "type": "block",
          "position": {
            "x": 134.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 134.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 134.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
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
                  "x": 196.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 196.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                  "x": 134.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 134.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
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
                  "x": 196.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 196.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                "x": 134.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "IN",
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
                "x": 196.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "3280862",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "documentation": "The on-delay timer can be used to delay setting an output true, for fixed period after an input becomes true.",
              "extensible": false
            },
            "variable": {
              "id": "9f573cb9-671f-4b9c-967c-6ffa60940ec0",
              "name": "T_Dunkel",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "TON"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#500ms"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_faa4775e-2947-431c-bd48-02ecc371dea1",
          "type": "coil",
          "position": {
            "x": 279,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 279,
                  "y": 52.2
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
                  "x": 301,
                  "y": 52.2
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
                  "x": 279,
                  "y": 52.2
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
                  "x": 301,
                  "y": 52.2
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
                "x": 279,
                "y": 52.2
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
                "x": 301,
                "y": 52.2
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
            "numericId": "9591250",
            "variable": {
              "id": "80b8fd39-3c89-4ac3-ab1c-85956d09ec8a",
              "name": "Pause_um",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Ende der Dunkelphase",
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
          "id": "right-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7",
          "type": "powerRail",
          "position": {
            "x": 330.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 330.79999999999995,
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
                  "x": 330.79999999999995,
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
                "x": 330.79999999999995,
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
            "numericId": "3401824",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_2f62e5dc-39a6-4160-a3ea-28e3ffc86972",
          "type": "variable",
          "position": {
            "x": 66.79999999999998,
            "y": 61.2
          },
          "width": 55.400000000000006,
          "height": 18,
          "measured": {
            "width": 55.400000000000006,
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
                  "x": 122.19999999999999,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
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
                  "x": 122.19999999999999,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 55.400000000000006,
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
                "x": 122.19999999999999,
                "y": 70.2
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "5805306",
            "variable": {
              "name": "T#500ms"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
              "handleId": "PT",
              "variableType": {
                "name": "PT",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "VARIABLE_fc91aeee-d6dd-4650-920a-8a4783f4773f",
          "type": "variable",
          "position": {
            "x": 208.6,
            "y": 61.2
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 208.6,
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
                  "x": 208.6,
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
                "x": 208.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1549651",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
              "handleId": "ET",
              "variableType": {
                "name": "ET",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "e_left-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7_CONTACT_93a1d006-e35b-4615-b294-5c114791311c__left-rail_input",
          "source": "left-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7",
          "target": "CONTACT_93a1d006-e35b-4615-b294-5c114791311c",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_93a1d006-e35b-4615-b294-5c114791311c_BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901__output_IN",
          "source": "CONTACT_93a1d006-e35b-4615-b294-5c114791311c",
          "target": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901_COIL_faa4775e-2947-431c-bd48-02ecc371dea1__Q_input",
          "source": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
          "target": "COIL_faa4775e-2947-431c-bd48-02ecc371dea1",
          "sourceHandle": "Q",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_faa4775e-2947-431c-bd48-02ecc371dea1_right-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7__output_right-rail",
          "source": "COIL_faa4775e-2947-431c-bd48-02ecc371dea1",
          "target": "right-rail-rung_main_0d925700-83f7-46e8-8fcb-e739d12a8fd7",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_2f62e5dc-39a6-4160-a3ea-28e3ffc86972_BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901__output_PT",
          "source": "VARIABLE_2f62e5dc-39a6-4160-a3ea-28e3ffc86972",
          "target": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
          "sourceHandle": "output",
          "targetHandle": "PT"
        },
        {
          "id": "e_BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901_VARIABLE_fc91aeee-d6dd-4650-920a-8a4783f4773f__ET_input",
          "source": "BLOCK_208cd440-c058-4c79-bf32-edf6c18cd901",
          "target": "VARIABLE_fc91aeee-d6dd-4650-920a-8a4783f4773f",
          "sourceHandle": "ET",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_311d6abd-d553-43c6-b083-c6b706d20a57",
      "comment": "Leuchte blinkt bei Störung",
      "defaultBounds": [
        216,
        69
      ],
      "reactFlowViewport": [
        216,
        69
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57",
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
            "numericId": "10848362",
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
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_f1b39306-82e7-415d-982f-8d6b6d295af2",
          "type": "contact",
          "position": {
            "x": 19,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 19,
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
                  "x": 41,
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
                  "x": 19,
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
                  "x": 41,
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
                "x": 19,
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
                "x": 41,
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
            "numericId": "4662867",
            "variable": {
              "id": "a362072d-4499-4512-9551-9e9e6c7c0a0a",
              "name": "S1",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.0",
              "documentation": "Störung steht an",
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
          "id": "CONTACT_f1386f79-156b-45e3-80ab-a6bf36b1d02a",
          "type": "contact",
          "position": {
            "x": 75.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 75.4,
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
                  "x": 97.4,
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
                  "x": 75.4,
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
                  "x": 97.4,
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
                "x": 75.4,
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
                "x": 97.4,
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
            "numericId": "10702367",
            "variable": {
              "id": "2f86c1cd-76a2-408b-9d1c-3c46aeeee0e3",
              "name": "Takt",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Blinktakt 1 Hz",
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
          "id": "COIL_6e497d95-4c7a-4d5e-b250-84e77c93cf91",
          "type": "coil",
          "position": {
            "x": 153.39999999999998,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 153.39999999999998,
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
                  "x": 175.39999999999998,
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
                  "x": 153.39999999999998,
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
                  "x": 175.39999999999998,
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
                "x": 153.39999999999998,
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
                "x": 175.39999999999998,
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
            "numericId": "8740490",
            "variable": {
              "id": "ed283f30-1845-495b-a4ad-271639bd5b8d",
              "name": "H2_Stoerung",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%QX0.0",
              "documentation": "blinkt",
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
          "id": "right-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57",
          "type": "powerRail",
          "position": {
            "x": 216,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 216,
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
                  "x": 216,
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
                "x": 216,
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
            "numericId": "10182143",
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
          "height": 69,
          "measured": {
            "width": 0,
            "height": 69
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57_CONTACT_f1b39306-82e7-415d-982f-8d6b6d295af2__left-rail_input",
          "source": "left-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57",
          "target": "CONTACT_f1b39306-82e7-415d-982f-8d6b6d295af2",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f1b39306-82e7-415d-982f-8d6b6d295af2_CONTACT_f1386f79-156b-45e3-80ab-a6bf36b1d02a__output_input",
          "source": "CONTACT_f1b39306-82e7-415d-982f-8d6b6d295af2",
          "target": "CONTACT_f1386f79-156b-45e3-80ab-a6bf36b1d02a",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f1386f79-156b-45e3-80ab-a6bf36b1d02a_COIL_6e497d95-4c7a-4d5e-b250-84e77c93cf91__output_input",
          "source": "CONTACT_f1386f79-156b-45e3-80ab-a6bf36b1d02a",
          "target": "COIL_6e497d95-4c7a-4d5e-b250-84e77c93cf91",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_6e497d95-4c7a-4d5e-b250-84e77c93cf91_right-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57__output_right-rail",
          "source": "COIL_6e497d95-4c7a-4d5e-b250-84e77c93cf91",
          "target": "right-rail-rung_main_311d6abd-d553-43c6-b083-c6b706d20a57",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    }
  ]
}
END_PROGRAM
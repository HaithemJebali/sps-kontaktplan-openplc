PROGRAM main
  VAR
    Soll_Eingabe : REAL; (* vom Bediener *)
    Soll_g : REAL;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8",
      "comment": "Sollgewicht auf 100…900 g begrenzen",
      "defaultBounds": [
        280.4,
        115
      ],
      "reactFlowViewport": [
        280.4,
        115
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8",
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
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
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
            "numericId": "7738592",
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
          "height": 115,
          "measured": {
            "width": 0,
            "height": 115
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "type": "block",
          "position": {
            "x": 117.39999999999999,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 36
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
                  "x": 117.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Wert",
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
                  "x": 117.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "Min",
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
                  "x": 117.39999999999999,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 82
                },
                "id": "Max",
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
                  "x": 206.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 88.8,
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
                  "x": 206.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 88.8,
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
                  "x": 117.39999999999999,
                  "y": 36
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
                  "x": 117.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Wert",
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
                  "x": 117.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "Min",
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
                  "x": 117.39999999999999,
                  "y": 90
                },
                "relPosition": {
                  "x": 0,
                  "y": 82
                },
                "id": "Max",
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
                  "x": 206.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 88.8,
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
                  "x": 206.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 88.8,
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
                "x": 117.39999999999999,
                "y": 36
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
                "x": 206.2,
                "y": 36
              },
              "relPosition": {
                "x": 88.8,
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
            "numericId": "8872396",
            "variant": {
              "name": "Begrenzen",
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
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Wert",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Min",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Max",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                }
              ],
              "documentation": "Wert auf Min…Max begrenzen",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "Wert",
                "type": "input",
                "variable": {
                  "id": "c306999c-c48b-4b15-a48e-419dc16ee9cd",
                  "name": "Soll_Eingabe",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "vom Bediener",
                  "debug": false
                }
              },
              {
                "handleId": "Min",
                "type": "input",
                "variable": {
                  "name": "100.0"
                }
              },
              {
                "handleId": "Max",
                "type": "input",
                "variable": {
                  "name": "900.0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "d3581d48-e85b-450b-befc-e44d2b5f2919",
                  "name": "Soll_g",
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
          "width": 88.8,
          "height": 95,
          "measured": {
            "width": 88.8,
            "height": 95
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8",
          "type": "powerRail",
          "position": {
            "x": 280.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 280.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                  "x": 280.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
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
                "x": 280.4,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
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
            "numericId": "7529611",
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
          "height": 115,
          "measured": {
            "width": 0,
            "height": 115
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_f740de45-0abb-4afb-b008-8224eb2753bb",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                "x": 105.39999999999999,
                "y": 54
              },
              "relPosition": {
                "x": 91.39999999999999,
                "y": 9
              }
            },
            "numericId": "2311948",
            "variable": {
              "id": "c306999c-c48b-4b15-a48e-419dc16ee9cd",
              "name": "Soll_Eingabe",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "vom Bediener",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
              "handleId": "Wert",
              "variableType": {
                "name": "Wert",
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
          "id": "VARIABLE_eded0ac7-58cd-49d6-ba18-6a33c7d5f1fa",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                "x": 105.39999999999999,
                "y": 72
              },
              "relPosition": {
                "x": 91.39999999999999,
                "y": 9
              }
            },
            "numericId": "10254708",
            "variable": {
              "name": "100.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
              "handleId": "Min",
              "variableType": {
                "name": "Min",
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
          "id": "VARIABLE_835a1c54-b243-4ed9-995b-22267acfec26",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 81
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 90
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                  "x": 105.39999999999999,
                  "y": 90
                },
                "relPosition": {
                  "x": 91.39999999999999,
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
                "x": 105.39999999999999,
                "y": 90
              },
              "relPosition": {
                "x": 91.39999999999999,
                "y": 9
              }
            },
            "numericId": "4446658",
            "variable": {
              "name": "900.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
              "handleId": "Max",
              "variableType": {
                "name": "Max",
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
          "id": "VARIABLE_2ea63c89-4544-468e-b6de-8fe0c1191c95",
          "type": "variable",
          "position": {
            "x": 218.2,
            "y": 45
          },
          "width": 48.199999999999996,
          "height": 18,
          "measured": {
            "width": 48.199999999999996,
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
                  "x": 218.2,
                  "y": 54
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
                  "x": 218.2,
                  "y": 54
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
                "x": 218.2,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4081937",
            "variable": {
              "id": "d3581d48-e85b-450b-befc-e44d2b5f2919",
              "name": "Soll_g",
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
              "id": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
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
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19__left-rail_EN",
          "source": "left-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8",
          "target": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19_right-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8__ENO_right-rail",
          "source": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "target": "right-rail-rung_main_cd1c1ad1-5067-4141-851f-c6c3f515b3a8",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_f740de45-0abb-4afb-b008-8224eb2753bb_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19__output_Wert",
          "source": "VARIABLE_f740de45-0abb-4afb-b008-8224eb2753bb",
          "target": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "sourceHandle": "output",
          "targetHandle": "Wert"
        },
        {
          "id": "e_VARIABLE_eded0ac7-58cd-49d6-ba18-6a33c7d5f1fa_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19__output_Min",
          "source": "VARIABLE_eded0ac7-58cd-49d6-ba18-6a33c7d5f1fa",
          "target": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "sourceHandle": "output",
          "targetHandle": "Min"
        },
        {
          "id": "e_VARIABLE_835a1c54-b243-4ed9-995b-22267acfec26_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19__output_Max",
          "source": "VARIABLE_835a1c54-b243-4ed9-995b-22267acfec26",
          "target": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "sourceHandle": "output",
          "targetHandle": "Max"
        },
        {
          "id": "e_BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19_VARIABLE_2ea63c89-4544-468e-b6de-8fe0c1191c95__OUT_input",
          "source": "BLOCK_3e0a065f-6b9c-44df-9f89-edf1f1001b19",
          "target": "VARIABLE_2ea63c89-4544-468e-b6de-8fe0c1191c95",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
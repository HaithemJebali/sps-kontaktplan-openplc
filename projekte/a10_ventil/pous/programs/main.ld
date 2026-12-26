PROGRAM main
  VAR
    S1_Auf : BOOL AT %IX0.0;
    B1_Ist_auf : BOOL AT %IX0.1;
    B2_Ist_zu : BOOL AT %IX0.2;
    Y1_Ventil : BOOL AT %QX0.0;
    H1_Stoerung : BOOL AT %QX0.1;
    V1 : Ventil;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0",
      "comment": "Ventil",
      "defaultBounds": [
        510.8,
        170.2
      ],
      "reactFlowViewport": [
        510.8,
        170.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0",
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
            "numericId": "7809075",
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
          "height": 170.2,
          "measured": {
            "width": 0,
            "height": 170.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_23a3d454-1144-4dcc-9595-df4f3e95116a",
          "type": "contact",
          "position": {
            "x": 22.599999999999994,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 22.599999999999994,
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
                  "x": 44.599999999999994,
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
                  "x": 22.599999999999994,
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
                  "x": 44.599999999999994,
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
                "x": 22.599999999999994,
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
                "x": 44.599999999999994,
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
            "numericId": "10711208",
            "variable": {
              "id": "e9afe755-8d29-4d5e-9c21-26605005c57d",
              "name": "S1_Auf",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.0",
              "documentation": "",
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
          "id": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "type": "block",
          "position": {
            "x": 170.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 170.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "Auf",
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
                  "x": 170.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Freigabe",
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
                  "x": 170.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "Ist_auf",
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
                  "x": 170.2,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "Ist_zu",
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
                  "x": 311.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "Befehl",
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
                  "x": 311.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Stoerung",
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
                  "x": 170.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "Auf",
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
                  "x": 170.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "Freigabe",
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
                  "x": 170.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "Ist_auf",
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
                  "x": 170.2,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "Ist_zu",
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
                  "x": 311.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "Befehl",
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
                  "x": 311.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Stoerung",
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
                "x": 170.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "Auf",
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
                "x": 311.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 141.6,
                "y": 28
              },
              "id": "Befehl",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "7899681",
            "variant": {
              "name": "Ventil",
              "type": "function-block",
              "variables": [
                {
                  "name": "Auf",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Freigabe",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ist_auf",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ist_zu",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Befehl",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Stoerung",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "Ventil mit Endlagenüberwachung",
              "extensible": false
            },
            "variable": {
              "id": "a2d1d9d6-f84b-441e-905e-e5aab0915cfd",
              "name": "V1",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Ventil"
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
                "handleId": "Freigabe",
                "type": "input",
                "variable": {
                  "name": "TRUE"
                }
              },
              {
                "handleId": "Ist_auf",
                "type": "input",
                "variable": {
                  "id": "d6e3bd46-c84f-4e6e-8bef-75f202519e83",
                  "name": "B1_Ist_auf",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.1",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Ist_zu",
                "type": "input",
                "variable": {
                  "id": "655dbdcc-e134-4482-8f17-1b8ac806582c",
                  "name": "B2_Ist_zu",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.2",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Stoerung",
                "type": "output",
                "variable": {
                  "id": "bef7f2eb-5023-4213-86c8-15de78dade04",
                  "name": "H1_Stoerung",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.1",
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
          "height": 134,
          "measured": {
            "width": 141.6,
            "height": 134
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_3814c3d3-8746-462c-9f4c-275610cf1fbe",
          "type": "coil",
          "position": {
            "x": 455.4,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 455.4,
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
                  "x": 477.4,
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
                  "x": 455.4,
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
                  "x": 477.4,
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
                "x": 455.4,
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
                "x": 477.4,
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
            "numericId": "8884097",
            "variable": {
              "id": "b9aa6862-6430-4015-b3b3-38e9c9382fa7",
              "name": "Y1_Ventil",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%QX0.0",
              "documentation": "",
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
          "id": "right-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0",
          "type": "powerRail",
          "position": {
            "x": 510.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 510.8,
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
                  "x": 510.8,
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
                "x": 510.8,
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
            "numericId": "3527103",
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
          "height": 170.2,
          "measured": {
            "width": 0,
            "height": 170.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_af2c0f30-6cab-471d-a0d3-a96e01e74333",
          "type": "variable",
          "position": {
            "x": 81.19999999999999,
            "y": 61.2
          },
          "width": 77,
          "height": 18,
          "measured": {
            "width": 77,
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
                  "x": 158.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 77,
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
                  "x": 158.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 77,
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
                "x": 158.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "4673334",
            "variable": {
              "name": "TRUE"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
              "handleId": "Freigabe",
              "variableType": {
                "name": "Freigabe",
                "class": "input",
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
        },
        {
          "id": "VARIABLE_78be3e00-5bf5-43cb-a6e0-2a1619be33f1",
          "type": "variable",
          "position": {
            "x": 81.19999999999999,
            "y": 92.2
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 158.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 77,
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
                  "x": 158.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 77,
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
                "x": 158.2,
                "y": 101.2
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "3403616",
            "variable": {
              "id": "d6e3bd46-c84f-4e6e-8bef-75f202519e83",
              "name": "B1_Ist_auf",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.1",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
              "handleId": "Ist_auf",
              "variableType": {
                "name": "Ist_auf",
                "class": "input",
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
        },
        {
          "id": "VARIABLE_dc1ad543-98fe-4b9a-867a-3633ebf2ce0d",
          "type": "variable",
          "position": {
            "x": 81.19999999999999,
            "y": 123.19999999999999
          },
          "width": 77,
          "height": 31,
          "measured": {
            "width": 77,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 158.2,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 77,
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
                  "x": 158.2,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 77,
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
                "x": 158.2,
                "y": 132.2
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "7083449",
            "variable": {
              "id": "655dbdcc-e134-4482-8f17-1b8ac806582c",
              "name": "B2_Ist_zu",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.2",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
              "handleId": "Ist_zu",
              "variableType": {
                "name": "Ist_zu",
                "class": "input",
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
        },
        {
          "id": "VARIABLE_7f3b852c-4bb0-44e1-a803-7e2adfd7bea6",
          "type": "variable",
          "position": {
            "x": 323.79999999999995,
            "y": 61.2
          },
          "width": 84.19999999999999,
          "height": 31,
          "measured": {
            "width": 84.19999999999999,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 323.79999999999995,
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
                  "x": 323.79999999999995,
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
                "x": 323.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8321934",
            "variable": {
              "id": "bef7f2eb-5023-4213-86c8-15de78dade04",
              "name": "H1_Stoerung",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%QX0.1",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
              "handleId": "Stoerung",
              "variableType": {
                "name": "Stoerung",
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
          "id": "e_left-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0_CONTACT_23a3d454-1144-4dcc-9595-df4f3e95116a__left-rail_input",
          "source": "left-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0",
          "target": "CONTACT_23a3d454-1144-4dcc-9595-df4f3e95116a",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_23a3d454-1144-4dcc-9595-df4f3e95116a_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32__output_Auf",
          "source": "CONTACT_23a3d454-1144-4dcc-9595-df4f3e95116a",
          "target": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "sourceHandle": "output",
          "targetHandle": "Auf"
        },
        {
          "id": "e_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32_COIL_3814c3d3-8746-462c-9f4c-275610cf1fbe__Befehl_input",
          "source": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "target": "COIL_3814c3d3-8746-462c-9f4c-275610cf1fbe",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_3814c3d3-8746-462c-9f4c-275610cf1fbe_right-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0__output_right-rail",
          "source": "COIL_3814c3d3-8746-462c-9f4c-275610cf1fbe",
          "target": "right-rail-rung_main_5be9121f-bc69-4ef7-8894-9a5e56eeecc0",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_af2c0f30-6cab-471d-a0d3-a96e01e74333_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32__output_Freigabe",
          "source": "VARIABLE_af2c0f30-6cab-471d-a0d3-a96e01e74333",
          "target": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_78be3e00-5bf5-43cb-a6e0-2a1619be33f1_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32__output_Ist_auf",
          "source": "VARIABLE_78be3e00-5bf5-43cb-a6e0-2a1619be33f1",
          "target": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "sourceHandle": "output",
          "targetHandle": "Ist_auf"
        },
        {
          "id": "e_VARIABLE_dc1ad543-98fe-4b9a-867a-3633ebf2ce0d_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32__output_Ist_zu",
          "source": "VARIABLE_dc1ad543-98fe-4b9a-867a-3633ebf2ce0d",
          "target": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "sourceHandle": "output",
          "targetHandle": "Ist_zu"
        },
        {
          "id": "e_BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32_VARIABLE_7f3b852c-4bb0-44e1-a803-7e2adfd7bea6__Stoerung_input",
          "source": "BLOCK_d4720309-eb0b-48da-b131-ee0ad34c0f32",
          "target": "VARIABLE_7f3b852c-4bb0-44e1-a803-7e2adfd7bea6",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
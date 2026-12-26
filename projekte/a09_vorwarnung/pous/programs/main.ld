PROGRAM main
  VAR
    B4_Deckel_entnommen : BOOL AT %IX0.0;
    S4_Magazin_gefuellt : BOOL AT %IX0.1;
    H4_Magazin_leer : BOOL AT %QX0.0;
    H5_Deckel_nachfuellen : BOOL AT %QX0.1;
    Deckel : CTD;
    Deckel_Rest : INT;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59",
      "comment": "Deckelvorrat herunterzählen",
      "defaultBounds": [
        633.2,
        126.2
      ],
      "reactFlowViewport": [
        633.2,
        126.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59",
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
            "numericId": "7325535",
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
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_9a0f0d37-a0d0-4f42-97c2-9845dcd28895",
          "type": "contact",
          "position": {
            "x": 69.4,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 69.4,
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
                  "x": 91.4,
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
                  "x": 69.4,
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
                  "x": 91.4,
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
                "x": 69.4,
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
                "x": 91.4,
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
            "numericId": "2036917",
            "variable": {
              "id": "d04d0348-1e51-48a9-800c-13ff6642a996",
              "name": "B4_Deckel_entnommen",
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
          "id": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "type": "block",
          "position": {
            "x": 328.6,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 328.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "CD",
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
                  "x": 328.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "LD",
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
                  "x": 328.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "PV",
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
                  "x": 391,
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
                  "x": 391,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "CV",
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
                  "x": 328.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "CD",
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
                  "x": 328.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "LD",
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
                  "x": 328.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 391,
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
                  "x": 391,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "CV",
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
                "x": 328.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "CD",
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
                "x": 391,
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
            "numericId": "6213410",
            "variant": {
              "name": "CTD",
              "type": "function-block",
              "variables": [
                {
                  "name": "CD",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "LD",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PV",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "CV",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  }
                }
              ],
              "documentation": "The down-counter can be used to signal when a count has reached zero, on counting down from a preset value.",
              "extensible": false
            },
            "variable": {
              "id": "439f66ba-7493-4f78-aea9-e0d2ec5ffed8",
              "name": "Deckel",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "CTD"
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
                "handleId": "LD",
                "type": "input",
                "variable": {
                  "id": "a0b4c447-509c-4fae-95ab-8cdf5386c846",
                  "name": "S4_Magazin_gefuellt",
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
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "50"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "id": "e628f5f0-3ee7-483f-a695-231cb40c780f",
                  "name": "Deckel_Rest",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
          "width": 62.400000000000006,
          "height": 90,
          "measured": {
            "width": 62.400000000000006,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_d9cbaf50-9b02-46e6-8c71-ddfe01870f68",
          "type": "coil",
          "position": {
            "x": 556.2,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 556.2,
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
                  "x": 578.2,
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
                  "x": 556.2,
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
                  "x": 578.2,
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
                "x": 556.2,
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
                "x": 578.2,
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
            "numericId": "3772850",
            "variable": {
              "id": "a572d6a4-dc40-428d-865e-c860d7b17002",
              "name": "H4_Magazin_leer",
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
          "id": "right-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59",
          "type": "powerRail",
          "position": {
            "x": 633.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 633.2,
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
                  "x": 633.2,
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
                "x": 633.2,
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
            "numericId": "7851281",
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
          "height": 126.2,
          "measured": {
            "width": 0,
            "height": 126.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_58ac73bf-3ea6-4d73-b616-eab7ac5eac5b",
          "type": "variable",
          "position": {
            "x": 174.8,
            "y": 61.2
          },
          "width": 141.8,
          "height": 31,
          "measured": {
            "width": 141.8,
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
                  "x": 316.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.8,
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
                  "x": 316.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.8,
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
                "x": 316.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 141.8,
                "y": 9
              }
            },
            "numericId": "8111694",
            "variable": {
              "id": "a0b4c447-509c-4fae-95ab-8cdf5386c846",
              "name": "S4_Magazin_gefuellt",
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
              "id": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
              "handleId": "LD",
              "variableType": {
                "name": "LD",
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
          "id": "VARIABLE_6f880d32-7585-479d-892d-e064ff95eaf1",
          "type": "variable",
          "position": {
            "x": 174.8,
            "y": 92.2
          },
          "width": 141.8,
          "height": 18,
          "measured": {
            "width": 141.8,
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
                  "x": 316.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 141.8,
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
                  "x": 316.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 141.8,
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
                "x": 316.6,
                "y": 101.2
              },
              "relPosition": {
                "x": 141.8,
                "y": 9
              }
            },
            "numericId": "8456599",
            "variable": {
              "name": "50"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
              "handleId": "PV",
              "variableType": {
                "name": "PV",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "INT"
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
          "id": "VARIABLE_e65267ba-d1d2-4ea5-9399-ea8ee485420e",
          "type": "variable",
          "position": {
            "x": 403,
            "y": 61.2
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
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
                  "x": 403,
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
                  "x": 403,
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
                "x": 403,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4214765",
            "variable": {
              "id": "e628f5f0-3ee7-483f-a695-231cb40c780f",
              "name": "Deckel_Rest",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
              "handleId": "CV",
              "variableType": {
                "name": "CV",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "INT"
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
          "id": "e_left-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59_CONTACT_9a0f0d37-a0d0-4f42-97c2-9845dcd28895__left-rail_input",
          "source": "left-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59",
          "target": "CONTACT_9a0f0d37-a0d0-4f42-97c2-9845dcd28895",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_9a0f0d37-a0d0-4f42-97c2-9845dcd28895_BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96__output_CD",
          "source": "CONTACT_9a0f0d37-a0d0-4f42-97c2-9845dcd28895",
          "target": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "sourceHandle": "output",
          "targetHandle": "CD"
        },
        {
          "id": "e_BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96_COIL_d9cbaf50-9b02-46e6-8c71-ddfe01870f68__Q_input",
          "source": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "target": "COIL_d9cbaf50-9b02-46e6-8c71-ddfe01870f68",
          "sourceHandle": "Q",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_d9cbaf50-9b02-46e6-8c71-ddfe01870f68_right-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59__output_right-rail",
          "source": "COIL_d9cbaf50-9b02-46e6-8c71-ddfe01870f68",
          "target": "right-rail-rung_main_25d76cfa-b9a3-402b-9350-1dd011850b59",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_58ac73bf-3ea6-4d73-b616-eab7ac5eac5b_BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96__output_LD",
          "source": "VARIABLE_58ac73bf-3ea6-4d73-b616-eab7ac5eac5b",
          "target": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "sourceHandle": "output",
          "targetHandle": "LD"
        },
        {
          "id": "e_VARIABLE_6f880d32-7585-479d-892d-e064ff95eaf1_BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96__output_PV",
          "source": "VARIABLE_6f880d32-7585-479d-892d-e064ff95eaf1",
          "target": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "sourceHandle": "output",
          "targetHandle": "PV"
        },
        {
          "id": "e_BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96_VARIABLE_e65267ba-d1d2-4ea5-9399-ea8ee485420e__CV_input",
          "source": "BLOCK_e9b58b2c-ca3c-499d-98b7-682a098adb96",
          "target": "VARIABLE_e65267ba-d1d2-4ea5-9399-ea8ee485420e",
          "sourceHandle": "CV",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2",
      "comment": "Vorwarnung unter 10 Deckeln",
      "defaultBounds": [
        368,
        110
      ],
      "reactFlowViewport": [
        368,
        110
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2",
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
            "numericId": "9610160",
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
          "height": 110,
          "measured": {
            "width": 0,
            "height": 110
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "type": "block",
          "position": {
            "x": 110.19999999999999,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 110.19999999999999,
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
                  "x": 110.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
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
                  "x": 110.19999999999999,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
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
                  "x": 185.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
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
                  "x": 185.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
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
                  "x": 110.19999999999999,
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
                  "x": 110.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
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
                  "x": 110.19999999999999,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 185.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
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
                  "x": 185.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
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
                "x": 110.19999999999999,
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
                "x": 185.79999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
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
            "numericId": "6838170",
            "variant": {
              "name": "LT",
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
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "e628f5f0-3ee7-483f-a695-231cb40c780f",
                  "name": "Deckel_Rest",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "10"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "53ee7dcc-66be-44fd-8b50-8b5157f96f24",
                  "name": "H5_Deckel_nachfuellen",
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
          "width": 75.6,
          "height": 90,
          "measured": {
            "width": 75.6,
            "height": 90
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2",
          "type": "powerRail",
          "position": {
            "x": 368,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 368,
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
                  "x": 368,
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
                "x": 368,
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
            "numericId": "7998875",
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
          "height": 110,
          "measured": {
            "width": 0,
            "height": 110
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_f4739a2b-233c-4c33-8f4d-98ab2e99fd04",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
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
                  "x": 98.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 84.19999999999999,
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
                  "x": 98.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 84.19999999999999,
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
                "x": 98.19999999999999,
                "y": 54
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "6450576",
            "variable": {
              "id": "e628f5f0-3ee7-483f-a695-231cb40c780f",
              "name": "Deckel_Rest",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_67211ee3-e2ae-4c78-a85d-44e496941536",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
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
                  "x": 98.19999999999999,
                  "y": 85
                },
                "relPosition": {
                  "x": 84.19999999999999,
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
                  "x": 98.19999999999999,
                  "y": 85
                },
                "relPosition": {
                  "x": 84.19999999999999,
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
                "x": 98.19999999999999,
                "y": 85
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "10274299",
            "variable": {
              "name": "10"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_d489b7f6-4a73-4716-a084-ba47b6f35b1d",
          "type": "variable",
          "position": {
            "x": 197.79999999999998,
            "y": 45
          },
          "width": 156.2,
          "height": 31,
          "measured": {
            "width": 156.2,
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
                  "x": 197.79999999999998,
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
                  "x": 197.79999999999998,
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
                "x": 197.79999999999998,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5207631",
            "variable": {
              "id": "53ee7dcc-66be-44fd-8b50-8b5157f96f24",
              "name": "H5_Deckel_nachfuellen",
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
              "id": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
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
          "id": "e_left-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2_BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b__left-rail_EN",
          "source": "left-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2",
          "target": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b_right-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2__ENO_right-rail",
          "source": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "target": "right-rail-rung_main_c990402a-64da-4d88-b31d-9b06a4c770f2",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_f4739a2b-233c-4c33-8f4d-98ab2e99fd04_BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b__output_IN1",
          "source": "VARIABLE_f4739a2b-233c-4c33-8f4d-98ab2e99fd04",
          "target": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_67211ee3-e2ae-4c78-a85d-44e496941536_BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b__output_IN2",
          "source": "VARIABLE_67211ee3-e2ae-4c78-a85d-44e496941536",
          "target": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b_VARIABLE_d489b7f6-4a73-4716-a084-ba47b6f35b1d__OUT_input",
          "source": "BLOCK_f8f0be4a-fcaa-47c8-8106-2ac353575c0b",
          "target": "VARIABLE_d489b7f6-4a73-4716-a084-ba47b6f35b1d",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
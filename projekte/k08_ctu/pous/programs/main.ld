PROGRAM main
  VAR
    B1_Flasche : BOOL AT %IX0.0; (* Lichtschranke: TRUE = Flasche da *)
    S3_Neue_Charge : BOOL AT %IX0.1; (* Taster: Zähler zurücksetzen *)
    H3_Charge_voll : BOOL AT %QX0.0;
    Flaschen : CTU; (* Stückzähler *)
    Stueck : INT; (* aktueller Zählerstand *)
    Chargengroesse : INT := 6; (* Flaschen pro Kasten *)
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120",
      "comment": "Flaschen zählen",
      "defaultBounds": [
        489.20000000000005,
        126.2
      ],
      "reactFlowViewport": [
        489.20000000000005,
        126.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120",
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
            "numericId": "4481666",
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
          "id": "CONTACT_415f47e0-f23a-4fb0-b566-565afcae7dee",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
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
                  "x": 59,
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
                  "x": 37,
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
                  "x": 59,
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
                "x": 37,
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
                "x": 59,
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
            "numericId": "1223088",
            "variable": {
              "id": "7d33a5ed-f9b4-4a32-b4f4-c26e90427186",
              "name": "B1_Flasche",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.0",
              "documentation": "Lichtschranke: TRUE = Flasche da",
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
          "id": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "type": "block",
          "position": {
            "x": 227.8,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 227.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "CU",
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
                  "x": 227.8,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "R",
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
                  "x": 227.8,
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
                  "x": 290.20000000000005,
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
                  "x": 290.20000000000005,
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
                  "x": 227.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "CU",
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
                  "x": 227.8,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "R",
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
                  "x": 227.8,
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
                  "x": 290.20000000000005,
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
                  "x": 290.20000000000005,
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
                "x": 227.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "CU",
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
                "x": 290.20000000000005,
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
            "numericId": "9169870",
            "variant": {
              "name": "CTU",
              "type": "function-block",
              "variables": [
                {
                  "name": "CU",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "R",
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
              "documentation": "The up-counter can be used to signal when a count has reached a maximum value.",
              "extensible": false
            },
            "variable": {
              "id": "ac4b901f-201d-4e41-baef-86042069530c",
              "name": "Flaschen",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "CTU"
              },
              "location": "",
              "documentation": "Stückzähler",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "R",
                "type": "input",
                "variable": {
                  "id": "9b59927f-17d2-45fb-8d10-7410f472213a",
                  "name": "S3_Neue_Charge",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.1",
                  "documentation": "Taster: Zähler zurücksetzen",
                  "debug": false
                }
              },
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "id": "e50f9358-8a34-4a62-9d8d-a3667ad69167",
                  "name": "Chargengroesse",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "documentation": "Flaschen pro Kasten",
                  "debug": false,
                  "initialValue": "6"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "id": "90480bb6-82fe-4b48-b1fc-93cc3b4c3e07",
                  "name": "Stueck",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "documentation": "aktueller Zählerstand",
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
          "id": "COIL_ef1bdca8-4034-4c21-9a07-37d79772859e",
          "type": "coil",
          "position": {
            "x": 415.80000000000007,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 415.80000000000007,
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
                  "x": 437.80000000000007,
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
                  "x": 415.80000000000007,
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
                  "x": 437.80000000000007,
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
                "x": 415.80000000000007,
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
                "x": 437.80000000000007,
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
            "numericId": "5139747",
            "variable": {
              "id": "f47bada1-7a03-4be8-9140-ebddfb400437",
              "name": "H3_Charge_voll",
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
          "id": "right-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120",
          "type": "powerRail",
          "position": {
            "x": 489.20000000000005,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 489.20000000000005,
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
                  "x": 489.20000000000005,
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
                "x": 489.20000000000005,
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
            "numericId": "1364307",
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
          "id": "VARIABLE_25d6d7af-6141-47cc-a528-564b3f427d92",
          "type": "variable",
          "position": {
            "x": 110,
            "y": 61.2
          },
          "width": 105.80000000000001,
          "height": 31,
          "measured": {
            "width": 105.80000000000001,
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
                  "x": 215.8,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 105.80000000000001,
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
                  "x": 215.8,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 105.80000000000001,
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
                "x": 215.8,
                "y": 70.2
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "10267184",
            "variable": {
              "id": "9b59927f-17d2-45fb-8d10-7410f472213a",
              "name": "S3_Neue_Charge",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.1",
              "documentation": "Taster: Zähler zurücksetzen",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
              "handleId": "R",
              "variableType": {
                "name": "R",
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
          "id": "VARIABLE_1f5b32bb-3f6a-400b-9597-3cf588142874",
          "type": "variable",
          "position": {
            "x": 110,
            "y": 92.2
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
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 215.8,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 105.80000000000001,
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
                  "x": 215.8,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 105.80000000000001,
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
                "x": 215.8,
                "y": 101.2
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "10655347",
            "variable": {
              "id": "e50f9358-8a34-4a62-9d8d-a3667ad69167",
              "name": "Chargengroesse",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "Flaschen pro Kasten",
              "debug": false,
              "initialValue": "6"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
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
          "id": "VARIABLE_f2589d05-e91d-4d1d-8032-839dbcb52700",
          "type": "variable",
          "position": {
            "x": 302.20000000000005,
            "y": 61.2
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
                  "x": 302.20000000000005,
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
                  "x": 302.20000000000005,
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
                "x": 302.20000000000005,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "2680842",
            "variable": {
              "id": "90480bb6-82fe-4b48-b1fc-93cc3b4c3e07",
              "name": "Stueck",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "aktueller Zählerstand",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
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
          "id": "e_left-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120_CONTACT_415f47e0-f23a-4fb0-b566-565afcae7dee__left-rail_input",
          "source": "left-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120",
          "target": "CONTACT_415f47e0-f23a-4fb0-b566-565afcae7dee",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_415f47e0-f23a-4fb0-b566-565afcae7dee_BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb__output_CU",
          "source": "CONTACT_415f47e0-f23a-4fb0-b566-565afcae7dee",
          "target": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "sourceHandle": "output",
          "targetHandle": "CU"
        },
        {
          "id": "e_BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb_COIL_ef1bdca8-4034-4c21-9a07-37d79772859e__Q_input",
          "source": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "target": "COIL_ef1bdca8-4034-4c21-9a07-37d79772859e",
          "sourceHandle": "Q",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_ef1bdca8-4034-4c21-9a07-37d79772859e_right-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120__output_right-rail",
          "source": "COIL_ef1bdca8-4034-4c21-9a07-37d79772859e",
          "target": "right-rail-rung_main_2c7c05f5-0d14-4d48-8f9d-aa339f5ac120",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_25d6d7af-6141-47cc-a528-564b3f427d92_BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb__output_R",
          "source": "VARIABLE_25d6d7af-6141-47cc-a528-564b3f427d92",
          "target": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "sourceHandle": "output",
          "targetHandle": "R"
        },
        {
          "id": "e_VARIABLE_1f5b32bb-3f6a-400b-9597-3cf588142874_BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb__output_PV",
          "source": "VARIABLE_1f5b32bb-3f6a-400b-9597-3cf588142874",
          "target": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "sourceHandle": "output",
          "targetHandle": "PV"
        },
        {
          "id": "e_BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb_VARIABLE_f2589d05-e91d-4d1d-8032-839dbcb52700__CV_input",
          "source": "BLOCK_a3d3645c-286f-4577-8bd8-e23304c675fb",
          "target": "VARIABLE_f2589d05-e91d-4d1d-8032-839dbcb52700",
          "sourceHandle": "CV",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
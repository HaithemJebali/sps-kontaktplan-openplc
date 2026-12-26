PROGRAM main
  VAR
    B1_Einfahrt : BOOL AT %IX0.0;
    B2_Ausfahrt : BOOL AT %IX0.1;
    S9_Korrektur_Null : BOOL AT %IX0.2; (* Schlüsselschalter: Zähler auf 0 *)
    H1_Besetzt : BOOL AT %QX0.0;
    H2_Frei : BOOL AT %QX0.1;
    Plaetze : CTUD;
    Belegt : INT;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_73168b51-580b-4720-b066-938a92cd2b3b",
      "comment": "Belegte Plätze zählen",
      "defaultBounds": [
        489.2,
        175.2
      ],
      "reactFlowViewport": [
        489.2,
        175.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b",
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
            "numericId": "3270738",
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
          "height": 175.2,
          "measured": {
            "width": 0,
            "height": 175.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_f8b29d5d-9f63-4b63-a7a6-e858f16d9a66",
          "type": "contact",
          "position": {
            "x": 40.599999999999994,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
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
                  "x": 62.599999999999994,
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
                  "x": 40.599999999999994,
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
                  "x": 62.599999999999994,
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
                "x": 40.599999999999994,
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
                "x": 62.599999999999994,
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
            "numericId": "5541606",
            "variable": {
              "id": "a7d14fbd-8294-42b7-90f0-a33d0fe62744",
              "name": "B1_Einfahrt",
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
          "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "type": "block",
          "position": {
            "x": 256.59999999999997,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 256.59999999999997,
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
                  "x": 256.59999999999997,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "CD",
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
                  "x": 256.59999999999997,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "R",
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
                  "x": 256.59999999999997,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "LD",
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
                  "x": 256.59999999999997,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 126
                },
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 319,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "QU",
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
                  "x": 319,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "QD",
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
                  "x": 319,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 77
                },
                "id": "CV",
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
                  "x": 256.59999999999997,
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
                  "x": 256.59999999999997,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "CD",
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
                  "x": 256.59999999999997,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "R",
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
                  "x": 256.59999999999997,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "LD",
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
                  "x": 256.59999999999997,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 126
                },
                "id": "PV",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 319,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "QU",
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
                  "x": 319,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "QD",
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
                  "x": 319,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 77
                },
                "id": "CV",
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
                "x": 256.59999999999997,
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
                "x": 319,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "QU",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9712775",
            "variant": {
              "name": "CTUD",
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
                  "name": "CD",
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
                  "name": "QU",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "QD",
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
              "documentation": "The up-down counter has two inputs CU and CD. It can be used to both count up on one input and down on the other.",
              "extensible": false
            },
            "variable": {
              "id": "2ed3f07b-8836-4471-8952-514deb2d03f3",
              "name": "Plaetze",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "CTUD"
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
                "handleId": "CD",
                "type": "input",
                "variable": {
                  "id": "2135fdd2-4ee6-405b-b5f0-05fda819d69e",
                  "name": "B2_Ausfahrt",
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
                "handleId": "R",
                "type": "input",
                "variable": {
                  "id": "5860d27f-2294-42c7-ba5e-9ba6d06a4981",
                  "name": "S9_Korrektur_Null",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.2",
                  "documentation": "Schlüsselschalter: Zähler auf 0",
                  "debug": false
                }
              },
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "20"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "id": "9b839aa1-3704-424d-9a69-38a5f1ef2678",
                  "name": "Belegt",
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
          "height": 139,
          "measured": {
            "width": 62.400000000000006,
            "height": 139
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_3378a983-6831-48fa-a88d-594f798e7ef7",
          "type": "coil",
          "position": {
            "x": 430.2,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 430.2,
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
                  "x": 452.2,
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
                  "x": 430.2,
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
                  "x": 452.2,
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
                "x": 430.2,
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
                "x": 452.2,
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
            "numericId": "1750304",
            "variable": {
              "id": "739c5544-e881-4e9e-87b0-a4aa4ff77dcf",
              "name": "H1_Besetzt",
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
          "id": "right-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b",
          "type": "powerRail",
          "position": {
            "x": 489.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 489.2,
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
                  "x": 489.2,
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
                "x": 489.2,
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
            "numericId": "7708953",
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
          "height": 175.2,
          "measured": {
            "width": 0,
            "height": 175.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_140354f5-65a5-40a4-88f7-f865c2ea50f7",
          "type": "variable",
          "position": {
            "x": 117.19999999999999,
            "y": 61.2
          },
          "width": 127.39999999999998,
          "height": 31,
          "measured": {
            "width": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                "x": 244.59999999999997,
                "y": 70.2
              },
              "relPosition": {
                "x": 127.39999999999998,
                "y": 9
              }
            },
            "numericId": "1912944",
            "variable": {
              "id": "2135fdd2-4ee6-405b-b5f0-05fda819d69e",
              "name": "B2_Ausfahrt",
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
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
              "handleId": "CD",
              "variableType": {
                "name": "CD",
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
          "id": "VARIABLE_73c97ebd-db2c-4de1-8a77-0075e4a0da85",
          "type": "variable",
          "position": {
            "x": 117.19999999999999,
            "y": 92.2
          },
          "width": 127.39999999999998,
          "height": 31,
          "measured": {
            "width": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                "x": 244.59999999999997,
                "y": 101.2
              },
              "relPosition": {
                "x": 127.39999999999998,
                "y": 9
              }
            },
            "numericId": "7136895",
            "variable": {
              "id": "5860d27f-2294-42c7-ba5e-9ba6d06a4981",
              "name": "S9_Korrektur_Null",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.2",
              "documentation": "Schlüsselschalter: Zähler auf 0",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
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
          "id": "VARIABLE_d93150cd-c37d-4d11-b4e8-8ede3d2ba3f0",
          "type": "variable",
          "position": {
            "x": 117.19999999999999,
            "y": 123.19999999999999
          },
          "width": 127.39999999999998,
          "height": 18,
          "measured": {
            "width": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                "x": 244.59999999999997,
                "y": 132.2
              },
              "relPosition": {
                "x": 127.39999999999998,
                "y": 9
              }
            },
            "numericId": "10196100",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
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
          "id": "VARIABLE_8ff726f1-efe4-4b4e-855a-dc353c3d4d40",
          "type": "variable",
          "position": {
            "x": 117.19999999999999,
            "y": 141.2
          },
          "width": 127.39999999999998,
          "height": 18,
          "measured": {
            "width": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                  "x": 244.59999999999997,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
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
                "x": 244.59999999999997,
                "y": 150.2
              },
              "relPosition": {
                "x": 127.39999999999998,
                "y": 9
              }
            },
            "numericId": "6963421",
            "variable": {
              "name": "20"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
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
          "id": "VARIABLE_1db9393f-e93d-450f-bde1-d95c4a767012",
          "type": "variable",
          "position": {
            "x": 331,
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
                  "x": 331,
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
                  "x": 331,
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
                "x": 331,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9426522",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
              "handleId": "QD",
              "variableType": {
                "name": "QD",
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
        },
        {
          "id": "VARIABLE_ed536471-6de3-4614-af92-d078dd908750",
          "type": "variable",
          "position": {
            "x": 331,
            "y": 92.2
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
                  "x": 331,
                  "y": 101.2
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
                  "x": 331,
                  "y": 101.2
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
                "x": 331,
                "y": 101.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8668891",
            "variable": {
              "id": "9b839aa1-3704-424d-9a69-38a5f1ef2678",
              "name": "Belegt",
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
              "id": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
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
          "id": "e_left-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b_CONTACT_f8b29d5d-9f63-4b63-a7a6-e858f16d9a66__left-rail_input",
          "source": "left-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b",
          "target": "CONTACT_f8b29d5d-9f63-4b63-a7a6-e858f16d9a66",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f8b29d5d-9f63-4b63-a7a6-e858f16d9a66_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a__output_CU",
          "source": "CONTACT_f8b29d5d-9f63-4b63-a7a6-e858f16d9a66",
          "target": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "sourceHandle": "output",
          "targetHandle": "CU"
        },
        {
          "id": "e_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a_COIL_3378a983-6831-48fa-a88d-594f798e7ef7__QU_input",
          "source": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "target": "COIL_3378a983-6831-48fa-a88d-594f798e7ef7",
          "sourceHandle": "QU",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_3378a983-6831-48fa-a88d-594f798e7ef7_right-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b__output_right-rail",
          "source": "COIL_3378a983-6831-48fa-a88d-594f798e7ef7",
          "target": "right-rail-rung_main_73168b51-580b-4720-b066-938a92cd2b3b",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_140354f5-65a5-40a4-88f7-f865c2ea50f7_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a__output_CD",
          "source": "VARIABLE_140354f5-65a5-40a4-88f7-f865c2ea50f7",
          "target": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "sourceHandle": "output",
          "targetHandle": "CD"
        },
        {
          "id": "e_VARIABLE_73c97ebd-db2c-4de1-8a77-0075e4a0da85_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a__output_R",
          "source": "VARIABLE_73c97ebd-db2c-4de1-8a77-0075e4a0da85",
          "target": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "sourceHandle": "output",
          "targetHandle": "R"
        },
        {
          "id": "e_VARIABLE_d93150cd-c37d-4d11-b4e8-8ede3d2ba3f0_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a__output_LD",
          "source": "VARIABLE_d93150cd-c37d-4d11-b4e8-8ede3d2ba3f0",
          "target": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "sourceHandle": "output",
          "targetHandle": "LD"
        },
        {
          "id": "e_VARIABLE_8ff726f1-efe4-4b4e-855a-dc353c3d4d40_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a__output_PV",
          "source": "VARIABLE_8ff726f1-efe4-4b4e-855a-dc353c3d4d40",
          "target": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "sourceHandle": "output",
          "targetHandle": "PV"
        },
        {
          "id": "e_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a_VARIABLE_1db9393f-e93d-450f-bde1-d95c4a767012__QD_input",
          "source": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "target": "VARIABLE_1db9393f-e93d-450f-bde1-d95c4a767012",
          "sourceHandle": "QD",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a_VARIABLE_ed536471-6de3-4614-af92-d078dd908750__CV_input",
          "source": "BLOCK_91d51030-5993-4fb6-9b1b-a1d569b9043a",
          "target": "VARIABLE_ed536471-6de3-4614-af92-d078dd908750",
          "sourceHandle": "CV",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_63d8aafa-d836-446b-a432-802ab36bedca",
      "comment": "Frei-Anzeige",
      "defaultBounds": [
        170.4,
        69
      ],
      "reactFlowViewport": [
        170.4,
        69
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca",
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
            "numericId": "1763476",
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
          "id": "CONTACT_a33964ee-4d94-40a4-bc53-70dff7c2f951",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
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
                  "x": 59,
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
                  "x": 37,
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
                  "x": 59,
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
                "x": 37,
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
                "x": 59,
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
            "numericId": "3632482",
            "variable": {
              "id": "739c5544-e881-4e9e-87b0-a4aa4ff77dcf",
              "name": "H1_Besetzt",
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
          "id": "COIL_a000eed1-4423-40f4-859c-41abca8e3b93",
          "type": "coil",
          "position": {
            "x": 122.19999999999999,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 122.19999999999999,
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
                  "x": 144.2,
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
                  "x": 122.19999999999999,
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
                  "x": 144.2,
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
                "x": 122.19999999999999,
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
                "x": 144.2,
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
            "numericId": "10398112",
            "variable": {
              "id": "47730733-19c6-42d5-bda6-e1d88d78fd3e",
              "name": "H2_Frei",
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
          "id": "right-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca",
          "type": "powerRail",
          "position": {
            "x": 170.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 170.4,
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
                  "x": 170.4,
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
                "x": 170.4,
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
            "numericId": "6209544",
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
          "id": "e_left-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca_CONTACT_a33964ee-4d94-40a4-bc53-70dff7c2f951__left-rail_input",
          "source": "left-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca",
          "target": "CONTACT_a33964ee-4d94-40a4-bc53-70dff7c2f951",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_a33964ee-4d94-40a4-bc53-70dff7c2f951_COIL_a000eed1-4423-40f4-859c-41abca8e3b93__output_input",
          "source": "CONTACT_a33964ee-4d94-40a4-bc53-70dff7c2f951",
          "target": "COIL_a000eed1-4423-40f4-859c-41abca8e3b93",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_a000eed1-4423-40f4-859c-41abca8e3b93_right-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca__output_right-rail",
          "source": "COIL_a000eed1-4423-40f4-859c-41abca8e3b93",
          "target": "right-rail-rung_main_63d8aafa-d836-446b-a432-802ab36bedca",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    }
  ]
}
END_PROGRAM
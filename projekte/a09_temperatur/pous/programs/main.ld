PROGRAM main
  VAR
    TT1_Roh : UINT AT %IW0;
    Roh_REAL : REAL;
    Ohne_Offset : REAL;
    Anteil : REAL;
    Ohne_Anfang : REAL;
    Temperatur : REAL;
  END_VAR
  VAR CONSTANT
    Roh_4mA : REAL := 13107.0;
    Spanne : REAL := 52428.0;
    Bereich : REAL := 200.0; (* 150 - (-50) *)
    Anfang : REAL := -50.0;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_26f69707-1306-4f7f-b708-848c39a09065",
      "comment": "Rohwert in REAL, 4-mA-Offset abziehen",
      "defaultBounds": [
        518.8,
        97
      ],
      "reactFlowViewport": [
        518.8,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065",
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
            "numericId": "5366673",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
          "type": "block",
          "position": {
            "x": 81.4,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 81.4,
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
                  "x": 81.4,
                  "y": 54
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
                  "x": 155.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 74.4,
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
                  "x": 155.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 74.4,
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
                  "x": 81.4,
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
                  "x": 81.4,
                  "y": 54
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
                  "x": 155.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 74.4,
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
                  "x": 155.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 74.4,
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
                "x": 81.4,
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
                "x": 155.8,
                "y": 36
              },
              "relPosition": {
                "x": 74.4,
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
            "numericId": "9147789",
            "variant": {
              "name": "TO_REAL",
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
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "id": "d63b60ed-faf6-4858-9d36-806d2890db6f",
                  "name": "TT1_Roh",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "UINT"
                  },
                  "location": "%IW0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "83cb343f-8318-4585-8b09-9687730c3090",
                  "name": "Roh_REAL",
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
          "width": 74.4,
          "height": 72,
          "measured": {
            "width": 74.4,
            "height": 72
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "type": "block",
          "position": {
            "x": 333,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 333,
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
                  "x": 333,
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
                  "x": 333,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "x": 408.6,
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
                  "x": 408.6,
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
                  "x": 333,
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
                  "x": 333,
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
                  "x": 333,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "x": 408.6,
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
                  "x": 408.6,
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
                "x": 333,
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
                "x": 408.6,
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
            "numericId": "10005142",
            "variant": {
              "name": "SUB",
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
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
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
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "83cb343f-8318-4585-8b09-9687730c3090",
                  "name": "Roh_REAL",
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
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "4be5d5ae-85ed-47ae-9e2e-95af98020c3a",
                  "name": "Roh_4mA",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "13107.0",
                  "flag": "constant"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "192cee3c-d64c-4ebf-b4ad-217f7812ee5d",
                  "name": "Ohne_Offset",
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
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065",
          "type": "powerRail",
          "position": {
            "x": 518.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 518.8,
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
                  "x": 518.8,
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
                "x": 518.8,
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
            "numericId": "5746587",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_29ee954d-c9ac-450d-9f24-16467772de2f",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 55.400000000000006,
          "height": 31,
          "measured": {
            "width": 55.400000000000006,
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
                  "x": 69.4,
                  "y": 54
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
                  "x": 69.4,
                  "y": 54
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
                "x": 69.4,
                "y": 54
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "9282574",
            "variable": {
              "id": "d63b60ed-faf6-4858-9d36-806d2890db6f",
              "name": "TT1_Roh",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "UINT"
              },
              "location": "%IW0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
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
          "id": "VARIABLE_7708958b-8002-4121-8de4-f7edf09626e0",
          "type": "variable",
          "position": {
            "x": 167.8,
            "y": 45
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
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
                  "x": 167.8,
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
                  "x": 167.8,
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
                "x": 167.8,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10524302",
            "variable": {
              "id": "83cb343f-8318-4585-8b09-9687730c3090",
              "name": "Roh_REAL",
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
              "id": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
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
        },
        {
          "id": "VARIABLE_1277dca2-1dd5-4223-9b48-266b3f59a976",
          "type": "variable",
          "position": {
            "x": 258.4,
            "y": 45
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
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
                  "x": 321,
                  "y": 54
                },
                "relPosition": {
                  "x": 62.599999999999994,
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
                  "x": 321,
                  "y": 54
                },
                "relPosition": {
                  "x": 62.599999999999994,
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
                "x": 321,
                "y": 54
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "10749334",
            "variable": {
              "id": "83cb343f-8318-4585-8b09-9687730c3090",
              "name": "Roh_REAL",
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
              "id": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_ae2905d8-dcfa-4eed-b8e3-f6ad8450d3df",
          "type": "variable",
          "position": {
            "x": 258.4,
            "y": 63
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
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
                  "x": 321,
                  "y": 72
                },
                "relPosition": {
                  "x": 62.599999999999994,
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
                  "x": 321,
                  "y": 72
                },
                "relPosition": {
                  "x": 62.599999999999994,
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
                "x": 321,
                "y": 72
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "8650314",
            "variable": {
              "id": "4be5d5ae-85ed-47ae-9e2e-95af98020c3a",
              "name": "Roh_4mA",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "13107.0",
              "flag": "constant"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_8aec3441-ac03-47e6-8a0d-575e1a59a800",
          "type": "variable",
          "position": {
            "x": 420.6,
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 420.6,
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
                  "x": 420.6,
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
                "x": 420.6,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "3150434",
            "variable": {
              "id": "192cee3c-d64c-4ebf-b4ad-217f7812ee5d",
              "name": "Ohne_Offset",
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
              "id": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "e_left-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065_BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e__left-rail_EN",
          "source": "left-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065",
          "target": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e_BLOCK_1465811c-98ab-40d4-985f-aed0c7575356__ENO_EN",
          "source": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
          "target": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "sourceHandle": "ENO",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_1465811c-98ab-40d4-985f-aed0c7575356_right-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065__ENO_right-rail",
          "source": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "target": "right-rail-rung_main_26f69707-1306-4f7f-b708-848c39a09065",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_29ee954d-c9ac-450d-9f24-16467772de2f_BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e__output_IN",
          "source": "VARIABLE_29ee954d-c9ac-450d-9f24-16467772de2f",
          "target": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e_VARIABLE_7708958b-8002-4121-8de4-f7edf09626e0__OUT_input",
          "source": "BLOCK_b0e1b0d9-570f-4224-b74c-6d680a78243e",
          "target": "VARIABLE_7708958b-8002-4121-8de4-f7edf09626e0",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_VARIABLE_1277dca2-1dd5-4223-9b48-266b3f59a976_BLOCK_1465811c-98ab-40d4-985f-aed0c7575356__output_IN1",
          "source": "VARIABLE_1277dca2-1dd5-4223-9b48-266b3f59a976",
          "target": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_ae2905d8-dcfa-4eed-b8e3-f6ad8450d3df_BLOCK_1465811c-98ab-40d4-985f-aed0c7575356__output_IN2",
          "source": "VARIABLE_ae2905d8-dcfa-4eed-b8e3-f6ad8450d3df",
          "target": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_1465811c-98ab-40d4-985f-aed0c7575356_VARIABLE_8aec3441-ac03-47e6-8a0d-575e1a59a800__OUT_input",
          "source": "BLOCK_1465811c-98ab-40d4-985f-aed0c7575356",
          "target": "VARIABLE_8aec3441-ac03-47e6-8a0d-575e1a59a800",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de",
      "comment": "Auf 200 K skalieren",
      "defaultBounds": [
        527.2,
        97
      ],
      "reactFlowViewport": [
        527.2,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de",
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
            "numericId": "10473877",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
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
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
            "numericId": "9107131",
            "variant": {
              "name": "DIV",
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
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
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
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "192cee3c-d64c-4ebf-b4ad-217f7812ee5d",
                  "name": "Ohne_Offset",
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
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "758e8437-0669-4d18-98bc-7ffd05245a8a",
                  "name": "Spanne",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "52428.0",
                  "flag": "constant"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "2a699896-119c-4f70-8779-af95ff49363d",
                  "name": "Anteil",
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
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "type": "block",
          "position": {
            "x": 341.4,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 341.4,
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
                  "x": 341.4,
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
                  "x": 341.4,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "x": 417,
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
                  "x": 417,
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
                  "x": 341.4,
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
                  "x": 341.4,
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
                  "x": 341.4,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "x": 417,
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
                  "x": 417,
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
                "x": 341.4,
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
                "x": 417,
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
            "numericId": "5069873",
            "variant": {
              "name": "MUL",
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
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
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
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "2a699896-119c-4f70-8779-af95ff49363d",
                  "name": "Anteil",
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
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "3c24596f-663f-43e1-a86b-c2af23656eeb",
                  "name": "Bereich",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "150 - (-50)",
                  "debug": false,
                  "initialValue": "200.0",
                  "flag": "constant"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "67fce085-58d4-4c74-9dad-a9146f576f85",
                  "name": "Ohne_Anfang",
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
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de",
          "type": "powerRail",
          "position": {
            "x": 527.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 527.2,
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
                  "x": 527.2,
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
                "x": 527.2,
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
            "numericId": "7435553",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_d2a2b693-5c55-44f6-a539-a3bad832a3ee",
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
            "numericId": "10517260",
            "variable": {
              "id": "192cee3c-d64c-4ebf-b4ad-217f7812ee5d",
              "name": "Ohne_Offset",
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
              "id": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_a2ffedd6-7b1f-4d2d-b47c-b5c62ad40747",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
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
                  "y": 72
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
                  "y": 72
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
                "y": 72
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "10576265",
            "variable": {
              "id": "758e8437-0669-4d18-98bc-7ffd05245a8a",
              "name": "Spanne",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "52428.0",
              "flag": "constant"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_e4925c50-7ccc-4183-aae8-d9727c574811",
          "type": "variable",
          "position": {
            "x": 197.79999999999998,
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
            "numericId": "4789922",
            "variable": {
              "id": "2a699896-119c-4f70-8779-af95ff49363d",
              "name": "Anteil",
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
              "id": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_bb62a47e-a15a-463e-a00d-95c6c48b69cf",
          "type": "variable",
          "position": {
            "x": 274,
            "y": 45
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
                  "x": 329.4,
                  "y": 54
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
                  "x": 329.4,
                  "y": 54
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
                "x": 329.4,
                "y": 54
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "2810064",
            "variable": {
              "id": "2a699896-119c-4f70-8779-af95ff49363d",
              "name": "Anteil",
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
              "id": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_0b615407-d43c-488f-bb7a-e83fb998db0e",
          "type": "variable",
          "position": {
            "x": 274,
            "y": 63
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
                  "x": 329.4,
                  "y": 72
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
                  "x": 329.4,
                  "y": 72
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
                "x": 329.4,
                "y": 72
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "3224744",
            "variable": {
              "id": "3c24596f-663f-43e1-a86b-c2af23656eeb",
              "name": "Bereich",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "150 - (-50)",
              "debug": false,
              "initialValue": "200.0",
              "flag": "constant"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_a842fd67-e6d4-4014-9577-cb42824445e9",
          "type": "variable",
          "position": {
            "x": 429,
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 429,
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
                  "x": 429,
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
                "x": 429,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1848460",
            "variable": {
              "id": "67fce085-58d4-4c74-9dad-a9146f576f85",
              "name": "Ohne_Anfang",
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
              "id": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "e_left-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de_BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2__left-rail_EN",
          "source": "left-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de",
          "target": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2_BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990__ENO_EN",
          "source": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
          "target": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "sourceHandle": "ENO",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990_right-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de__ENO_right-rail",
          "source": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "target": "right-rail-rung_main_067a4ea0-87ea-43e5-a895-3f00d970d9de",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_d2a2b693-5c55-44f6-a539-a3bad832a3ee_BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2__output_IN1",
          "source": "VARIABLE_d2a2b693-5c55-44f6-a539-a3bad832a3ee",
          "target": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_a2ffedd6-7b1f-4d2d-b47c-b5c62ad40747_BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2__output_IN2",
          "source": "VARIABLE_a2ffedd6-7b1f-4d2d-b47c-b5c62ad40747",
          "target": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2_VARIABLE_e4925c50-7ccc-4183-aae8-d9727c574811__OUT_input",
          "source": "BLOCK_767b33c9-8cd8-496d-b208-8fad5d65d5b2",
          "target": "VARIABLE_e4925c50-7ccc-4183-aae8-d9727c574811",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_VARIABLE_bb62a47e-a15a-463e-a00d-95c6c48b69cf_BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990__output_IN1",
          "source": "VARIABLE_bb62a47e-a15a-463e-a00d-95c6c48b69cf",
          "target": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_0b615407-d43c-488f-bb7a-e83fb998db0e_BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990__output_IN2",
          "source": "VARIABLE_0b615407-d43c-488f-bb7a-e83fb998db0e",
          "target": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990_VARIABLE_a842fd67-e6d4-4014-9577-cb42824445e9__OUT_input",
          "source": "BLOCK_d11a76a9-e3c8-437d-b8f9-0d896ed7f990",
          "target": "VARIABLE_a842fd67-e6d4-4014-9577-cb42824445e9",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f",
      "comment": "Messbereichsanfang addieren",
      "defaultBounds": [
        288.79999999999995,
        97
      ],
      "reactFlowViewport": [
        288.79999999999995,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f",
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
            "numericId": "10630836",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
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
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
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
            "numericId": "8761311",
            "variant": {
              "name": "ADD",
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
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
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
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "67fce085-58d4-4c74-9dad-a9146f576f85",
                  "name": "Ohne_Anfang",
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
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "16699e21-1ca0-4326-bec1-398c93df6db7",
                  "name": "Anfang",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "-50.0",
                  "flag": "constant"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "6fd8a0ee-4b80-40f5-a261-928a5252d565",
                  "name": "Temperatur",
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
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f",
          "type": "powerRail",
          "position": {
            "x": 288.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 288.79999999999995,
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
                  "x": 288.79999999999995,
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
                "x": 288.79999999999995,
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
            "numericId": "9105627",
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
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_3a6c6eed-7041-4011-a637-aebc531c3f04",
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
            "numericId": "6653248",
            "variable": {
              "id": "67fce085-58d4-4c74-9dad-a9146f576f85",
              "name": "Ohne_Anfang",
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
              "id": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_e96d7d66-f929-4e54-8d83-8d8d28eab567",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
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
                  "y": 72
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
                  "y": 72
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
                "y": 72
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "4136266",
            "variable": {
              "id": "16699e21-1ca0-4326-bec1-398c93df6db7",
              "name": "Anfang",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "-50.0",
              "flag": "constant"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "VARIABLE_57585d60-4a5f-4b4f-bd9d-9f1c055d6e7c",
          "type": "variable",
          "position": {
            "x": 197.79999999999998,
            "y": 45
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
            "numericId": "7723781",
            "variable": {
              "id": "6fd8a0ee-4b80-40f5-a261-928a5252d565",
              "name": "Temperatur",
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
              "id": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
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
          "id": "e_left-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f_BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e__left-rail_EN",
          "source": "left-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f",
          "target": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e_right-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f__ENO_right-rail",
          "source": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
          "target": "right-rail-rung_main_f19271dd-0d6d-4c76-86a2-f965b4925c6f",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_3a6c6eed-7041-4011-a637-aebc531c3f04_BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e__output_IN1",
          "source": "VARIABLE_3a6c6eed-7041-4011-a637-aebc531c3f04",
          "target": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_e96d7d66-f929-4e54-8d83-8d8d28eab567_BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e__output_IN2",
          "source": "VARIABLE_e96d7d66-f929-4e54-8d83-8d8d28eab567",
          "target": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e_VARIABLE_57585d60-4a5f-4b4f-bd9d-9f1c055d6e7c__OUT_input",
          "source": "BLOCK_d3013a60-2494-48b6-8f44-1c594677d22e",
          "target": "VARIABLE_57585d60-4a5f-4b4f-bd9d-9f1c055d6e7c",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
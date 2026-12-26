PROGRAM main
  VAR
    Cmd_Start : BOOL AT %MX0.0;
    Cmd_Stopp : BOOL AT %MX0.1;
    Q1_Band : BOOL AT %QX0.0;
    Stueck : INT AT %QW0;
    Soll_Stueck : INT AT %MW0; (* vom Modbus-Client geschrieben *)
    Zaehler : CTU;
    Fertig : BOOL;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8",
      "comment": "Charge fertig?",
      "defaultBounds": [
        260,
        123
      ],
      "reactFlowViewport": [
        260,
        123
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8",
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
            "numericId": "5638589",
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
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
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
            "numericId": "4974674",
            "variant": {
              "name": "GE",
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
                  "id": "c2949f57-ddcb-4bca-acf6-f2ca0d429beb",
                  "name": "Stueck",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "%QW0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "550e9363-f7d2-4162-abae-17206d083276",
                  "name": "Soll_Stueck",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "%MW0",
                  "documentation": "vom Modbus-Client geschrieben",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "abec2548-02ac-48d3-892d-3ee7b5dff62b",
                  "name": "Fertig",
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
          "width": 75.6,
          "height": 103,
          "measured": {
            "width": 75.6,
            "height": 103
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8",
          "type": "powerRail",
          "position": {
            "x": 260,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 260,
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
                  "x": 260,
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
                "x": 260,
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
            "numericId": "7839525",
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
          "height": 123,
          "measured": {
            "width": 0,
            "height": 123
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_a88207c9-dccd-4eb4-9914-5d818538682b",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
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
            "numericId": "9344647",
            "variable": {
              "id": "c2949f57-ddcb-4bca-acf6-f2ca0d429beb",
              "name": "Stueck",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "%QW0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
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
          "id": "VARIABLE_1be6ce22-e7a5-4b95-8291-c050583910fa",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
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
            "numericId": "8405320",
            "variable": {
              "id": "550e9363-f7d2-4162-abae-17206d083276",
              "name": "Soll_Stueck",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "%MW0",
              "documentation": "vom Modbus-Client geschrieben",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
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
          "id": "VARIABLE_97a66ab7-787b-4bea-8f60-5df809ec2093",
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
            "numericId": "5314363",
            "variable": {
              "id": "abec2548-02ac-48d3-892d-3ee7b5dff62b",
              "name": "Fertig",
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
              "id": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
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
          "id": "e_left-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8_BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de__left-rail_EN",
          "source": "left-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8",
          "target": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de_right-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8__ENO_right-rail",
          "source": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
          "target": "right-rail-rung_main_b88e7959-4ca6-49d3-b37d-71b972eedbb8",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_a88207c9-dccd-4eb4-9914-5d818538682b_BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de__output_IN1",
          "source": "VARIABLE_a88207c9-dccd-4eb4-9914-5d818538682b",
          "target": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_1be6ce22-e7a5-4b95-8291-c050583910fa_BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de__output_IN2",
          "source": "VARIABLE_1be6ce22-e7a5-4b95-8291-c050583910fa",
          "target": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de_VARIABLE_97a66ab7-787b-4bea-8f60-5df809ec2093__OUT_input",
          "source": "BLOCK_6acf7a7e-941a-45ed-9d73-ba420e3ad1de",
          "target": "VARIABLE_97a66ab7-787b-4bea-8f60-5df809ec2093",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2",
      "comment": "Band, stoppt bei fertiger Charge",
      "defaultBounds": [
        327.2,
        130
      ],
      "reactFlowViewport": [
        327.2,
        130
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2",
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
            "numericId": "1973724",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048",
          "type": "parallel",
          "position": {
            "x": 0,
            "y": 47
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
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "3392972",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelCloseReference": "PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_4edb47a5-26c2-4160-8b79-51cd9370391b",
          "type": "contact",
          "position": {
            "x": 41.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 41.4,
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
                  "x": 63.4,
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
                  "x": 41.4,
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
                  "x": 63.4,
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
                "x": 41.4,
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
                "x": 63.4,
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
            "numericId": "8964628",
            "variable": {
              "id": "de13fecf-47bf-445f-a094-64a77370563e",
              "name": "Cmd_Start",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%MX0.0",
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
          "id": "CONTACT_eab6e7af-b506-4d99-a016-f4483ff65191",
          "type": "contact",
          "position": {
            "x": 34.2,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 34.2,
                  "y": 108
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
                  "x": 56.2,
                  "y": 108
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
                  "x": 34.2,
                  "y": 108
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
                  "x": 56.2,
                  "y": 108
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
                "x": 34.2,
                "y": 108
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
                "x": 56.2,
                "y": 108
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
            "numericId": "8635981",
            "variable": {
              "id": "6365d6a5-eff4-4701-9416-072153f6df36",
              "name": "Q1_Band",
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
          "id": "PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78",
          "type": "parallel",
          "position": {
            "x": 96.8,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 96.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 96.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 96.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "1485560",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 96.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 96.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOpenReference": "PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_ede7a6a2-253c-44cb-a359-c5adc157ce1f",
          "type": "contact",
          "position": {
            "x": 130.2,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 130.2,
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
                  "x": 152.2,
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
                  "x": 130.2,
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
                  "x": 152.2,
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
                "x": 130.2,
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
                "x": 152.2,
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
            "numericId": "7534407",
            "variable": {
              "id": "486ac9d7-5a7e-48cd-b5f4-c19f903772a4",
              "name": "Cmd_Stopp",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%MX0.1",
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
          "id": "CONTACT_cfcb3a27-510a-469f-8665-287e0d0380e5",
          "type": "contact",
          "position": {
            "x": 208.2,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 208.2,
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
                  "x": 230.2,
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
                  "x": 208.2,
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
                  "x": 230.2,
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
                "x": 208.2,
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
                "x": 230.2,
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
            "numericId": "3187568",
            "variable": {
              "id": "abec2548-02ac-48d3-892d-3ee7b5dff62b",
              "name": "Fertig",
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
          "id": "COIL_60b8646b-dc33-4b0e-b6d7-a4bd55a4dbe8",
          "type": "coil",
          "position": {
            "x": 279,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 279,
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
                  "x": 301,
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
                  "x": 279,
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
                  "x": 301,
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
                "x": 279,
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
                "x": 301,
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
            "numericId": "5077214",
            "variable": {
              "id": "6365d6a5-eff4-4701-9416-072153f6df36",
              "name": "Q1_Band",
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
          "id": "right-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2",
          "type": "powerRail",
          "position": {
            "x": 327.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 327.2,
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
                  "x": 327.2,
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
                "x": 327.2,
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
            "numericId": "2723326",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2_PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048__left-rail_input",
          "source": "left-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2",
          "target": "PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048_CONTACT_4edb47a5-26c2-4160-8b79-51cd9370391b__output-right_input",
          "source": "PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048",
          "target": "CONTACT_4edb47a5-26c2-4160-8b79-51cd9370391b",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_4edb47a5-26c2-4160-8b79-51cd9370391b_PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78__output_input",
          "source": "CONTACT_4edb47a5-26c2-4160-8b79-51cd9370391b",
          "target": "PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048_CONTACT_eab6e7af-b506-4d99-a016-f4483ff65191__output-down_input",
          "source": "PARALLEL_OPEN_c9705c8d-7e2b-45fe-b156-f302159d6048",
          "target": "CONTACT_eab6e7af-b506-4d99-a016-f4483ff65191",
          "sourceHandle": "output-down",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_eab6e7af-b506-4d99-a016-f4483ff65191_PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78__output_input-down",
          "source": "CONTACT_eab6e7af-b506-4d99-a016-f4483ff65191",
          "target": "PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78",
          "sourceHandle": "output",
          "targetHandle": "input-down"
        },
        {
          "id": "e_PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78_CONTACT_ede7a6a2-253c-44cb-a359-c5adc157ce1f__output-right_input",
          "source": "PARALLEL_CLOSE_cb8f6fe3-7c92-42f8-a770-a4755cc47d78",
          "target": "CONTACT_ede7a6a2-253c-44cb-a359-c5adc157ce1f",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_ede7a6a2-253c-44cb-a359-c5adc157ce1f_CONTACT_cfcb3a27-510a-469f-8665-287e0d0380e5__output_input",
          "source": "CONTACT_ede7a6a2-253c-44cb-a359-c5adc157ce1f",
          "target": "CONTACT_cfcb3a27-510a-469f-8665-287e0d0380e5",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_cfcb3a27-510a-469f-8665-287e0d0380e5_COIL_60b8646b-dc33-4b0e-b6d7-a4bd55a4dbe8__output_input",
          "source": "CONTACT_cfcb3a27-510a-469f-8665-287e0d0380e5",
          "target": "COIL_60b8646b-dc33-4b0e-b6d7-a4bd55a4dbe8",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_60b8646b-dc33-4b0e-b6d7-a4bd55a4dbe8_right-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2__output_right-rail",
          "source": "COIL_60b8646b-dc33-4b0e-b6d7-a4bd55a4dbe8",
          "target": "right-rail-rung_main_d85b6522-a47d-49ac-8d04-75f1771622a2",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    },
    {
      "id": "rung_main_26821114-e832-4a6e-adee-4278966bbaef",
      "comment": "Starts zählen",
      "defaultBounds": [
        321.2,
        126.2
      ],
      "reactFlowViewport": [
        321.2,
        126.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef",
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
            "numericId": "1612437",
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
          "id": "CONTACT_964eab10-e1bf-4230-b6d9-5cbdd92e1f87",
          "type": "contact",
          "position": {
            "x": 33.4,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 33.4,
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
                  "x": 55.4,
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
                  "x": 33.4,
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
                  "x": 55.4,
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
                "x": 33.4,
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
                "x": 55.4,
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
            "numericId": "9735286",
            "variable": {
              "id": "de13fecf-47bf-445f-a094-64a77370563e",
              "name": "Cmd_Start",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%MX0.0",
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
          "id": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "type": "block",
          "position": {
            "x": 184.6,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 184.6,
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
                  "x": 184.6,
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
                  "x": 184.6,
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
                  "x": 247,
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
                  "x": 247,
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
                  "x": 184.6,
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
                  "x": 184.6,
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
                  "x": 184.6,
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
                  "x": 247,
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
                  "x": 247,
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
                "x": 184.6,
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
                "x": 247,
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
            "numericId": "7761555",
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
              "id": "e6a6c910-6cf9-4217-af1a-9e56eb3c62fe",
              "name": "Zaehler",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "CTU"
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
                "handleId": "R",
                "type": "input",
                "variable": {
                  "id": "486ac9d7-5a7e-48cd-b5f4-c19f903772a4",
                  "name": "Cmd_Stopp",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%MX0.1",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "PV",
                "type": "input",
                "variable": {
                  "name": "32767"
                }
              },
              {
                "handleId": "CV",
                "type": "output",
                "variable": {
                  "id": "c2949f57-ddcb-4bca-acf6-f2ca0d429beb",
                  "name": "Stueck",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "%QW0",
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
          "id": "right-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef",
          "type": "powerRail",
          "position": {
            "x": 321.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 321.2,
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
                  "x": 321.2,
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
                "x": 321.2,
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
            "numericId": "6562655",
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
          "id": "VARIABLE_df37ae80-9c5a-4386-920a-d38da04892f6",
          "type": "variable",
          "position": {
            "x": 102.8,
            "y": 61.2
          },
          "width": 69.8,
          "height": 31,
          "measured": {
            "width": 69.8,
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
                  "x": 172.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 172.6,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 172.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "10516433",
            "variable": {
              "id": "486ac9d7-5a7e-48cd-b5f4-c19f903772a4",
              "name": "Cmd_Stopp",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%MX0.1",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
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
          "id": "VARIABLE_1b40b8aa-e290-4e98-a96a-7d8328de8a23",
          "type": "variable",
          "position": {
            "x": 102.8,
            "y": 92.2
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 172.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 172.6,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 172.6,
                "y": 101.2
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "9557560",
            "variable": {
              "name": "32767"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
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
          "id": "VARIABLE_c5eb76c6-e835-45a0-8958-3d8fc098e556",
          "type": "variable",
          "position": {
            "x": 259,
            "y": 61.2
          },
          "width": 48.199999999999996,
          "height": 31,
          "measured": {
            "width": 48.199999999999996,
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
                  "x": 259,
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
                  "x": 259,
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
                "x": 259,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4553667",
            "variable": {
              "id": "c2949f57-ddcb-4bca-acf6-f2ca0d429beb",
              "name": "Stueck",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "%QW0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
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
          "id": "e_left-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef_CONTACT_964eab10-e1bf-4230-b6d9-5cbdd92e1f87__left-rail_input",
          "source": "left-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef",
          "target": "CONTACT_964eab10-e1bf-4230-b6d9-5cbdd92e1f87",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_964eab10-e1bf-4230-b6d9-5cbdd92e1f87_BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4__output_CU",
          "source": "CONTACT_964eab10-e1bf-4230-b6d9-5cbdd92e1f87",
          "target": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "sourceHandle": "output",
          "targetHandle": "CU"
        },
        {
          "id": "e_BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4_right-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef__Q_right-rail",
          "source": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "target": "right-rail-rung_main_26821114-e832-4a6e-adee-4278966bbaef",
          "sourceHandle": "Q",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_df37ae80-9c5a-4386-920a-d38da04892f6_BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4__output_R",
          "source": "VARIABLE_df37ae80-9c5a-4386-920a-d38da04892f6",
          "target": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "sourceHandle": "output",
          "targetHandle": "R"
        },
        {
          "id": "e_VARIABLE_1b40b8aa-e290-4e98-a96a-7d8328de8a23_BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4__output_PV",
          "source": "VARIABLE_1b40b8aa-e290-4e98-a96a-7d8328de8a23",
          "target": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "sourceHandle": "output",
          "targetHandle": "PV"
        },
        {
          "id": "e_BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4_VARIABLE_c5eb76c6-e835-45a0-8958-3d8fc098e556__CV_input",
          "source": "BLOCK_377e4292-7905-425e-b3c1-6f1a947fe6a4",
          "target": "VARIABLE_c5eb76c6-e835-45a0-8958-3d8fc098e556",
          "sourceHandle": "CV",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
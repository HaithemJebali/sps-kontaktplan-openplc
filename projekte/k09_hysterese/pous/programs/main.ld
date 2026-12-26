PROGRAM main
  VAR
    Fuellstand : INT AT %IW1; (* Behälter in Prozent *)
    Ein_ab : INT := 80; (* Pumpe ein ab *)
    Aus_unter : INT := 20; (* Pumpe aus unter *)
    Ueber_Ein : BOOL;
    Unter_Aus : BOOL;
    Pumpe : RS;
    K1_Pumpe : BOOL AT %QX0.0;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a",
      "comment": "Obere Schaltschwelle",
      "defaultBounds": [
        274.4,
        110
      ],
      "reactFlowViewport": [
        274.4,
        110
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a",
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
            "numericId": "10828867",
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
          "id": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "type": "block",
          "position": {
            "x": 103,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 103,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 178.6,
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
                  "x": 178.6,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 178.6,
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
                  "x": 178.6,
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
                "x": 103,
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
                "x": 178.6,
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
            "numericId": "8288338",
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
                  "id": "d97cf83b-44fb-4a9f-bc1e-a93507aad92b",
                  "name": "Fuellstand",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "%IW1",
                  "documentation": "Behälter in Prozent",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "824c8ff0-e9cc-458f-9726-de0beae79e98",
                  "name": "Ein_ab",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "documentation": "Pumpe ein ab",
                  "debug": false,
                  "initialValue": "80"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "55fe3b92-215e-4591-b6ab-2713bc230bd6",
                  "name": "Ueber_Ein",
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
          "id": "right-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a",
          "type": "powerRail",
          "position": {
            "x": 274.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 274.4,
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
                  "x": 274.4,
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
                "x": 274.4,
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
            "numericId": "5226364",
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
          "id": "VARIABLE_23b9cd29-da6f-4b5f-af1c-322c30fe1fef",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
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
                  "x": 91,
                  "y": 54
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
                  "x": 91,
                  "y": 54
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
                "x": 91,
                "y": 54
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "10647548",
            "variable": {
              "id": "d97cf83b-44fb-4a9f-bc1e-a93507aad92b",
              "name": "Fuellstand",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "%IW1",
              "documentation": "Behälter in Prozent",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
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
          "id": "VARIABLE_619dd95d-f3fd-4ebe-91cd-e3d32cbc8e8a",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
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
                  "x": 91,
                  "y": 85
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
                  "x": 91,
                  "y": 85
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
                "x": 91,
                "y": 85
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "8310240",
            "variable": {
              "id": "824c8ff0-e9cc-458f-9726-de0beae79e98",
              "name": "Ein_ab",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "Pumpe ein ab",
              "debug": false,
              "initialValue": "80"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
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
          "id": "VARIABLE_e82366b7-3956-4472-850c-29527480ae3c",
          "type": "variable",
          "position": {
            "x": 190.6,
            "y": 45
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 190.6,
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
                  "x": 190.6,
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
                "x": 190.6,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10489740",
            "variable": {
              "id": "55fe3b92-215e-4591-b6ab-2713bc230bd6",
              "name": "Ueber_Ein",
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
              "id": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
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
          "id": "e_left-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a_BLOCK_b6b16a49-5c35-4521-a597-a916be75c277__left-rail_EN",
          "source": "left-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a",
          "target": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_b6b16a49-5c35-4521-a597-a916be75c277_right-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a__ENO_right-rail",
          "source": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "target": "right-rail-rung_main_4ca66d57-716e-4743-8292-8fd070bfef2a",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_23b9cd29-da6f-4b5f-af1c-322c30fe1fef_BLOCK_b6b16a49-5c35-4521-a597-a916be75c277__output_IN1",
          "source": "VARIABLE_23b9cd29-da6f-4b5f-af1c-322c30fe1fef",
          "target": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_619dd95d-f3fd-4ebe-91cd-e3d32cbc8e8a_BLOCK_b6b16a49-5c35-4521-a597-a916be75c277__output_IN2",
          "source": "VARIABLE_619dd95d-f3fd-4ebe-91cd-e3d32cbc8e8a",
          "target": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_b6b16a49-5c35-4521-a597-a916be75c277_VARIABLE_e82366b7-3956-4472-850c-29527480ae3c__OUT_input",
          "source": "BLOCK_b6b16a49-5c35-4521-a597-a916be75c277",
          "target": "VARIABLE_e82366b7-3956-4472-850c-29527480ae3c",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164",
      "comment": "Untere Schaltschwelle",
      "defaultBounds": [
        274.4,
        110
      ],
      "reactFlowViewport": [
        274.4,
        110
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164",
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
            "numericId": "1399732",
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
          "id": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "type": "block",
          "position": {
            "x": 103,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 103,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 178.6,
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
                  "x": 178.6,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 103,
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
                  "x": 178.6,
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
                  "x": 178.6,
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
                "x": 103,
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
                "x": 178.6,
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
            "numericId": "3622872",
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
                  "id": "d97cf83b-44fb-4a9f-bc1e-a93507aad92b",
                  "name": "Fuellstand",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "%IW1",
                  "documentation": "Behälter in Prozent",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "id": "cde372fb-7741-4ec7-82ed-041a3e8c92c2",
                  "name": "Aus_unter",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "documentation": "Pumpe aus unter",
                  "debug": false,
                  "initialValue": "20"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "eec0fa70-4bbe-4c07-ba88-4f42610b4830",
                  "name": "Unter_Aus",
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
          "id": "right-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164",
          "type": "powerRail",
          "position": {
            "x": 274.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 274.4,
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
                  "x": 274.4,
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
                "x": 274.4,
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
            "numericId": "5411578",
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
          "id": "VARIABLE_6d74ef19-12fb-4d8a-8917-1cf5a0ae16c9",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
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
                  "x": 91,
                  "y": 54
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
                  "x": 91,
                  "y": 54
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
                "x": 91,
                "y": 54
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "4122363",
            "variable": {
              "id": "d97cf83b-44fb-4a9f-bc1e-a93507aad92b",
              "name": "Fuellstand",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "%IW1",
              "documentation": "Behälter in Prozent",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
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
          "id": "VARIABLE_c4f0c603-57e4-4d82-b803-8f727caab246",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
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
                  "x": 91,
                  "y": 85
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
                  "x": 91,
                  "y": 85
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
                "x": 91,
                "y": 85
              },
              "relPosition": {
                "x": 77,
                "y": 9
              }
            },
            "numericId": "8637149",
            "variable": {
              "id": "cde372fb-7741-4ec7-82ed-041a3e8c92c2",
              "name": "Aus_unter",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "Pumpe aus unter",
              "debug": false,
              "initialValue": "20"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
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
          "id": "VARIABLE_74d80dfe-c91b-434c-96cb-86fad5913770",
          "type": "variable",
          "position": {
            "x": 190.6,
            "y": 45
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 190.6,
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
                  "x": 190.6,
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
                "x": 190.6,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6406194",
            "variable": {
              "id": "eec0fa70-4bbe-4c07-ba88-4f42610b4830",
              "name": "Unter_Aus",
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
              "id": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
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
          "id": "e_left-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164_BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab__left-rail_EN",
          "source": "left-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164",
          "target": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab_right-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164__ENO_right-rail",
          "source": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "target": "right-rail-rung_main_8c8da48d-d5ad-446c-b8d1-2ef866a20164",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_6d74ef19-12fb-4d8a-8917-1cf5a0ae16c9_BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab__output_IN1",
          "source": "VARIABLE_6d74ef19-12fb-4d8a-8917-1cf5a0ae16c9",
          "target": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_c4f0c603-57e4-4d82-b803-8f727caab246_BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab__output_IN2",
          "source": "VARIABLE_c4f0c603-57e4-4d82-b803-8f727caab246",
          "target": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab_VARIABLE_74d80dfe-c91b-434c-96cb-86fad5913770__OUT_input",
          "source": "BLOCK_986dc612-1c1d-4dd4-8004-d60fae3d29ab",
          "target": "VARIABLE_74d80dfe-c91b-434c-96cb-86fad5913770",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_2f9bb610-337c-418f-90a1-6a61b447f012",
      "comment": "Zweipunktverhalten",
      "defaultBounds": [
        342.6,
        95.2
      ],
      "reactFlowViewport": [
        342.6,
        95.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012",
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
            "numericId": "6395450",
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
          "id": "CONTACT_f57d3c0f-da9c-4095-a457-d0cd0f2e22a4",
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
            "numericId": "3004726",
            "variable": {
              "id": "55fe3b92-215e-4591-b6ab-2713bc230bd6",
              "name": "Ueber_Ein",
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
          "id": "BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63",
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
                "id": "S",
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
                "id": "R1",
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
                  "x": 247,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q1",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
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
                "id": "S",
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
                "id": "R1",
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
                  "x": 247,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q1",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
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
              "id": "S",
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
              "id": "Q1",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "10806663",
            "variant": {
              "name": "RS",
              "type": "function-block",
              "variables": [
                {
                  "name": "S",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "R1",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Q1",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "The RS bistable is a latch where the Reset dominates.",
              "extensible": false
            },
            "variable": {
              "id": "1d32990a-6427-47da-85d1-6ac038747625",
              "name": "Pumpe",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "RS"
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
                "handleId": "R1",
                "type": "input",
                "variable": {
                  "id": "eec0fa70-4bbe-4c07-ba88-4f42610b4830",
                  "name": "Unter_Aus",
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
          "id": "COIL_7564694f-0bee-4ef0-ad64-bbf4d9e062a6",
          "type": "coil",
          "position": {
            "x": 290.8,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 290.8,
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
                  "x": 312.8,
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
                  "x": 290.8,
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
                  "x": 312.8,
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
                "x": 290.8,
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
                "x": 312.8,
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
            "numericId": "7493773",
            "variable": {
              "id": "7aa105c4-3985-4d5d-9ecf-171357b4b7d3",
              "name": "K1_Pumpe",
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
          "id": "right-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012",
          "type": "powerRail",
          "position": {
            "x": 342.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 342.6,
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
                  "x": 342.6,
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
                "x": 342.6,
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
            "numericId": "7758179",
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
          "id": "VARIABLE_3efbde10-2d48-4e11-82bd-66102b185de9",
          "type": "variable",
          "position": {
            "x": 102.8,
            "y": 61.2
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
            "numericId": "1539794",
            "variable": {
              "id": "eec0fa70-4bbe-4c07-ba88-4f42610b4830",
              "name": "Unter_Aus",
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
            "variant": "input",
            "block": {
              "id": "BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63",
              "handleId": "R1",
              "variableType": {
                "name": "R1",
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
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012_CONTACT_f57d3c0f-da9c-4095-a457-d0cd0f2e22a4__left-rail_input",
          "source": "left-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012",
          "target": "CONTACT_f57d3c0f-da9c-4095-a457-d0cd0f2e22a4",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f57d3c0f-da9c-4095-a457-d0cd0f2e22a4_BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63__output_S",
          "source": "CONTACT_f57d3c0f-da9c-4095-a457-d0cd0f2e22a4",
          "target": "BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63",
          "sourceHandle": "output",
          "targetHandle": "S"
        },
        {
          "id": "e_BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63_COIL_7564694f-0bee-4ef0-ad64-bbf4d9e062a6__Q1_input",
          "source": "BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63",
          "target": "COIL_7564694f-0bee-4ef0-ad64-bbf4d9e062a6",
          "sourceHandle": "Q1",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_7564694f-0bee-4ef0-ad64-bbf4d9e062a6_right-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012__output_right-rail",
          "source": "COIL_7564694f-0bee-4ef0-ad64-bbf4d9e062a6",
          "target": "right-rail-rung_main_2f9bb610-337c-418f-90a1-6a61b447f012",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_3efbde10-2d48-4e11-82bd-66102b185de9_BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63__output_R1",
          "source": "VARIABLE_3efbde10-2d48-4e11-82bd-66102b185de9",
          "target": "BLOCK_596badbd-8a83-41bb-a3ff-e5ed751b7b63",
          "sourceHandle": "output",
          "targetHandle": "R1"
        }
      ]
    }
  ]
}
END_PROGRAM
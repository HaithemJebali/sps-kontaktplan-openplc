PROGRAM main
  VAR
    Ziel : REAL := 1500.0;
    W_fest : REAL;
    W_uhr : REAL;
    R1 : Rampe;
    R2 : Rampe_Uhr;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820",
      "comment": "Zykluszeit als Eingang (0,02 s)",
      "defaultBounds": [
        282.8,
        131.2
      ],
      "reactFlowViewport": [
        282.8,
        131.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820",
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
            "numericId": "2724689",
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
          "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "type": "block",
          "position": {
            "x": 67,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                "x": 67,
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
                "x": 208.6,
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
            "numericId": "2895992",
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
              "id": "573f14d3-3e38-4d3f-93ed-cb275fb0488a",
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
                  "id": "ecdc7318-ad6f-43ba-8a78-e9bbacf0f43a",
                  "name": "Ziel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "1500.0"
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
                  "id": "f233139e-4182-4123-9210-cb3970897aed",
                  "name": "W_fest",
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
          "id": "right-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820",
          "type": "powerRail",
          "position": {
            "x": 282.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 282.8,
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
                  "x": 282.8,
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
                "x": 282.8,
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
            "numericId": "3080465",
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
          "id": "VARIABLE_44629473-5a75-4036-8118-e644df6e4f20",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 61.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 55,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 41,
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
                  "x": 55,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 41,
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
                "x": 55,
                "y": 70.2
              },
              "relPosition": {
                "x": 41,
                "y": 9
              }
            },
            "numericId": "9136325",
            "variable": {
              "id": "ecdc7318-ad6f-43ba-8a78-e9bbacf0f43a",
              "name": "Ziel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "1500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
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
          "id": "VARIABLE_97bd8f76-912a-4a47-8216-2731f90e98b3",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 79.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 55,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 41,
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
                  "x": 55,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 41,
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
                "x": 55,
                "y": 88.2
              },
              "relPosition": {
                "x": 41,
                "y": 9
              }
            },
            "numericId": "8921840",
            "variable": {
              "name": "500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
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
          "id": "VARIABLE_5ed0e84b-fbf1-4721-9d49-d8906d8d0336",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 97.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 55,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 41,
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
                  "x": 55,
                  "y": 106.2
                },
                "relPosition": {
                  "x": 41,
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
                "x": 55,
                "y": 106.2
              },
              "relPosition": {
                "x": 41,
                "y": 9
              }
            },
            "numericId": "8879262",
            "variable": {
              "name": "0.02"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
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
          "id": "VARIABLE_b070c596-763f-4451-87ec-3f2c8bda23f6",
          "type": "variable",
          "position": {
            "x": 220.6,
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
                  "x": 220.6,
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
                  "x": 220.6,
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
                "x": 220.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "2444993",
            "variable": {
              "id": "f233139e-4182-4123-9210-cb3970897aed",
              "name": "W_fest",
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
              "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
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
          "id": "VARIABLE_950d015b-8e76-4fe5-a889-9fcd162167c7",
          "type": "variable",
          "position": {
            "x": 220.6,
            "y": 79.2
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
                  "x": 220.6,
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
                  "x": 220.6,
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
                "x": 220.6,
                "y": 88.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "2430611",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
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
          "id": "e_left-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4__left-rail_EN",
          "source": "left-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820",
          "target": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4_right-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820__ENO_right-rail",
          "source": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "target": "right-rail-rung_main_6e3f0367-501c-4a3f-b2f8-5179d41eb820",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_44629473-5a75-4036-8118-e644df6e4f20_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4__output_Ziel",
          "source": "VARIABLE_44629473-5a75-4036-8118-e644df6e4f20",
          "target": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "sourceHandle": "output",
          "targetHandle": "Ziel"
        },
        {
          "id": "e_VARIABLE_97bd8f76-912a-4a47-8216-2731f90e98b3_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4__output_Steigung",
          "source": "VARIABLE_97bd8f76-912a-4a47-8216-2731f90e98b3",
          "target": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "sourceHandle": "output",
          "targetHandle": "Steigung"
        },
        {
          "id": "e_VARIABLE_5ed0e84b-fbf1-4721-9d49-d8906d8d0336_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4__output_Zyklus_s",
          "source": "VARIABLE_5ed0e84b-fbf1-4721-9d49-d8906d8d0336",
          "target": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "sourceHandle": "output",
          "targetHandle": "Zyklus_s"
        },
        {
          "id": "e_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4_VARIABLE_b070c596-763f-4451-87ec-3f2c8bda23f6__Wert_input",
          "source": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "target": "VARIABLE_b070c596-763f-4451-87ec-3f2c8bda23f6",
          "sourceHandle": "Wert",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4_VARIABLE_950d015b-8e76-4fe5-a889-9fcd162167c7__Erreicht_input",
          "source": "BLOCK_e8c2656f-c391-4314-a041-fd1be23b4bf4",
          "target": "VARIABLE_950d015b-8e76-4fe5-a889-9fcd162167c7",
          "sourceHandle": "Erreicht",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383",
      "comment": "Zykluszeit gemessen",
      "defaultBounds": [
        275.6,
        113.2
      ],
      "reactFlowViewport": [
        275.6,
        113.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383",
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
            "numericId": "7750635",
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
          "height": 113.2,
          "measured": {
            "width": 0,
            "height": 113.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "type": "block",
          "position": {
            "x": 67,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 67,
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
                  "x": 67,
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
                  "x": 67,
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
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 208.6,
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
                  "x": 208.6,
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
                  "x": 208.6,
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
                "x": 67,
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
                "x": 208.6,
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
            "numericId": "9217698",
            "variant": {
              "name": "Rampe_Uhr",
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
              "documentation": "Rampe, die ihre Zykluszeit selbst misst",
              "extensible": false
            },
            "variable": {
              "id": "edd1aecd-d92a-4255-8fe7-1fa77d07e976",
              "name": "R2",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Rampe_Uhr"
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
                  "id": "ecdc7318-ad6f-43ba-8a78-e9bbacf0f43a",
                  "name": "Ziel",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "1500.0"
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
                "handleId": "Wert",
                "type": "output",
                "variable": {
                  "id": "a1c9bfa9-c2d5-4126-a1c6-e40d907f2210",
                  "name": "W_uhr",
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
          "width": 141.6,
          "height": 77,
          "measured": {
            "width": 141.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383",
          "type": "powerRail",
          "position": {
            "x": 275.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 275.6,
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
                  "x": 275.6,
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
                "x": 275.6,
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
            "numericId": "6151875",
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
          "height": 113.2,
          "measured": {
            "width": 0,
            "height": 113.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_6c67546c-f842-4bef-b0ac-6abffcf568d7",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 61.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 55,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 41,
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
                  "x": 55,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 41,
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
                "x": 55,
                "y": 70.2
              },
              "relPosition": {
                "x": 41,
                "y": 9
              }
            },
            "numericId": "10081844",
            "variable": {
              "id": "ecdc7318-ad6f-43ba-8a78-e9bbacf0f43a",
              "name": "Ziel",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "1500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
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
          "id": "VARIABLE_046473c6-7e63-40cb-9afe-21e1213c101d",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 79.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 55,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 41,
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
                  "x": 55,
                  "y": 88.2
                },
                "relPosition": {
                  "x": 41,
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
                "x": 55,
                "y": 88.2
              },
              "relPosition": {
                "x": 41,
                "y": 9
              }
            },
            "numericId": "10520393",
            "variable": {
              "name": "500.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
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
          "id": "VARIABLE_6b11c48c-8637-4f9b-a818-6bdd50952fa1",
          "type": "variable",
          "position": {
            "x": 220.6,
            "y": 61.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 220.6,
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
                  "x": 220.6,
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
                "x": 220.6,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9912934",
            "variable": {
              "id": "a1c9bfa9-c2d5-4126-a1c6-e40d907f2210",
              "name": "W_uhr",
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
              "id": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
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
          "id": "VARIABLE_9a169ea4-b6d7-4027-b73f-3441b1d6bd89",
          "type": "variable",
          "position": {
            "x": 220.6,
            "y": 79.2
          },
          "width": 41,
          "height": 18,
          "measured": {
            "width": 41,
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
                  "x": 220.6,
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
                  "x": 220.6,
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
                "x": 220.6,
                "y": 88.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4492355",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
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
          "id": "e_left-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271__left-rail_EN",
          "source": "left-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383",
          "target": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271_right-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383__ENO_right-rail",
          "source": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "target": "right-rail-rung_main_20ea34cc-d490-4eb2-b8ab-f742d6f22383",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_6c67546c-f842-4bef-b0ac-6abffcf568d7_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271__output_Ziel",
          "source": "VARIABLE_6c67546c-f842-4bef-b0ac-6abffcf568d7",
          "target": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "sourceHandle": "output",
          "targetHandle": "Ziel"
        },
        {
          "id": "e_VARIABLE_046473c6-7e63-40cb-9afe-21e1213c101d_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271__output_Steigung",
          "source": "VARIABLE_046473c6-7e63-40cb-9afe-21e1213c101d",
          "target": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "sourceHandle": "output",
          "targetHandle": "Steigung"
        },
        {
          "id": "e_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271_VARIABLE_6b11c48c-8637-4f9b-a818-6bdd50952fa1__Wert_input",
          "source": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "target": "VARIABLE_6b11c48c-8637-4f9b-a818-6bdd50952fa1",
          "sourceHandle": "Wert",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271_VARIABLE_9a169ea4-b6d7-4027-b73f-3441b1d6bd89__Erreicht_input",
          "source": "BLOCK_7efc87c7-928f-40e1-ab0d-d24d3e26e271",
          "target": "VARIABLE_9a169ea4-b6d7-4027-b73f-3441b1d6bd89",
          "sourceHandle": "Erreicht",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
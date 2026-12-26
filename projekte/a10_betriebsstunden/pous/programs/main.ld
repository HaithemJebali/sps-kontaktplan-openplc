PROGRAM main
  VAR
    S1_Start : BOOL AT %IX0.0;
    S0_Stopp : BOOL AT %IX0.1;
    K1_RM : BOOL AT %IX0.2;
    K1_Band : BOOL AT %QX0.0;
    M1 : Motor_BH;
    Stunden : DINT;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877",
      "comment": "Band",
      "defaultBounds": [
        540.1999999999999,
        193.2
      ],
      "reactFlowViewport": [
        540.1999999999999,
        193.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877",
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
            "numericId": "9386911",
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
          "height": 193.2,
          "measured": {
            "width": 0,
            "height": 193.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_78d2929f-6946-48a7-bc2c-9f026accbe75",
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
            "variant": "default",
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
            "numericId": "1293702",
            "variable": {
              "id": "09aa882f-af2b-4cdb-8b67-4e1bbf92e136",
              "name": "S1_Start",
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
          "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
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
                "id": "Ein",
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
                "id": "Aus_ok",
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
                "id": "Freigabe",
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
                  "y": 119.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 95
                },
                "id": "Rueckmeldung",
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
                  "x": 170.2,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 126
                },
                "id": "Quittieren",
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
                  "x": 170.2,
                  "y": 168.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 144
                },
                "id": "Ueberwachung",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 384.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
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
                  "x": 384.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 214.2,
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
              },
              {
                "glbPosition": {
                  "x": 384.4,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 77
                },
                "id": "Betriebsstunden",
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
                  "x": 170.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "Ein",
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
                "id": "Aus_ok",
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
                "id": "Freigabe",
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
                  "y": 119.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 95
                },
                "id": "Rueckmeldung",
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
                  "x": 170.2,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 126
                },
                "id": "Quittieren",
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
                  "x": 170.2,
                  "y": 168.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 144
                },
                "id": "Ueberwachung",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 384.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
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
                  "x": 384.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 214.2,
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
              },
              {
                "glbPosition": {
                  "x": 384.4,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 77
                },
                "id": "Betriebsstunden",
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
                "x": 170.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "Ein",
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
                "x": 384.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 214.2,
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
            "numericId": "5013461",
            "variant": {
              "name": "Motor_BH",
              "type": "function-block",
              "variables": [
                {
                  "name": "Ein",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Aus_ok",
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
                  "name": "Rueckmeldung",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Quittieren",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ueberwachung",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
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
                },
                {
                  "name": "Betriebsstunden",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  }
                }
              ],
              "documentation": "Motor mit Selbsthaltung und Rückmeldeüberwachung",
              "extensible": false
            },
            "variable": {
              "id": "7d24d64c-46f3-4bd0-81d2-f085af084672",
              "name": "M1",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Motor_BH"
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
                "handleId": "Aus_ok",
                "type": "input",
                "variable": {
                  "id": "0b566a3a-2e56-4852-92b2-7671d5428cf3",
                  "name": "S0_Stopp",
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
                "handleId": "Freigabe",
                "type": "input",
                "variable": {
                  "name": "TRUE"
                }
              },
              {
                "handleId": "Rueckmeldung",
                "type": "input",
                "variable": {
                  "id": "640e9286-42b5-43cb-84dc-ebfde1bef174",
                  "name": "K1_RM",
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
                "handleId": "Quittieren",
                "type": "input",
                "variable": {
                  "name": "FALSE"
                }
              },
              {
                "handleId": "Betriebsstunden",
                "type": "output",
                "variable": {
                  "id": "02075b9e-0e38-4e72-817d-e3abd6616856",
                  "name": "Stunden",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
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
          "width": 214.2,
          "height": 157,
          "measured": {
            "width": 214.2,
            "height": 157
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_39af9270-4696-4a33-815c-62d05d24af71",
          "type": "coil",
          "position": {
            "x": 491.99999999999994,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 491.99999999999994,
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
                  "x": 514,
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
                  "x": 491.99999999999994,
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
                  "x": 514,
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
                "x": 491.99999999999994,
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
                "x": 514,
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
            "numericId": "10667808",
            "variable": {
              "id": "0e7d9ec9-8e6d-4fd8-8709-ec5b9b8b3077",
              "name": "K1_Band",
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
          "id": "right-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877",
          "type": "powerRail",
          "position": {
            "x": 540.1999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 540.1999999999999,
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
                  "x": 540.1999999999999,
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
                "x": 540.1999999999999,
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
            "numericId": "9746602",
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
          "height": 193.2,
          "measured": {
            "width": 0,
            "height": 193.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_2d6aad24-1678-41ca-9f1a-bc185933169f",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 61.2
          },
          "width": 62.599999999999994,
          "height": 31,
          "measured": {
            "width": 62.599999999999994,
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
                  "y": 70.2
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
                  "x": 158.2,
                  "y": 70.2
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
                "x": 158.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "4736046",
            "variable": {
              "id": "0b566a3a-2e56-4852-92b2-7671d5428cf3",
              "name": "S0_Stopp",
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
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
              "handleId": "Aus_ok",
              "variableType": {
                "name": "Aus_ok",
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
          "id": "VARIABLE_a80e5393-f511-43b5-b40c-cf0d95a0e919",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 92.2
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
                  "x": 158.2,
                  "y": 101.2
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
                  "x": 158.2,
                  "y": 101.2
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
                "x": 158.2,
                "y": 101.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "4950946",
            "variable": {
              "name": "TRUE"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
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
          "id": "VARIABLE_9137375a-eb0b-49e8-a2ee-25fe469b024a",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 110.2
          },
          "width": 62.599999999999994,
          "height": 31,
          "measured": {
            "width": 62.599999999999994,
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
                  "y": 119.2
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
                  "x": 158.2,
                  "y": 119.2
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
                "x": 158.2,
                "y": 119.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "9816063",
            "variable": {
              "id": "640e9286-42b5-43cb-84dc-ebfde1bef174",
              "name": "K1_RM",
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
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
              "handleId": "Rueckmeldung",
              "variableType": {
                "name": "Rueckmeldung",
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
          "id": "VARIABLE_24c8fca4-657f-4643-affa-7693e0884c73",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 141.2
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
                  "x": 158.2,
                  "y": 150.2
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
                  "x": 158.2,
                  "y": 150.2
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
                "x": 158.2,
                "y": 150.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "8738387",
            "variable": {
              "name": "FALSE"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
              "handleId": "Quittieren",
              "variableType": {
                "name": "Quittieren",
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
          "id": "VARIABLE_c6616e5e-451e-4e59-8a8a-1ea1296bb36f",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 159.2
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
                  "x": 158.2,
                  "y": 168.2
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
                  "x": 158.2,
                  "y": 168.2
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
                "x": 158.2,
                "y": 168.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "7789605",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
              "handleId": "Ueberwachung",
              "variableType": {
                "name": "Ueberwachung",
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
          "id": "VARIABLE_393a146d-db0a-4f03-bd1b-3aae1c0f04f5",
          "type": "variable",
          "position": {
            "x": 396.4,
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 396.4,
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
                  "x": 396.4,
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
                "x": 396.4,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9453238",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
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
        },
        {
          "id": "VARIABLE_2c7ba5de-1729-4ab2-8552-63d312b04455",
          "type": "variable",
          "position": {
            "x": 396.4,
            "y": 92.2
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 396.4,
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
                  "x": 396.4,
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
                "x": 396.4,
                "y": 101.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6705689",
            "variable": {
              "id": "02075b9e-0e38-4e72-817d-e3abd6616856",
              "name": "Stunden",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
              "handleId": "Betriebsstunden",
              "variableType": {
                "name": "Betriebsstunden",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "DINT"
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
          "id": "e_left-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877_CONTACT_78d2929f-6946-48a7-bc2c-9f026accbe75__left-rail_input",
          "source": "left-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877",
          "target": "CONTACT_78d2929f-6946-48a7-bc2c-9f026accbe75",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_78d2929f-6946-48a7-bc2c-9f026accbe75_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Ein",
          "source": "CONTACT_78d2929f-6946-48a7-bc2c-9f026accbe75",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Ein"
        },
        {
          "id": "e_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa_COIL_39af9270-4696-4a33-815c-62d05d24af71__Befehl_input",
          "source": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "target": "COIL_39af9270-4696-4a33-815c-62d05d24af71",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_39af9270-4696-4a33-815c-62d05d24af71_right-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877__output_right-rail",
          "source": "COIL_39af9270-4696-4a33-815c-62d05d24af71",
          "target": "right-rail-rung_main_9cbc1703-db0e-4c29-8f38-c464fe13a877",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_2d6aad24-1678-41ca-9f1a-bc185933169f_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Aus_ok",
          "source": "VARIABLE_2d6aad24-1678-41ca-9f1a-bc185933169f",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Aus_ok"
        },
        {
          "id": "e_VARIABLE_a80e5393-f511-43b5-b40c-cf0d95a0e919_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Freigabe",
          "source": "VARIABLE_a80e5393-f511-43b5-b40c-cf0d95a0e919",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_9137375a-eb0b-49e8-a2ee-25fe469b024a_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Rueckmeldung",
          "source": "VARIABLE_9137375a-eb0b-49e8-a2ee-25fe469b024a",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Rueckmeldung"
        },
        {
          "id": "e_VARIABLE_24c8fca4-657f-4643-affa-7693e0884c73_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Quittieren",
          "source": "VARIABLE_24c8fca4-657f-4643-affa-7693e0884c73",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Quittieren"
        },
        {
          "id": "e_VARIABLE_c6616e5e-451e-4e59-8a8a-1ea1296bb36f_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa__output_Ueberwachung",
          "source": "VARIABLE_c6616e5e-451e-4e59-8a8a-1ea1296bb36f",
          "target": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "sourceHandle": "output",
          "targetHandle": "Ueberwachung"
        },
        {
          "id": "e_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa_VARIABLE_393a146d-db0a-4f03-bd1b-3aae1c0f04f5__Stoerung_input",
          "source": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "target": "VARIABLE_393a146d-db0a-4f03-bd1b-3aae1c0f04f5",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa_VARIABLE_2c7ba5de-1729-4ab2-8552-63d312b04455__Betriebsstunden_input",
          "source": "BLOCK_3cc513c7-9c75-43b0-a652-430544a1d7fa",
          "target": "VARIABLE_2c7ba5de-1729-4ab2-8552-63d312b04455",
          "sourceHandle": "Betriebsstunden",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
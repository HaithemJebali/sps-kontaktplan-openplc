PROGRAM main
  VAR
    S1_Start_Band : BOOL AT %IX0.0;
    S2_Start_Ruehrer : BOOL AT %IX0.1;
    S0_Stopp : BOOL AT %IX0.2; (* Öffner *)
    S3_Quittieren : BOOL AT %IX0.3;
    K1_RM : BOOL AT %IX0.4; (* Rückmeldung Schütz Band *)
    K2_RM : BOOL AT %IX0.5; (* Rückmeldung Schütz Rührer *)
    K1_Band : BOOL AT %QX0.0;
    K2_Ruehrer : BOOL AT %QX0.1;
    H1_Stoerung_Band : BOOL AT %QX0.2;
    H2_Stoerung_Ruehrer : BOOL AT %QX0.3;
    M1 : Motor; (* Instanz Band *)
    M2 : Motor; (* Instanz Rührer *)
    LT1_Roh : UINT AT %IW0;
    Gewicht_g : REAL;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d",
      "comment": "Förderband",
      "defaultBounds": [
        630.8,
        206.2
      ],
      "reactFlowViewport": [
        630.8,
        206.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d",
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
            "numericId": "6089468",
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
          "height": 206.2,
          "measured": {
            "width": 0,
            "height": 206.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_5b732b61-91c7-424d-9cf2-ff1b197e1595",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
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
                  "x": 69.8,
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
                  "x": 47.8,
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
                  "x": 69.8,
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
                "x": 47.8,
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
                "x": 69.8,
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
            "numericId": "10230575",
            "variable": {
              "id": "c80addbb-bc5b-4790-a7f3-f3621ed49ff6",
              "name": "S1_Start_Band",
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
          "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "type": "block",
          "position": {
            "x": 242.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
                  "y": 181.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 157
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
                  "x": 410.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 410.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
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
                  "x": 242.2,
                  "y": 181.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 157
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
                  "x": 410.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 410.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 168,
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
                "x": 242.2,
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
                "x": 410.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 168,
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
            "numericId": "10093428",
            "variant": {
              "name": "Motor",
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
                }
              ],
              "documentation": "Motor mit Selbsthaltung und Rückmeldeüberwachung",
              "extensible": false
            },
            "variable": {
              "id": "62735351-92df-454d-ad74-ef9436a10ef3",
              "name": "M1",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Motor"
              },
              "location": "",
              "documentation": "Instanz Band",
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
                  "id": "1c617023-eea0-4872-ab10-334963cfd5dc",
                  "name": "S0_Stopp",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.2",
                  "documentation": "Öffner",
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
                  "id": "1bb6f97d-9d55-4d11-8f9d-71c31c0c5bda",
                  "name": "K1_RM",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.4",
                  "documentation": "Rückmeldung Schütz Band",
                  "debug": false
                }
              },
              {
                "handleId": "Quittieren",
                "type": "input",
                "variable": {
                  "id": "20d7f143-ce66-47f6-a011-a0d62f48fb34",
                  "name": "S3_Quittieren",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.3",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Stoerung",
                "type": "output",
                "variable": {
                  "id": "44374722-b8c5-4ea0-97d5-0f74022a14a4",
                  "name": "H1_Stoerung_Band",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.2",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 168,
          "height": 170,
          "measured": {
            "width": 168,
            "height": 170
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_88260740-e817-443d-ad7b-28be77811ffc",
          "type": "coil",
          "position": {
            "x": 582.6,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.6,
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
                  "x": 604.6,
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
                  "x": 582.6,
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
                  "x": 604.6,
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
                "x": 582.6,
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
                "x": 604.6,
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
            "numericId": "6902844",
            "variable": {
              "id": "e14e842f-4286-4729-a060-b3983b09dd44",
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
          "id": "right-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d",
          "type": "powerRail",
          "position": {
            "x": 630.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 630.8,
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
                  "x": 630.8,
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
                "x": 630.8,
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
            "numericId": "7710586",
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
          "height": 206.2,
          "measured": {
            "width": 0,
            "height": 206.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_6075d186-d27b-480f-bac3-44ecdb73968f",
          "type": "variable",
          "position": {
            "x": 131.6,
            "y": 61.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 230.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 230.2,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 230.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "5472662",
            "variable": {
              "id": "1c617023-eea0-4872-ab10-334963cfd5dc",
              "name": "S0_Stopp",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.2",
              "documentation": "Öffner",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "VARIABLE_c4cf5834-9747-4a8b-ba0a-027ea0dbe840",
          "type": "variable",
          "position": {
            "x": 131.6,
            "y": 92.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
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
                  "x": 230.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 230.2,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 230.2,
                "y": 101.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "9811091",
            "variable": {
              "name": "TRUE"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "VARIABLE_72ff93ae-09b4-4de1-88d0-7cc7f4b54593",
          "type": "variable",
          "position": {
            "x": 131.6,
            "y": 110.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 230.2,
                  "y": 119.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 230.2,
                  "y": 119.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 230.2,
                "y": 119.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "9555225",
            "variable": {
              "id": "1bb6f97d-9d55-4d11-8f9d-71c31c0c5bda",
              "name": "K1_RM",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.4",
              "documentation": "Rückmeldung Schütz Band",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "VARIABLE_722a76c3-d9f6-43ff-9f80-dc68f5f73129",
          "type": "variable",
          "position": {
            "x": 131.6,
            "y": 141.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 230.2,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 230.2,
                  "y": 150.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 230.2,
                "y": 150.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "3088957",
            "variable": {
              "id": "20d7f143-ce66-47f6-a011-a0d62f48fb34",
              "name": "S3_Quittieren",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.3",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "VARIABLE_d5b17471-1767-46c4-a3d9-99c3910c5f37",
          "type": "variable",
          "position": {
            "x": 131.6,
            "y": 172.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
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
                  "x": 230.2,
                  "y": 181.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 230.2,
                  "y": 181.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 230.2,
                "y": 181.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "6025798",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "VARIABLE_2cb0e7dc-e7ed-445e-9897-0ba3fcec4295",
          "type": "variable",
          "position": {
            "x": 422.2,
            "y": 61.2
          },
          "width": 120.19999999999999,
          "height": 31,
          "measured": {
            "width": 120.19999999999999,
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
                  "x": 422.2,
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
                  "x": 422.2,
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
                "x": 422.2,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "3231199",
            "variable": {
              "id": "44374722-b8c5-4ea0-97d5-0f74022a14a4",
              "name": "H1_Stoerung_Band",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%QX0.2",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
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
          "id": "e_left-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d_CONTACT_5b732b61-91c7-424d-9cf2-ff1b197e1595__left-rail_input",
          "source": "left-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d",
          "target": "CONTACT_5b732b61-91c7-424d-9cf2-ff1b197e1595",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_5b732b61-91c7-424d-9cf2-ff1b197e1595_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Ein",
          "source": "CONTACT_5b732b61-91c7-424d-9cf2-ff1b197e1595",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Ein"
        },
        {
          "id": "e_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4_COIL_88260740-e817-443d-ad7b-28be77811ffc__Befehl_input",
          "source": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "target": "COIL_88260740-e817-443d-ad7b-28be77811ffc",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_88260740-e817-443d-ad7b-28be77811ffc_right-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d__output_right-rail",
          "source": "COIL_88260740-e817-443d-ad7b-28be77811ffc",
          "target": "right-rail-rung_main_2f779e8b-6fa4-4416-ad3c-283de89abc7d",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_6075d186-d27b-480f-bac3-44ecdb73968f_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Aus_ok",
          "source": "VARIABLE_6075d186-d27b-480f-bac3-44ecdb73968f",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Aus_ok"
        },
        {
          "id": "e_VARIABLE_c4cf5834-9747-4a8b-ba0a-027ea0dbe840_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Freigabe",
          "source": "VARIABLE_c4cf5834-9747-4a8b-ba0a-027ea0dbe840",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_72ff93ae-09b4-4de1-88d0-7cc7f4b54593_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Rueckmeldung",
          "source": "VARIABLE_72ff93ae-09b4-4de1-88d0-7cc7f4b54593",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Rueckmeldung"
        },
        {
          "id": "e_VARIABLE_722a76c3-d9f6-43ff-9f80-dc68f5f73129_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Quittieren",
          "source": "VARIABLE_722a76c3-d9f6-43ff-9f80-dc68f5f73129",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Quittieren"
        },
        {
          "id": "e_VARIABLE_d5b17471-1767-46c4-a3d9-99c3910c5f37_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4__output_Ueberwachung",
          "source": "VARIABLE_d5b17471-1767-46c4-a3d9-99c3910c5f37",
          "target": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "sourceHandle": "output",
          "targetHandle": "Ueberwachung"
        },
        {
          "id": "e_BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4_VARIABLE_2cb0e7dc-e7ed-445e-9897-0ba3fcec4295__Stoerung_input",
          "source": "BLOCK_26cdaf32-25f3-45cf-8bbd-9757ec126db4",
          "target": "VARIABLE_2cb0e7dc-e7ed-445e-9897-0ba3fcec4295",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_45f41f91-3382-4fa7-944b-71037905c331",
      "comment": "Rührwerk, längere Anlaufzeit",
      "defaultBounds": [
        695.6,
        219.2
      ],
      "reactFlowViewport": [
        695.6,
        219.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331",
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
            "numericId": "3187428",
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
          "height": 219.2,
          "measured": {
            "width": 0,
            "height": 219.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_b8c37b10-73e8-4d73-a6cb-d694fc3e7a92",
          "type": "contact",
          "position": {
            "x": 58.599999999999994,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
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
                  "x": 80.6,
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
                  "x": 58.599999999999994,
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
                  "x": 80.6,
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
                "x": 58.599999999999994,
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
                "x": 80.6,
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
            "numericId": "4595972",
            "variable": {
              "id": "a8a99672-6734-45de-9d42-08ce0fef6baf",
              "name": "S2_Start_Ruehrer",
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
          "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "type": "block",
          "position": {
            "x": 263.79999999999995,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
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
                  "x": 263.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 139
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
                  "x": 263.79999999999995,
                  "y": 194.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 170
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
                  "x": 431.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 431.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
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
                  "x": 263.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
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
                  "x": 263.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 139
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
                  "x": 263.79999999999995,
                  "y": 194.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 170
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
                  "x": 431.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 168,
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
                  "x": 431.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 168,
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
                "x": 263.79999999999995,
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
                "x": 431.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 168,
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
            "numericId": "7960230",
            "variant": {
              "name": "Motor",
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
                }
              ],
              "documentation": "Motor mit Selbsthaltung und Rückmeldeüberwachung",
              "extensible": false
            },
            "variable": {
              "id": "03a2f997-1a65-4334-bb94-393e983c0198",
              "name": "M2",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Motor"
              },
              "location": "",
              "documentation": "Instanz Rührer",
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
                  "id": "1c617023-eea0-4872-ab10-334963cfd5dc",
                  "name": "S0_Stopp",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.2",
                  "documentation": "Öffner",
                  "debug": false
                }
              },
              {
                "handleId": "Freigabe",
                "type": "input",
                "variable": {
                  "id": "e14e842f-4286-4729-a060-b3983b09dd44",
                  "name": "K1_Band",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Rueckmeldung",
                "type": "input",
                "variable": {
                  "id": "1e5607ae-f8a3-464b-848b-4822b0aa90a8",
                  "name": "K2_RM",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.5",
                  "documentation": "Rückmeldung Schütz Rührer",
                  "debug": false
                }
              },
              {
                "handleId": "Quittieren",
                "type": "input",
                "variable": {
                  "id": "20d7f143-ce66-47f6-a011-a0d62f48fb34",
                  "name": "S3_Quittieren",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.3",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Ueberwachung",
                "type": "input",
                "variable": {
                  "name": "T#3s"
                }
              },
              {
                "handleId": "Stoerung",
                "type": "output",
                "variable": {
                  "id": "cf13ce6f-b1ad-48f5-9c4f-bebf181ada2d",
                  "name": "H2_Stoerung_Ruehrer",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.3",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 168,
          "height": 183,
          "measured": {
            "width": 168,
            "height": 183
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_92daefc8-ee53-43f0-9b72-e5ead7cdbacb",
          "type": "coil",
          "position": {
            "x": 636.6,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 636.6,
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
                  "x": 658.6,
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
                  "x": 636.6,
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
                  "x": 658.6,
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
                "x": 636.6,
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
                "x": 658.6,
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
            "numericId": "8930247",
            "variable": {
              "id": "459daeb7-a49a-4879-8a15-92f44c746d74",
              "name": "K2_Ruehrer",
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
          "id": "right-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331",
          "type": "powerRail",
          "position": {
            "x": 695.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 695.6,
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
                  "x": 695.6,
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
                "x": 695.6,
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
            "numericId": "1918940",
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
          "height": 219.2,
          "measured": {
            "width": 0,
            "height": 219.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_09d3a559-6527-44b8-a3a4-b85ae78d0252",
          "type": "variable",
          "position": {
            "x": 153.19999999999996,
            "y": 61.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 251.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "4210599",
            "variable": {
              "id": "1c617023-eea0-4872-ab10-334963cfd5dc",
              "name": "S0_Stopp",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.2",
              "documentation": "Öffner",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "VARIABLE_054a6404-8e02-4ae7-b26f-269c2ac0b200",
          "type": "variable",
          "position": {
            "x": 153.19999999999996,
            "y": 92.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 251.79999999999995,
                "y": 101.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "2174106",
            "variable": {
              "id": "e14e842f-4286-4729-a060-b3983b09dd44",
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
            "variant": "input",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "VARIABLE_2335986e-0320-45ca-9a59-536e17b1b715",
          "type": "variable",
          "position": {
            "x": 153.19999999999996,
            "y": 123.19999999999999
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 251.79999999999995,
                "y": 132.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "7369263",
            "variable": {
              "id": "1e5607ae-f8a3-464b-848b-4822b0aa90a8",
              "name": "K2_RM",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.5",
              "documentation": "Rückmeldung Schütz Rührer",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "VARIABLE_1f97c3e4-9d7a-4fdf-b1ef-95fcb4d48aab",
          "type": "variable",
          "position": {
            "x": 153.19999999999996,
            "y": 154.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 251.79999999999995,
                "y": 163.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "1480586",
            "variable": {
              "id": "20d7f143-ce66-47f6-a011-a0d62f48fb34",
              "name": "S3_Quittieren",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.3",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "VARIABLE_3d700817-6ec7-4810-a500-02ba67002def",
          "type": "variable",
          "position": {
            "x": 153.19999999999996,
            "y": 185.2
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 194.2
                },
                "relPosition": {
                  "x": 98.6,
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
                  "x": 251.79999999999995,
                  "y": 194.2
                },
                "relPosition": {
                  "x": 98.6,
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
                "x": 251.79999999999995,
                "y": 194.2
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "6623582",
            "variable": {
              "name": "T#3s"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "VARIABLE_7e792634-b4f9-4574-a494-b815a0e4e3da",
          "type": "variable",
          "position": {
            "x": 443.79999999999995,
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 443.79999999999995,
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
                  "x": 443.79999999999995,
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
                "x": 443.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "3639262",
            "variable": {
              "id": "cf13ce6f-b1ad-48f5-9c4f-bebf181ada2d",
              "name": "H2_Stoerung_Ruehrer",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%QX0.3",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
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
          "id": "e_left-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331_CONTACT_b8c37b10-73e8-4d73-a6cb-d694fc3e7a92__left-rail_input",
          "source": "left-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331",
          "target": "CONTACT_b8c37b10-73e8-4d73-a6cb-d694fc3e7a92",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_b8c37b10-73e8-4d73-a6cb-d694fc3e7a92_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Ein",
          "source": "CONTACT_b8c37b10-73e8-4d73-a6cb-d694fc3e7a92",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Ein"
        },
        {
          "id": "e_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050_COIL_92daefc8-ee53-43f0-9b72-e5ead7cdbacb__Befehl_input",
          "source": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "target": "COIL_92daefc8-ee53-43f0-9b72-e5ead7cdbacb",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_92daefc8-ee53-43f0-9b72-e5ead7cdbacb_right-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331__output_right-rail",
          "source": "COIL_92daefc8-ee53-43f0-9b72-e5ead7cdbacb",
          "target": "right-rail-rung_main_45f41f91-3382-4fa7-944b-71037905c331",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_09d3a559-6527-44b8-a3a4-b85ae78d0252_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Aus_ok",
          "source": "VARIABLE_09d3a559-6527-44b8-a3a4-b85ae78d0252",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Aus_ok"
        },
        {
          "id": "e_VARIABLE_054a6404-8e02-4ae7-b26f-269c2ac0b200_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Freigabe",
          "source": "VARIABLE_054a6404-8e02-4ae7-b26f-269c2ac0b200",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_2335986e-0320-45ca-9a59-536e17b1b715_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Rueckmeldung",
          "source": "VARIABLE_2335986e-0320-45ca-9a59-536e17b1b715",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Rueckmeldung"
        },
        {
          "id": "e_VARIABLE_1f97c3e4-9d7a-4fdf-b1ef-95fcb4d48aab_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Quittieren",
          "source": "VARIABLE_1f97c3e4-9d7a-4fdf-b1ef-95fcb4d48aab",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Quittieren"
        },
        {
          "id": "e_VARIABLE_3d700817-6ec7-4810-a500-02ba67002def_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050__output_Ueberwachung",
          "source": "VARIABLE_3d700817-6ec7-4810-a500-02ba67002def",
          "target": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "sourceHandle": "output",
          "targetHandle": "Ueberwachung"
        },
        {
          "id": "e_BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050_VARIABLE_7e792634-b4f9-4574-a494-b815a0e4e3da__Stoerung_input",
          "source": "BLOCK_115c814a-dbcc-41e4-b247-7fbfabd3b050",
          "target": "VARIABLE_7e792634-b4f9-4574-a494-b815a0e4e3da",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3",
      "comment": "Gewicht skalieren",
      "defaultBounds": [
        285.8,
        164
      ],
      "reactFlowViewport": [
        285.8,
        164
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3",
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
            "numericId": "10390281",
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
          "height": 164,
          "measured": {
            "width": 0,
            "height": 164
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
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
                "id": "Roh",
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
                  "x": 81.4,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "Roh_min",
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
                  "x": 81.4,
                  "y": 103
                },
                "relPosition": {
                  "x": 0,
                  "y": 95
                },
                "id": "Roh_max",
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
                  "x": 81.4,
                  "y": 121
                },
                "relPosition": {
                  "x": 0,
                  "y": 113
                },
                "id": "Wert_min",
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
                  "x": 81.4,
                  "y": 139
                },
                "relPosition": {
                  "x": 0,
                  "y": 131
                },
                "id": "Wert_max",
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
                  "x": 190,
                  "y": 36
                },
                "relPosition": {
                  "x": 108.6,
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
                  "x": 190,
                  "y": 54
                },
                "relPosition": {
                  "x": 108.6,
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
                "id": "Roh",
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
                  "x": 81.4,
                  "y": 85
                },
                "relPosition": {
                  "x": 0,
                  "y": 77
                },
                "id": "Roh_min",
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
                  "x": 81.4,
                  "y": 103
                },
                "relPosition": {
                  "x": 0,
                  "y": 95
                },
                "id": "Roh_max",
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
                  "x": 81.4,
                  "y": 121
                },
                "relPosition": {
                  "x": 0,
                  "y": 113
                },
                "id": "Wert_min",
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
                  "x": 81.4,
                  "y": 139
                },
                "relPosition": {
                  "x": 0,
                  "y": 131
                },
                "id": "Wert_max",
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
                  "x": 190,
                  "y": 36
                },
                "relPosition": {
                  "x": 108.6,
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
                  "x": 190,
                  "y": 54
                },
                "relPosition": {
                  "x": 108.6,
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
                "x": 190,
                "y": 36
              },
              "relPosition": {
                "x": 108.6,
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
            "numericId": "9137173",
            "variant": {
              "name": "Skalieren",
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
                  "name": "Roh",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "UINT"
                  }
                },
                {
                  "name": "Roh_min",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Roh_max",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Wert_min",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                },
                {
                  "name": "Wert_max",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  }
                }
              ],
              "documentation": "Lineare Skalierung eines Rohwerts",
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
                "handleId": "Roh",
                "type": "input",
                "variable": {
                  "id": "330c9d79-f253-4879-bdb0-2b637e057d7c",
                  "name": "LT1_Roh",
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
                "handleId": "Roh_min",
                "type": "input",
                "variable": {
                  "name": "13107.0"
                }
              },
              {
                "handleId": "Roh_max",
                "type": "input",
                "variable": {
                  "name": "65535.0"
                }
              },
              {
                "handleId": "Wert_min",
                "type": "input",
                "variable": {
                  "name": "0.0"
                }
              },
              {
                "handleId": "Wert_max",
                "type": "input",
                "variable": {
                  "name": "1000.0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "0dd2268c-1cfe-46a4-993c-2ef3aa085848",
                  "name": "Gewicht_g",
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
          "width": 108.6,
          "height": 144,
          "measured": {
            "width": 108.6,
            "height": 144
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "right-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3",
          "type": "powerRail",
          "position": {
            "x": 285.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 285.8,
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
                  "x": 285.8,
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
                "x": 285.8,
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
            "numericId": "6481464",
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
          "height": 164,
          "measured": {
            "width": 0,
            "height": 164
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_d8338b32-458e-4b11-a5ba-59d7dea0275b",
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
            "numericId": "4694855",
            "variable": {
              "id": "330c9d79-f253-4879-bdb0-2b637e057d7c",
              "name": "LT1_Roh",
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
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
              "handleId": "Roh",
              "variableType": {
                "name": "Roh",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "UINT"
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
          "id": "VARIABLE_ba58950f-5d73-4211-9e5a-20385f36c618",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 76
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
                  "x": 69.4,
                  "y": 85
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
                  "y": 85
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
                "y": 85
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "3842722",
            "variable": {
              "name": "13107.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
              "handleId": "Roh_min",
              "variableType": {
                "name": "Roh_min",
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
          "id": "VARIABLE_ca075682-20ef-4993-9136-d9b77e3b49e9",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 94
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
                  "x": 69.4,
                  "y": 103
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
                  "y": 103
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
                "y": 103
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "2795836",
            "variable": {
              "name": "65535.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
              "handleId": "Roh_max",
              "variableType": {
                "name": "Roh_max",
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
          "id": "VARIABLE_326f8c1e-c30a-4bbb-be2c-df44211b515b",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 112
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
                  "x": 69.4,
                  "y": 121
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
                  "y": 121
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
                "y": 121
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "6046963",
            "variable": {
              "name": "0.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
              "handleId": "Wert_min",
              "variableType": {
                "name": "Wert_min",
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
          "id": "VARIABLE_37930841-d4b4-46e4-8300-07c1613bf15c",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 130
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
                  "x": 69.4,
                  "y": 139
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
                  "y": 139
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
                "y": 139
              },
              "relPosition": {
                "x": 55.400000000000006,
                "y": 9
              }
            },
            "numericId": "10601900",
            "variable": {
              "name": "1000.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
              "handleId": "Wert_max",
              "variableType": {
                "name": "Wert_max",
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
          "id": "VARIABLE_da57fc7c-f02a-4ed9-b0a1-5a294448bd2d",
          "type": "variable",
          "position": {
            "x": 202,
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
                  "x": 202,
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
                  "x": 202,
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
                "x": 202,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8948778",
            "variable": {
              "id": "0dd2268c-1cfe-46a4-993c-2ef3aa085848",
              "name": "Gewicht_g",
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
              "id": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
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
          "id": "e_left-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__left-rail_EN",
          "source": "left-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8_right-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3__ENO_right-rail",
          "source": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "target": "right-rail-rung_main_d736fb69-1182-4a35-befa-a16e1b2fb1d3",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_d8338b32-458e-4b11-a5ba-59d7dea0275b_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__output_Roh",
          "source": "VARIABLE_d8338b32-458e-4b11-a5ba-59d7dea0275b",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "output",
          "targetHandle": "Roh"
        },
        {
          "id": "e_VARIABLE_ba58950f-5d73-4211-9e5a-20385f36c618_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__output_Roh_min",
          "source": "VARIABLE_ba58950f-5d73-4211-9e5a-20385f36c618",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "output",
          "targetHandle": "Roh_min"
        },
        {
          "id": "e_VARIABLE_ca075682-20ef-4993-9136-d9b77e3b49e9_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__output_Roh_max",
          "source": "VARIABLE_ca075682-20ef-4993-9136-d9b77e3b49e9",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "output",
          "targetHandle": "Roh_max"
        },
        {
          "id": "e_VARIABLE_326f8c1e-c30a-4bbb-be2c-df44211b515b_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__output_Wert_min",
          "source": "VARIABLE_326f8c1e-c30a-4bbb-be2c-df44211b515b",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "output",
          "targetHandle": "Wert_min"
        },
        {
          "id": "e_VARIABLE_37930841-d4b4-46e4-8300-07c1613bf15c_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8__output_Wert_max",
          "source": "VARIABLE_37930841-d4b4-46e4-8300-07c1613bf15c",
          "target": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "sourceHandle": "output",
          "targetHandle": "Wert_max"
        },
        {
          "id": "e_BLOCK_6cc07505-878f-4576-998f-482d4f16afe8_VARIABLE_da57fc7c-f02a-4ed9-b0a1-5a294448bd2d__OUT_input",
          "source": "BLOCK_6cc07505-878f-4576-998f-482d4f16afe8",
          "target": "VARIABLE_da57fc7c-f02a-4ed9-b0a1-5a294448bd2d",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
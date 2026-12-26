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
      "id": "rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f",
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
          "id": "left-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f",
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
            "numericId": "10608892",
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
          "id": "CONTACT_1c912c3b-e53d-40f1-9117-ea13cbb51e40",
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
            "numericId": "1647212",
            "variable": {
              "id": "e387272d-80b0-45b0-bcdf-d1d511d8b105",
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
          "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
            "numericId": "2603172",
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
              "id": "2ddfb94c-6be2-4303-a731-7432cc9420bd",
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
                  "id": "8e44a87f-bde9-426b-b4c1-2bf008fe5201",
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
                  "id": "7532854c-c8d7-4934-9cec-c1d8bc9eebbe",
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
                  "id": "6ae89cdb-a5c3-411c-a7ac-f110695569c0",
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
                  "id": "5c75e67f-93b6-41ad-88f2-457828669f23",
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
          "id": "COIL_4152e1bd-344e-465b-bb10-bd83a7cd71da",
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
            "numericId": "10960684",
            "variable": {
              "id": "1af3d83f-bee3-461f-8dfd-20c2bb52f4d6",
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
          "id": "right-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f",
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
            "numericId": "2339231",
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
          "id": "VARIABLE_0efd4c59-00e7-4de7-95e5-c58746128b11",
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
            "numericId": "9231410",
            "variable": {
              "id": "8e44a87f-bde9-426b-b4c1-2bf008fe5201",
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
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "VARIABLE_6df94f78-70ef-4eb6-8aa7-56e352a92a9f",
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
            "numericId": "3270827",
            "variable": {
              "name": "TRUE"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "VARIABLE_dee182af-7d5b-47a2-9c65-d478a8ff3be7",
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
            "numericId": "9438281",
            "variable": {
              "id": "7532854c-c8d7-4934-9cec-c1d8bc9eebbe",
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
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "VARIABLE_21483685-bbb2-4fbf-b9dd-4b802c3ea91b",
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
            "numericId": "8004734",
            "variable": {
              "id": "6ae89cdb-a5c3-411c-a7ac-f110695569c0",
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
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "VARIABLE_4060471b-29c2-4724-8bae-e88715f33a29",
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
            "numericId": "2738530",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "VARIABLE_95ea997d-2c02-4668-aa1b-0c87af8f4eb6",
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
            "numericId": "8571679",
            "variable": {
              "id": "5c75e67f-93b6-41ad-88f2-457828669f23",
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
              "id": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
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
          "id": "e_left-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f_CONTACT_1c912c3b-e53d-40f1-9117-ea13cbb51e40__left-rail_input",
          "source": "left-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f",
          "target": "CONTACT_1c912c3b-e53d-40f1-9117-ea13cbb51e40",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_1c912c3b-e53d-40f1-9117-ea13cbb51e40_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Ein",
          "source": "CONTACT_1c912c3b-e53d-40f1-9117-ea13cbb51e40",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Ein"
        },
        {
          "id": "e_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb_COIL_4152e1bd-344e-465b-bb10-bd83a7cd71da__Befehl_input",
          "source": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "target": "COIL_4152e1bd-344e-465b-bb10-bd83a7cd71da",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_4152e1bd-344e-465b-bb10-bd83a7cd71da_right-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f__output_right-rail",
          "source": "COIL_4152e1bd-344e-465b-bb10-bd83a7cd71da",
          "target": "right-rail-rung_main_d6985aa7-1c85-4e28-a8d4-db34c43eb44f",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_0efd4c59-00e7-4de7-95e5-c58746128b11_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Aus_ok",
          "source": "VARIABLE_0efd4c59-00e7-4de7-95e5-c58746128b11",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Aus_ok"
        },
        {
          "id": "e_VARIABLE_6df94f78-70ef-4eb6-8aa7-56e352a92a9f_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Freigabe",
          "source": "VARIABLE_6df94f78-70ef-4eb6-8aa7-56e352a92a9f",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_dee182af-7d5b-47a2-9c65-d478a8ff3be7_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Rueckmeldung",
          "source": "VARIABLE_dee182af-7d5b-47a2-9c65-d478a8ff3be7",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Rueckmeldung"
        },
        {
          "id": "e_VARIABLE_21483685-bbb2-4fbf-b9dd-4b802c3ea91b_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Quittieren",
          "source": "VARIABLE_21483685-bbb2-4fbf-b9dd-4b802c3ea91b",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Quittieren"
        },
        {
          "id": "e_VARIABLE_4060471b-29c2-4724-8bae-e88715f33a29_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb__output_Ueberwachung",
          "source": "VARIABLE_4060471b-29c2-4724-8bae-e88715f33a29",
          "target": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "sourceHandle": "output",
          "targetHandle": "Ueberwachung"
        },
        {
          "id": "e_BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb_VARIABLE_95ea997d-2c02-4668-aa1b-0c87af8f4eb6__Stoerung_input",
          "source": "BLOCK_754c2032-38ca-4694-8b98-7b82a8db6deb",
          "target": "VARIABLE_95ea997d-2c02-4668-aa1b-0c87af8f4eb6",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_744749ad-16e6-4332-aa93-0ea348418d1f",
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
          "id": "left-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f",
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
            "numericId": "6633332",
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
          "id": "CONTACT_0764e6a2-c305-404c-836f-79ee97ab4304",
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
            "numericId": "10068815",
            "variable": {
              "id": "c5ed3c96-b624-462d-ada4-231d9d24cbad",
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
          "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
            "numericId": "7608623",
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
              "id": "fe5b79c9-cdcc-4de0-b3c7-acc2591f73f0",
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
                  "id": "8e44a87f-bde9-426b-b4c1-2bf008fe5201",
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
                  "id": "1af3d83f-bee3-461f-8dfd-20c2bb52f4d6",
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
                  "id": "ba0d7eec-9511-431e-a443-199580fd11ae",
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
                  "id": "6ae89cdb-a5c3-411c-a7ac-f110695569c0",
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
                  "id": "1d450045-5802-40b0-aab5-881be763867d",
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
          "id": "COIL_294a0cba-e3af-41f0-b9b1-a5165c4b30f5",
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
            "numericId": "5360000",
            "variable": {
              "id": "bf3a4772-ced2-4a28-b3c0-72f51b5f76ca",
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
          "id": "right-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f",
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
            "numericId": "10434596",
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
          "id": "VARIABLE_033a5924-c63a-46e5-85a9-c2bb17b54800",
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
            "numericId": "8407177",
            "variable": {
              "id": "8e44a87f-bde9-426b-b4c1-2bf008fe5201",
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
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "VARIABLE_7569a88d-5212-402c-bc7c-14c7f252593a",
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
            "numericId": "4869511",
            "variable": {
              "id": "1af3d83f-bee3-461f-8dfd-20c2bb52f4d6",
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
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "VARIABLE_6883a199-338a-4624-ac97-3b4d10689846",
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
            "numericId": "5265390",
            "variable": {
              "id": "ba0d7eec-9511-431e-a443-199580fd11ae",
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
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "VARIABLE_083f8387-4274-474c-9f9e-24d02b7e3c0a",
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
            "numericId": "5163097",
            "variable": {
              "id": "6ae89cdb-a5c3-411c-a7ac-f110695569c0",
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
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "VARIABLE_bcfcb9bd-130b-4076-8059-7e1174841644",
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
            "numericId": "3662784",
            "variable": {
              "name": "T#3s"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "VARIABLE_716d6f5f-afda-4c8b-b562-9311b378366f",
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
            "numericId": "2914923",
            "variable": {
              "id": "1d450045-5802-40b0-aab5-881be763867d",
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
              "id": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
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
          "id": "e_left-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f_CONTACT_0764e6a2-c305-404c-836f-79ee97ab4304__left-rail_input",
          "source": "left-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f",
          "target": "CONTACT_0764e6a2-c305-404c-836f-79ee97ab4304",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_0764e6a2-c305-404c-836f-79ee97ab4304_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Ein",
          "source": "CONTACT_0764e6a2-c305-404c-836f-79ee97ab4304",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Ein"
        },
        {
          "id": "e_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60_COIL_294a0cba-e3af-41f0-b9b1-a5165c4b30f5__Befehl_input",
          "source": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "target": "COIL_294a0cba-e3af-41f0-b9b1-a5165c4b30f5",
          "sourceHandle": "Befehl",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_294a0cba-e3af-41f0-b9b1-a5165c4b30f5_right-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f__output_right-rail",
          "source": "COIL_294a0cba-e3af-41f0-b9b1-a5165c4b30f5",
          "target": "right-rail-rung_main_744749ad-16e6-4332-aa93-0ea348418d1f",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_033a5924-c63a-46e5-85a9-c2bb17b54800_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Aus_ok",
          "source": "VARIABLE_033a5924-c63a-46e5-85a9-c2bb17b54800",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Aus_ok"
        },
        {
          "id": "e_VARIABLE_7569a88d-5212-402c-bc7c-14c7f252593a_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Freigabe",
          "source": "VARIABLE_7569a88d-5212-402c-bc7c-14c7f252593a",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Freigabe"
        },
        {
          "id": "e_VARIABLE_6883a199-338a-4624-ac97-3b4d10689846_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Rueckmeldung",
          "source": "VARIABLE_6883a199-338a-4624-ac97-3b4d10689846",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Rueckmeldung"
        },
        {
          "id": "e_VARIABLE_083f8387-4274-474c-9f9e-24d02b7e3c0a_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Quittieren",
          "source": "VARIABLE_083f8387-4274-474c-9f9e-24d02b7e3c0a",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Quittieren"
        },
        {
          "id": "e_VARIABLE_bcfcb9bd-130b-4076-8059-7e1174841644_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60__output_Ueberwachung",
          "source": "VARIABLE_bcfcb9bd-130b-4076-8059-7e1174841644",
          "target": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "sourceHandle": "output",
          "targetHandle": "Ueberwachung"
        },
        {
          "id": "e_BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60_VARIABLE_716d6f5f-afda-4c8b-b562-9311b378366f__Stoerung_input",
          "source": "BLOCK_a3df1dc7-00e8-403a-8dd6-548b9f010a60",
          "target": "VARIABLE_716d6f5f-afda-4c8b-b562-9311b378366f",
          "sourceHandle": "Stoerung",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_d9308869-63de-4510-9e99-8f4056f3451a",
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
          "id": "left-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a",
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
            "numericId": "1382843",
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
          "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
            "numericId": "10572559",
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
                  "id": "eabfbee9-5a03-4759-901a-faae13fad9e3",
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
                  "id": "84c263fd-d2d7-4aba-865d-67ea0ff9b272",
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
          "id": "right-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a",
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
            "numericId": "1014422",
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
          "id": "VARIABLE_f0b09e2f-c87a-4f4c-a4b9-e450e4a77e9a",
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
            "numericId": "5208595",
            "variable": {
              "id": "eabfbee9-5a03-4759-901a-faae13fad9e3",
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
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "VARIABLE_94c57fee-56ca-461f-ab3b-e53ab3fefd57",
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
            "numericId": "10021698",
            "variable": {
              "name": "13107.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "VARIABLE_0dcd8592-653f-4fbf-a3a4-85cce76381a2",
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
            "numericId": "3309238",
            "variable": {
              "name": "65535.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "VARIABLE_24b3cbbc-0fa0-4761-813d-af6403db38c9",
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
            "numericId": "10147301",
            "variable": {
              "name": "0.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "VARIABLE_b6f29c5b-b7f7-4f2e-af59-dc72957666e9",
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
            "numericId": "2317094",
            "variable": {
              "name": "1000.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "VARIABLE_a78febf5-0ded-475c-a563-c8944f3c41b5",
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
            "numericId": "9338806",
            "variable": {
              "id": "84c263fd-d2d7-4aba-865d-67ea0ff9b272",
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
              "id": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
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
          "id": "e_left-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__left-rail_EN",
          "source": "left-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb_right-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a__ENO_right-rail",
          "source": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "target": "right-rail-rung_main_d9308869-63de-4510-9e99-8f4056f3451a",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_f0b09e2f-c87a-4f4c-a4b9-e450e4a77e9a_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__output_Roh",
          "source": "VARIABLE_f0b09e2f-c87a-4f4c-a4b9-e450e4a77e9a",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "output",
          "targetHandle": "Roh"
        },
        {
          "id": "e_VARIABLE_94c57fee-56ca-461f-ab3b-e53ab3fefd57_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__output_Roh_min",
          "source": "VARIABLE_94c57fee-56ca-461f-ab3b-e53ab3fefd57",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "output",
          "targetHandle": "Roh_min"
        },
        {
          "id": "e_VARIABLE_0dcd8592-653f-4fbf-a3a4-85cce76381a2_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__output_Roh_max",
          "source": "VARIABLE_0dcd8592-653f-4fbf-a3a4-85cce76381a2",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "output",
          "targetHandle": "Roh_max"
        },
        {
          "id": "e_VARIABLE_24b3cbbc-0fa0-4761-813d-af6403db38c9_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__output_Wert_min",
          "source": "VARIABLE_24b3cbbc-0fa0-4761-813d-af6403db38c9",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "output",
          "targetHandle": "Wert_min"
        },
        {
          "id": "e_VARIABLE_b6f29c5b-b7f7-4f2e-af59-dc72957666e9_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb__output_Wert_max",
          "source": "VARIABLE_b6f29c5b-b7f7-4f2e-af59-dc72957666e9",
          "target": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "sourceHandle": "output",
          "targetHandle": "Wert_max"
        },
        {
          "id": "e_BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb_VARIABLE_a78febf5-0ded-475c-a563-c8944f3c41b5__OUT_input",
          "source": "BLOCK_dd70e869-a77f-43f0-a653-9a4490e957bb",
          "target": "VARIABLE_a78febf5-0ded-475c-a563-c8944f3c41b5",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
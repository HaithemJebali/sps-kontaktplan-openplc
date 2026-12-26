PROGRAM main
  VAR
    S1_Start : BOOL AT %IX0.0;
    S0_Stopp : BOOL AT %IX0.1; (* Öffner *)
    B1_Leer : BOOL AT %IX0.5;
    B2_Mitte : BOOL AT %IX0.6;
    B3_Voll : BOOL AT %IX0.7;
    Y1_Ventil_A : BOOL AT %QX0.0;
    Y2_Ventil_B : BOOL AT %QX0.1;
    M1_Ruehrer : BOOL AT %QX0.2;
    Y3_Ablass : BOOL AT %QX0.3;
    Kette : Mischer;
    Schritt : INT;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_456259a6-e540-4e22-997f-31607a82c84f",
      "comment": "Schrittkette als Baustein in ST",
      "defaultBounds": [
        525.2,
        201.2
      ],
      "reactFlowViewport": [
        525.2,
        201.2
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f",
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
            "numericId": "9160218",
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
          "height": 201.2,
          "measured": {
            "width": 0,
            "height": 201.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "CONTACT_92969ea4-90ff-4ee9-93b4-84b371e1951e",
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
            "numericId": "5343879",
            "variable": {
              "id": "6fe17d42-4426-497c-a82d-d84be4467977",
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
          "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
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
                "id": "Start",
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
                "id": "Stopp_ok",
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
                "id": "Leer",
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
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "Mitte",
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
                  "y": 163.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 139
                },
                "id": "Voll",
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
                  "x": 311.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "Ventil_A",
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
                  "x": 311.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Ventil_B",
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
                  "x": 311.79999999999995,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 77
                },
                "id": "Ruehrer",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 311.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 108
                },
                "id": "Ablass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 311.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 139
                },
                "id": "Schritt",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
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
                "id": "Start",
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
                "id": "Stopp_ok",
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
                "id": "Leer",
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
                  "y": 132.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 108
                },
                "id": "Mitte",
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
                  "y": 163.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 139
                },
                "id": "Voll",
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
                  "x": 311.79999999999995,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 28
                },
                "id": "Ventil_A",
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
                  "x": 311.79999999999995,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 46
                },
                "id": "Ventil_B",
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
                  "x": 311.79999999999995,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 77
                },
                "id": "Ruehrer",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 311.79999999999995,
                  "y": 132.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 108
                },
                "id": "Ablass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 311.79999999999995,
                  "y": 163.2
                },
                "relPosition": {
                  "x": 141.6,
                  "y": 139
                },
                "id": "Schritt",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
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
              "id": "Start",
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
                "x": 311.79999999999995,
                "y": 52.2
              },
              "relPosition": {
                "x": 141.6,
                "y": 28
              },
              "id": "Ventil_A",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9800817",
            "variant": {
              "name": "Mischer",
              "type": "function-block",
              "variables": [
                {
                  "name": "Start",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Stopp_ok",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Leer",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Mitte",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Voll",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ventil_A",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ventil_B",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ruehrer",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Ablass",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "Schritt",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  }
                }
              ],
              "documentation": "Schrittkette in ST mit CASE",
              "extensible": false
            },
            "variable": {
              "id": "d65de9c6-c157-4255-8481-5d55d34425fa",
              "name": "Kette",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "Mischer"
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
                "handleId": "Stopp_ok",
                "type": "input",
                "variable": {
                  "id": "18ee70d7-5c50-432d-b58d-3197b2b1de51",
                  "name": "S0_Stopp",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.1",
                  "documentation": "Öffner",
                  "debug": false
                }
              },
              {
                "handleId": "Leer",
                "type": "input",
                "variable": {
                  "id": "b0bb2309-d845-46e3-bf9f-1c59621e635c",
                  "name": "B1_Leer",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.5",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Mitte",
                "type": "input",
                "variable": {
                  "id": "82bb53a9-4d6f-4d34-9890-279bc104f848",
                  "name": "B2_Mitte",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.6",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Voll",
                "type": "input",
                "variable": {
                  "id": "18eb9e64-f38a-4e09-acff-2792189b6b69",
                  "name": "B3_Voll",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%IX0.7",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Ventil_B",
                "type": "output",
                "variable": {
                  "id": "6025181b-d780-4465-aa8b-830d351f25e4",
                  "name": "Y2_Ventil_B",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.1",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Ruehrer",
                "type": "output",
                "variable": {
                  "id": "2d18b889-e8a6-45a0-9b47-997f0884b9bd",
                  "name": "M1_Ruehrer",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.2",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Ablass",
                "type": "output",
                "variable": {
                  "id": "2cd46c77-4ba0-4275-a94d-6a6dd173acdf",
                  "name": "Y3_Ablass",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "%QX0.3",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "Schritt",
                "type": "output",
                "variable": {
                  "id": "c9cf4cda-1888-4c25-b93c-7e2f73e51414",
                  "name": "Schritt",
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
          "width": 141.6,
          "height": 165,
          "measured": {
            "width": 141.6,
            "height": 165
          },
          "draggable": true,
          "selectable": true,
          "selected": false
        },
        {
          "id": "COIL_59ffc77f-d08d-44f8-9554-0d0b8cdf918c",
          "type": "coil",
          "position": {
            "x": 462.6,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 462.6,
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
                  "x": 484.6,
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
                  "x": 462.6,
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
                  "x": 484.6,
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
                "x": 462.6,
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
                "x": 484.6,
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
            "numericId": "9987333",
            "variable": {
              "id": "0540a4fb-7e8e-444a-9923-48773c4181f2",
              "name": "Y1_Ventil_A",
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
          "id": "right-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f",
          "type": "powerRail",
          "position": {
            "x": 525.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 525.2,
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
                  "x": 525.2,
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
                "x": 525.2,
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
            "numericId": "1550542",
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
          "height": 201.2,
          "measured": {
            "width": 0,
            "height": 201.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false
        },
        {
          "id": "VARIABLE_5a68a196-c9fc-4858-8a71-ec0349b12bbe",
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
            "numericId": "6592979",
            "variable": {
              "id": "18ee70d7-5c50-432d-b58d-3197b2b1de51",
              "name": "S0_Stopp",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.1",
              "documentation": "Öffner",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Stopp_ok",
              "variableType": {
                "name": "Stopp_ok",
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
          "id": "VARIABLE_da4a7837-aab4-4f20-ba97-4d4a8546f0ab",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 92.2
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
            "numericId": "8070272",
            "variable": {
              "id": "b0bb2309-d845-46e3-bf9f-1c59621e635c",
              "name": "B1_Leer",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.5",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Leer",
              "variableType": {
                "name": "Leer",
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
          "id": "VARIABLE_b1cf71a4-78c1-4c14-b3db-1697def11317",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 123.19999999999999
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
                  "y": 132.2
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
                  "y": 132.2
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
                "y": 132.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "3914311",
            "variable": {
              "id": "82bb53a9-4d6f-4d34-9890-279bc104f848",
              "name": "B2_Mitte",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.6",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Mitte",
              "variableType": {
                "name": "Mitte",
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
          "id": "VARIABLE_920bfce6-792a-4900-a451-9b8c04cdb2df",
          "type": "variable",
          "position": {
            "x": 95.6,
            "y": 154.2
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
                  "y": 163.2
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
                  "y": 163.2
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
                "y": 163.2
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "4479500",
            "variable": {
              "id": "18eb9e64-f38a-4e09-acff-2792189b6b69",
              "name": "B3_Voll",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "%IX0.7",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Voll",
              "variableType": {
                "name": "Voll",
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
          "id": "VARIABLE_62ec13d7-3ccc-4dfa-844d-a52e80d781e3",
          "type": "variable",
          "position": {
            "x": 323.79999999999995,
            "y": 61.2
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 323.79999999999995,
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
                  "x": 323.79999999999995,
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
                "x": 323.79999999999995,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5433457",
            "variable": {
              "id": "6025181b-d780-4465-aa8b-830d351f25e4",
              "name": "Y2_Ventil_B",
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
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Ventil_B",
              "variableType": {
                "name": "Ventil_B",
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
          "id": "VARIABLE_32b24e44-a9c0-4cdc-9f66-c40d165713dc",
          "type": "variable",
          "position": {
            "x": 323.79999999999995,
            "y": 92.2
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 323.79999999999995,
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
                  "x": 323.79999999999995,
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
                "x": 323.79999999999995,
                "y": 101.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4441080",
            "variable": {
              "id": "2d18b889-e8a6-45a0-9b47-997f0884b9bd",
              "name": "M1_Ruehrer",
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
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Ruehrer",
              "variableType": {
                "name": "Ruehrer",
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
          "id": "VARIABLE_87a349ea-a944-4489-8aba-e2407874c4c3",
          "type": "variable",
          "position": {
            "x": 323.79999999999995,
            "y": 123.19999999999999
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
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 323.79999999999995,
                  "y": 132.2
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
                  "x": 323.79999999999995,
                  "y": 132.2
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
                "x": 323.79999999999995,
                "y": 132.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6778984",
            "variable": {
              "id": "2cd46c77-4ba0-4275-a94d-6a6dd173acdf",
              "name": "Y3_Ablass",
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
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Ablass",
              "variableType": {
                "name": "Ablass",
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
          "id": "VARIABLE_12506e7d-3b42-4c1c-8b2e-1fcd620d1f7b",
          "type": "variable",
          "position": {
            "x": 323.79999999999995,
            "y": 154.2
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
                  "x": 323.79999999999995,
                  "y": 163.2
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
                  "x": 323.79999999999995,
                  "y": 163.2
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
                "x": 323.79999999999995,
                "y": 163.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1738002",
            "variable": {
              "id": "c9cf4cda-1888-4c25-b93c-7e2f73e51414",
              "name": "Schritt",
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
              "id": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
              "handleId": "Schritt",
              "variableType": {
                "name": "Schritt",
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
          "id": "e_left-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f_CONTACT_92969ea4-90ff-4ee9-93b4-84b371e1951e__left-rail_input",
          "source": "left-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f",
          "target": "CONTACT_92969ea4-90ff-4ee9-93b4-84b371e1951e",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_92969ea4-90ff-4ee9-93b4-84b371e1951e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f__output_Start",
          "source": "CONTACT_92969ea4-90ff-4ee9-93b4-84b371e1951e",
          "target": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "sourceHandle": "output",
          "targetHandle": "Start"
        },
        {
          "id": "e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f_COIL_59ffc77f-d08d-44f8-9554-0d0b8cdf918c__Ventil_A_input",
          "source": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "target": "COIL_59ffc77f-d08d-44f8-9554-0d0b8cdf918c",
          "sourceHandle": "Ventil_A",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_59ffc77f-d08d-44f8-9554-0d0b8cdf918c_right-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f__output_right-rail",
          "source": "COIL_59ffc77f-d08d-44f8-9554-0d0b8cdf918c",
          "target": "right-rail-rung_main_456259a6-e540-4e22-997f-31607a82c84f",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_5a68a196-c9fc-4858-8a71-ec0349b12bbe_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f__output_Stopp_ok",
          "source": "VARIABLE_5a68a196-c9fc-4858-8a71-ec0349b12bbe",
          "target": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "sourceHandle": "output",
          "targetHandle": "Stopp_ok"
        },
        {
          "id": "e_VARIABLE_da4a7837-aab4-4f20-ba97-4d4a8546f0ab_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f__output_Leer",
          "source": "VARIABLE_da4a7837-aab4-4f20-ba97-4d4a8546f0ab",
          "target": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "sourceHandle": "output",
          "targetHandle": "Leer"
        },
        {
          "id": "e_VARIABLE_b1cf71a4-78c1-4c14-b3db-1697def11317_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f__output_Mitte",
          "source": "VARIABLE_b1cf71a4-78c1-4c14-b3db-1697def11317",
          "target": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "sourceHandle": "output",
          "targetHandle": "Mitte"
        },
        {
          "id": "e_VARIABLE_920bfce6-792a-4900-a451-9b8c04cdb2df_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f__output_Voll",
          "source": "VARIABLE_920bfce6-792a-4900-a451-9b8c04cdb2df",
          "target": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "sourceHandle": "output",
          "targetHandle": "Voll"
        },
        {
          "id": "e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f_VARIABLE_62ec13d7-3ccc-4dfa-844d-a52e80d781e3__Ventil_B_input",
          "source": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "target": "VARIABLE_62ec13d7-3ccc-4dfa-844d-a52e80d781e3",
          "sourceHandle": "Ventil_B",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f_VARIABLE_32b24e44-a9c0-4cdc-9f66-c40d165713dc__Ruehrer_input",
          "source": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "target": "VARIABLE_32b24e44-a9c0-4cdc-9f66-c40d165713dc",
          "sourceHandle": "Ruehrer",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f_VARIABLE_87a349ea-a944-4489-8aba-e2407874c4c3__Ablass_input",
          "source": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "target": "VARIABLE_87a349ea-a944-4489-8aba-e2407874c4c3",
          "sourceHandle": "Ablass",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f_VARIABLE_12506e7d-3b42-4c1c-8b2e-1fcd620d1f7b__Schritt_input",
          "source": "BLOCK_a837d750-bd64-43e4-a926-e5261484cd2f",
          "target": "VARIABLE_12506e7d-3b42-4c1c-8b2e-1fcd620d1f7b",
          "sourceHandle": "Schritt",
          "targetHandle": "input"
        }
      ]
    }
  ]
}
END_PROGRAM
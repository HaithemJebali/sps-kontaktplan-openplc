(* Störmeldung mit Neuwert-Blinken und Quittierung *)

FUNCTION_BLOCK Meldung_Q
  VAR_INPUT
    Ursache : BOOL; (* TRUE = Störursache steht an *)
    Quittieren : BOOL;
    Takt : BOOL; (* Blinktakt *)
  END_VAR
  VAR_OUTPUT
    Anzeige : BOOL; (* Leuchte: blinkt neu, leuchtet quittiert *)
    Aktiv : BOOL; (* Meldung steht an oder ist unquittiert *)
    Neu : BOOL; (* noch nicht quittiert *)
  END_VAR

{
  "name": "Meldung_Q",
  "rungs": [
    {
      "id": "rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1",
      "comment": "Neue Meldung bei steigender Flanke der Ursache",
      "defaultBounds": [
        120.4,
        69
      ],
      "reactFlowViewport": [
        120.4,
        69
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1",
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
            "numericId": "7937527",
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
          "id": "CONTACT_ba7b25fd-afc3-4d8e-af1a-babbae108cc5",
          "type": "contact",
          "position": {
            "x": 26.200000000000003,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 26.200000000000003,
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
                  "x": 48.2,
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
            "variant": "risingEdge",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 26.200000000000003,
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
                  "x": 48.2,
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
                "x": 26.200000000000003,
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
                "x": 48.2,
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
            "numericId": "1564663",
            "variable": {
              "id": "ea4b71b9-4b84-4f45-870c-5ebcb2b3f9cf",
              "name": "Ursache",
              "class": "input",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "TRUE = Störursache steht an",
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
          "id": "COIL_b21b685c-5922-40e7-b223-ef455996fdc3",
          "type": "coil",
          "position": {
            "x": 86.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 86.4,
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
                  "x": 108.4,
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
            "variant": "set",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 86.4,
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
                  "x": 108.4,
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
                "x": 86.4,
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
                "x": 108.4,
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
            "numericId": "6163095",
            "variable": {
              "id": "4f0aadc3-0a8d-494e-82ee-df35a4b0b2c4",
              "name": "Neu",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "noch nicht quittiert",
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
          "id": "right-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1",
          "type": "powerRail",
          "position": {
            "x": 120.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 120.4,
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
                  "x": 120.4,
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
                "x": 120.4,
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
            "numericId": "2102632",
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
          "id": "e_left-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1_CONTACT_ba7b25fd-afc3-4d8e-af1a-babbae108cc5__left-rail_input",
          "source": "left-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1",
          "target": "CONTACT_ba7b25fd-afc3-4d8e-af1a-babbae108cc5",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_ba7b25fd-afc3-4d8e-af1a-babbae108cc5_COIL_b21b685c-5922-40e7-b223-ef455996fdc3__output_input",
          "source": "CONTACT_ba7b25fd-afc3-4d8e-af1a-babbae108cc5",
          "target": "COIL_b21b685c-5922-40e7-b223-ef455996fdc3",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_b21b685c-5922-40e7-b223-ef455996fdc3_right-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1__output_right-rail",
          "source": "COIL_b21b685c-5922-40e7-b223-ef455996fdc3",
          "target": "right-rail-rung_Meldung_Q_8c2e8749-555c-4b57-a15b-298a256a7bf1",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    },
    {
      "id": "rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b",
      "comment": "Quittieren nur ohne Ursache",
      "defaultBounds": [
        216.4,
        69
      ],
      "reactFlowViewport": [
        216.4,
        69
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b",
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
            "numericId": "2388239",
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
          "id": "CONTACT_391d7b96-5674-408e-9860-05a804d7ae1d",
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
            "variant": "risingEdge",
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
            "numericId": "2569713",
            "variable": {
              "id": "2ab02d7d-fc7c-4a36-9fce-4d44fa603aa4",
              "name": "Quittieren",
              "class": "input",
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
          "id": "CONTACT_e61f7966-412e-45cf-b827-086e215742f6",
          "type": "contact",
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
            "variant": "negated",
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
            "numericId": "1515894",
            "variable": {
              "id": "ea4b71b9-4b84-4f45-870c-5ebcb2b3f9cf",
              "name": "Ursache",
              "class": "input",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "TRUE = Störursache steht an",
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
          "id": "COIL_25814d11-3774-49a7-8cb7-9cd5ccdca7b9",
          "type": "coil",
          "position": {
            "x": 182.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 182.4,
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
                  "x": 204.4,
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
            "variant": "reset",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 182.4,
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
                  "x": 204.4,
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
                "x": 182.4,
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
                "x": 204.4,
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
            "numericId": "4628378",
            "variable": {
              "id": "4f0aadc3-0a8d-494e-82ee-df35a4b0b2c4",
              "name": "Neu",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "noch nicht quittiert",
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
          "id": "right-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b",
          "type": "powerRail",
          "position": {
            "x": 216.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 216.4,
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
                  "x": 216.4,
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
                "x": 216.4,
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
            "numericId": "7996679",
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
          "id": "e_left-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b_CONTACT_391d7b96-5674-408e-9860-05a804d7ae1d__left-rail_input",
          "source": "left-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b",
          "target": "CONTACT_391d7b96-5674-408e-9860-05a804d7ae1d",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_391d7b96-5674-408e-9860-05a804d7ae1d_CONTACT_e61f7966-412e-45cf-b827-086e215742f6__output_input",
          "source": "CONTACT_391d7b96-5674-408e-9860-05a804d7ae1d",
          "target": "CONTACT_e61f7966-412e-45cf-b827-086e215742f6",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_e61f7966-412e-45cf-b827-086e215742f6_COIL_25814d11-3774-49a7-8cb7-9cd5ccdca7b9__output_input",
          "source": "CONTACT_e61f7966-412e-45cf-b827-086e215742f6",
          "target": "COIL_25814d11-3774-49a7-8cb7-9cd5ccdca7b9",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_25814d11-3774-49a7-8cb7-9cd5ccdca7b9_right-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b__output_right-rail",
          "source": "COIL_25814d11-3774-49a7-8cb7-9cd5ccdca7b9",
          "target": "right-rail-rung_Meldung_Q_63edfcdb-9ead-4e59-a71e-f1c94f1f9a8b",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    },
    {
      "id": "rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606",
      "comment": "Meldung aktiv",
      "defaultBounds": [
        142.4,
        130
      ],
      "reactFlowViewport": [
        142.4,
        130
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606",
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
            "numericId": "5422862",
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
          "id": "PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe",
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
            "numericId": "5341579",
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
            "parallelCloseReference": "PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552",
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
          "id": "CONTACT_fc1e250d-33b6-4b5f-b59f-1202565eb5fa",
          "type": "contact",
          "position": {
            "x": 34.2,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 34.2,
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
                  "x": 56.2,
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
                  "x": 34.2,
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
                  "x": 56.2,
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
                "x": 34.2,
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
                "x": 56.2,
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
            "numericId": "2683107",
            "variable": {
              "id": "ea4b71b9-4b84-4f45-870c-5ebcb2b3f9cf",
              "name": "Ursache",
              "class": "input",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "TRUE = Störursache steht an",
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
          "id": "CONTACT_a6c8f9a7-5572-44d8-a775-ca29f6c548a1",
          "type": "contact",
          "position": {
            "x": 20,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 20,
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
                  "x": 42,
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
                  "x": 20,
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
                  "x": 42,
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
                "x": 20,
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
                "x": 42,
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
            "numericId": "9338180",
            "variable": {
              "id": "4f0aadc3-0a8d-494e-82ee-df35a4b0b2c4",
              "name": "Neu",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "noch nicht quittiert",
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
          "id": "PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552",
          "type": "parallel",
          "position": {
            "x": 82.4,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                  "x": 82.4,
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
                "x": 82.4,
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
                "x": 82.4,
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
            "numericId": "5042608",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 82.4,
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
                "x": 82.4,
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
            "parallelOpenReference": "PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe",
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
          "id": "COIL_10cca29b-5d26-4ab8-97f5-70fdba15b147",
          "type": "coil",
          "position": {
            "x": 101.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 101.4,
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
                  "x": 123.4,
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
                  "x": 101.4,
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
                  "x": 123.4,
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
                "x": 101.4,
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
                "x": 123.4,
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
            "numericId": "5448427",
            "variable": {
              "id": "7fb18f38-8129-4ce7-946b-85de6e277918",
              "name": "Aktiv",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Meldung steht an oder ist unquittiert",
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
          "id": "right-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606",
          "type": "powerRail",
          "position": {
            "x": 142.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 142.4,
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
                  "x": 142.4,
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
                "x": 142.4,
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
            "numericId": "3817605",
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
          "id": "e_left-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606_PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe__left-rail_input",
          "source": "left-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606",
          "target": "PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe_CONTACT_fc1e250d-33b6-4b5f-b59f-1202565eb5fa__output-right_input",
          "source": "PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe",
          "target": "CONTACT_fc1e250d-33b6-4b5f-b59f-1202565eb5fa",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_fc1e250d-33b6-4b5f-b59f-1202565eb5fa_PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552__output_input",
          "source": "CONTACT_fc1e250d-33b6-4b5f-b59f-1202565eb5fa",
          "target": "PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe_CONTACT_a6c8f9a7-5572-44d8-a775-ca29f6c548a1__output-down_input",
          "source": "PARALLEL_OPEN_2e8a59e3-63c5-4b72-8a4c-cec2b8d532fe",
          "target": "CONTACT_a6c8f9a7-5572-44d8-a775-ca29f6c548a1",
          "sourceHandle": "output-down",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_a6c8f9a7-5572-44d8-a775-ca29f6c548a1_PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552__output_input-down",
          "source": "CONTACT_a6c8f9a7-5572-44d8-a775-ca29f6c548a1",
          "target": "PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552",
          "sourceHandle": "output",
          "targetHandle": "input-down"
        },
        {
          "id": "e_PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552_COIL_10cca29b-5d26-4ab8-97f5-70fdba15b147__output-right_input",
          "source": "PARALLEL_CLOSE_2acfc897-dd63-466b-b9c2-f1ae52d41552",
          "target": "COIL_10cca29b-5d26-4ab8-97f5-70fdba15b147",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_10cca29b-5d26-4ab8-97f5-70fdba15b147_right-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606__output_right-rail",
          "source": "COIL_10cca29b-5d26-4ab8-97f5-70fdba15b147",
          "target": "right-rail-rung_Meldung_Q_40104dc7-e517-43a0-a7f4-54e842700606",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    },
    {
      "id": "rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4",
      "comment": "Anzeige: neu blinkt, quittiert leuchtet",
      "defaultBounds": [
        202.8,
        130
      ],
      "reactFlowViewport": [
        202.8,
        130
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4",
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
            "numericId": "8405783",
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
          "id": "PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451",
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
            "numericId": "2723906",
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
            "parallelCloseReference": "PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af",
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
          "id": "CONTACT_cac8cc42-40ac-4a8a-910c-253729c919ea",
          "type": "contact",
          "position": {
            "x": 20,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 20,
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
                  "x": 42,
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
                  "x": 20,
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
                  "x": 42,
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
                "x": 20,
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
                "x": 42,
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
            "numericId": "10009020",
            "variable": {
              "id": "4f0aadc3-0a8d-494e-82ee-df35a4b0b2c4",
              "name": "Neu",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "noch nicht quittiert",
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
          "id": "CONTACT_f82f9fad-7418-4816-937c-384a5017042c",
          "type": "contact",
          "position": {
            "x": 69.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 69.4,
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
                  "x": 91.4,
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
                  "x": 69.4,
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
                  "x": 91.4,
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
                "x": 69.4,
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
                "x": 91.4,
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
            "numericId": "5685230",
            "variable": {
              "id": "171676cf-3799-4b14-8761-3839c32b862a",
              "name": "Takt",
              "class": "input",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Blinktakt",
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
          "id": "CONTACT_e5ea2c6a-d9b7-4d85-b60d-f6e72c5bd53e",
          "type": "contact",
          "position": {
            "x": 20,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 20,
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
                  "x": 42,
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
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 20,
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
                  "x": 42,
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
                "x": 20,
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
                "x": 42,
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
            "numericId": "1686499",
            "variable": {
              "id": "4f0aadc3-0a8d-494e-82ee-df35a4b0b2c4",
              "name": "Neu",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "noch nicht quittiert",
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
          "id": "CONTACT_698287ae-015e-4c12-8f6e-6bf5808b18bf",
          "type": "contact",
          "position": {
            "x": 80.2,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 80.2,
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
                  "x": 102.2,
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
                  "x": 80.2,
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
                  "x": 102.2,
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
                "x": 80.2,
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
                "x": 102.2,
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
            "numericId": "3815440",
            "variable": {
              "id": "ea4b71b9-4b84-4f45-870c-5ebcb2b3f9cf",
              "name": "Ursache",
              "class": "input",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "TRUE = Störursache steht an",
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
          "id": "PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af",
          "type": "parallel",
          "position": {
            "x": 128.4,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                  "x": 128.4,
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
                "x": 128.4,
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
                "x": 128.4,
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
            "numericId": "10202214",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 128.4,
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
                "x": 128.4,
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
            "parallelOpenReference": "PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451",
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
          "id": "COIL_cff87edb-0dd8-41aa-895a-93477eaaccf4",
          "type": "coil",
          "position": {
            "x": 154.60000000000002,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 154.60000000000002,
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
                  "x": 176.60000000000002,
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
                  "x": 154.60000000000002,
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
                  "x": 176.60000000000002,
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
                "x": 154.60000000000002,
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
                "x": 176.60000000000002,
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
            "numericId": "8198792",
            "variable": {
              "id": "1f12810a-8b9a-4236-8528-ff70f7f1b400",
              "name": "Anzeige",
              "class": "output",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "documentation": "Leuchte: blinkt neu, leuchtet quittiert",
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
          "id": "right-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4",
          "type": "powerRail",
          "position": {
            "x": 202.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 202.8,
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
                  "x": 202.8,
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
                "x": 202.8,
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
            "numericId": "4408410",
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
          "id": "e_left-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4_PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451__left-rail_input",
          "source": "left-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4",
          "target": "PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451_CONTACT_cac8cc42-40ac-4a8a-910c-253729c919ea__output-right_input",
          "source": "PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451",
          "target": "CONTACT_cac8cc42-40ac-4a8a-910c-253729c919ea",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451_CONTACT_e5ea2c6a-d9b7-4d85-b60d-f6e72c5bd53e__output-down_input",
          "source": "PARALLEL_OPEN_eb24223c-588e-47b2-9c63-e3e488da3451",
          "target": "CONTACT_e5ea2c6a-d9b7-4d85-b60d-f6e72c5bd53e",
          "sourceHandle": "output-down",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_cac8cc42-40ac-4a8a-910c-253729c919ea_CONTACT_f82f9fad-7418-4816-937c-384a5017042c__output_input",
          "source": "CONTACT_cac8cc42-40ac-4a8a-910c-253729c919ea",
          "target": "CONTACT_f82f9fad-7418-4816-937c-384a5017042c",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f82f9fad-7418-4816-937c-384a5017042c_PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af__output_input",
          "source": "CONTACT_f82f9fad-7418-4816-937c-384a5017042c",
          "target": "PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_e5ea2c6a-d9b7-4d85-b60d-f6e72c5bd53e_CONTACT_698287ae-015e-4c12-8f6e-6bf5808b18bf__output_input",
          "source": "CONTACT_e5ea2c6a-d9b7-4d85-b60d-f6e72c5bd53e",
          "target": "CONTACT_698287ae-015e-4c12-8f6e-6bf5808b18bf",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_698287ae-015e-4c12-8f6e-6bf5808b18bf_PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af__output_input-down",
          "source": "CONTACT_698287ae-015e-4c12-8f6e-6bf5808b18bf",
          "target": "PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af",
          "sourceHandle": "output",
          "targetHandle": "input-down"
        },
        {
          "id": "e_PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af_COIL_cff87edb-0dd8-41aa-895a-93477eaaccf4__output-right_input",
          "source": "PARALLEL_CLOSE_ab5cb63f-58e9-4201-ab9b-cb7bc6f764af",
          "target": "COIL_cff87edb-0dd8-41aa-895a-93477eaaccf4",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_cff87edb-0dd8-41aa-895a-93477eaaccf4_right-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4__output_right-rail",
          "source": "COIL_cff87edb-0dd8-41aa-895a-93477eaaccf4",
          "target": "right-rail-rung_Meldung_Q_29580578-2909-4c47-b111-3b045d78ccd4",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        }
      ]
    }
  ]
}
END_FUNCTION_BLOCK
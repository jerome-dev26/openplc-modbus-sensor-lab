PROGRAM alarm_check
  VAR
  END_VAR
  VAR_EXTERNAL
    temp : INT;
    high_alarm : BOOL;
  END_VAR


{
  "name": "alarm_check",
  "rungs": [
    {
      "id": "rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
      "comment": "",
      "defaultBounds": [
        257.4,
        143
      ],
      "reactFlowViewport": [
        257.4,
        163
      ],
      "nodes": [
        {
          "id": "left-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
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
            "numericId": "9787063",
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
          "height": 143,
          "measured": {
            "width": 0,
            "height": 143
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "type": "block",
          "position": {
            "x": 59.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 59.8,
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
                  "x": 59.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 59.8,
                  "y": 118
                },
                "relPosition": {
                  "x": 0,
                  "y": 110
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
                  "x": 135.39999999999998,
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
                  "x": 135.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "x": 59.8,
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
                  "x": 59.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 59.8,
                  "y": 118
                },
                "relPosition": {
                  "x": 0,
                  "y": 110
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
                  "x": 135.39999999999998,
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
                  "x": 135.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                "x": 59.8,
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
                "x": 135.39999999999998,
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
            "numericId": "6941855",
            "variant": {
              "name": "GT",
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
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "70"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": ""
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "temp",
                  "class": "external",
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
          "width": 75.6,
          "height": 123,
          "measured": {
            "width": 75.6,
            "height": 123
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
          "type": "powerRail",
          "position": {
            "x": 257.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 257.4,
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
              {
                "glbPosition": {
                  "x": 257.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 257.4,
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
              {
                "glbPosition": {
                  "x": 257.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 257.4,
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
            "numericId": "5058418",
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
          "height": 143,
          "measured": {
            "width": 0,
            "height": 143
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_ad1146fd-c945-4166-a72f-9ad895997e8b",
          "type": "coil",
          "position": {
            "x": 198.39999999999998,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 198.39999999999998,
                  "y": 87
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
                  "x": 220.39999999999998,
                  "y": 87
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
                  "x": 198.39999999999998,
                  "y": 87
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
                  "x": 220.39999999999998,
                  "y": 87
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
                "x": 198.39999999999998,
                "y": 87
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
                "x": 220.39999999999998,
                "y": 87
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
            "numericId": "1050025",
            "variable": {
              "id": "",
              "name": "high_alarm",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_5e93a693-73b8-43a4-815e-16b8ac1bba33",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
          },
          "width": 33.8,
          "height": 31,
          "measured": {
            "width": 33.8,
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
                  "x": 47.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 33.8,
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
                  "x": 47.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 33.8,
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
                "x": 47.8,
                "y": 87
              },
              "relPosition": {
                "x": 33.8,
                "y": 9
              }
            },
            "numericId": "4092047",
            "variable": {
              "name": "temp",
              "class": "external",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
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
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_66c16d0b-83b6-4a85-870e-0fdfa8b97280",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 109
          },
          "width": 33.8,
          "height": 18,
          "measured": {
            "width": 33.8,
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
                  "x": 47.8,
                  "y": 118
                },
                "relPosition": {
                  "x": 33.8,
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
                  "x": 47.8,
                  "y": 118
                },
                "relPosition": {
                  "x": 33.8,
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
                "x": 47.8,
                "y": 118
              },
              "relPosition": {
                "x": 33.8,
                "y": 9
              }
            },
            "numericId": "1485642",
            "variable": {
              "name": "70"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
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
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61__left-rail_EN",
          "source": "left-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
          "target": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_right-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a__ENO_right-rail",
          "source": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "target": "right-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_COIL_ad1146fd-c945-4166-a72f-9ad895997e8b__OUT_input",
          "source": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "target": "COIL_ad1146fd-c945-4166-a72f-9ad895997e8b",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_ad1146fd-c945-4166-a72f-9ad895997e8b_right-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a__output_branch_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_OUT",
          "source": "COIL_ad1146fd-c945-4166-a72f-9ad895997e8b",
          "target": "right-rail-rung_alarm_check_856511cb-b95b-49ab-b4c3-8cd01fba0e7a",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61_OUT"
        },
        {
          "id": "e_VARIABLE_5e93a693-73b8-43a4-815e-16b8ac1bba33_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61__output_IN1",
          "source": "VARIABLE_5e93a693-73b8-43a4-815e-16b8ac1bba33",
          "target": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_66c16d0b-83b6-4a85-870e-0fdfa8b97280_BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61__output_IN2",
          "source": "VARIABLE_66c16d0b-83b6-4a85-870e-0fdfa8b97280",
          "target": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_094ae45d-0657-4732-afc5-d8e76de0ef61",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_ad1146fd-c945-4166-a72f-9ad895997e8b"
          ]
        }
      ]
    }
  ]
}
END_PROGRAM
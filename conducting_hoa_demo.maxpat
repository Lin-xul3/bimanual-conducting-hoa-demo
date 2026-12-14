{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 5,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 134.0, 167.0, 1010.0, 600.0 ],
        "openinpresentation": 1,
        "description": "Bimanual conducting interface -> 3rd-order Ambisonics -> binaural (demo)",
        "boxes": [
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.16, 0.18, 0.22, 1.0 ],
                    "border": 1,
                    "bordercolor": [ 0.3, 0.34, 0.42, 1.0 ],
                    "id": "obj-1",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 20.0, 20.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 672.0, 64.0, 322.0, 112.0 ]
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.16, 0.18, 0.22, 1.0 ],
                    "border": 1,
                    "bordercolor": [ 0.3, 0.34, 0.42, 1.0 ],
                    "id": "obj-2",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1930.0, 20.0, 20.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 672.0, 184.0, 322.0, 152.0 ]
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.16, 0.18, 0.22, 1.0 ],
                    "border": 1,
                    "bordercolor": [ 0.3, 0.34, 0.42, 1.0 ],
                    "id": "obj-3",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1960.0, 20.0, 20.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 672.0, 344.0, 322.0, 124.0 ]
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.16, 0.18, 0.22, 1.0 ],
                    "border": 1,
                    "bordercolor": [ 0.3, 0.34, 0.42, 1.0 ],
                    "id": "obj-4",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1990.0, 20.0, 20.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 672.0, 476.0, 322.0, 58.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 19.0,
                    "id": "obj-5",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 10.0, 980.0, 28.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 16.0, 10.0, 980.0, 28.0 ],
                    "text": "Bimanual Conducting Interface  →  3rd-order Ambisonics  →  Binaural",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.5,
                    "id": "obj-6",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 38.0, 980.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 16.0, 38.0, 980.0, 19.0 ],
                    "text": "Right hand (baton) = beat & energy   ·   left hand + torso = direction, width, reverberance   ·   Max 9, no external packages   ·   Linsen Xu",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-7",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 72.0, 680.0, 20.0 ],
                    "text": "1 · INPUT  (simulated IMUs via Node, real ESP32 IMUs via OSC/UDP :8000, or mouse + space bar)",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 100.0, 120.0, 22.0 ],
                    "text": "udpreceive 8000"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 6,
                    "outlettype": [ "", "", "", "", "", "" ],
                    "patching_rect": [ 20.0, 135.0, 480.0, 22.0 ],
                    "text": "route /demo/dsp /demo/record /demo/play /demo/stop /demo/volume"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-10",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 515.0, 100.0, 250.0, 31.0 ],
                    "text": "remote control:  /demo/dsp 0|1   /demo/record 0|1\n/demo/play   /demo/stop   /demo/volume 0..1",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [ "bang", "bang", "" ],
                    "patching_rect": [ 20.0, 180.0, 60.0, 22.0 ],
                    "text": "sel 0 1"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 215.0, 54.0, 35.0 ],
                    "text": ";\rdsp stop"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 112.0, 215.0, 55.0, 35.0 ],
                    "text": ";\rdsp start"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 112.2, 180.0, 79.0, 22.0 ],
                    "text": "s hoa.rec"
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 204.4, 180.0, 86.0, 22.0 ],
                    "text": "s hoa.play"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 296.6, 180.0, 86.0, 22.0 ],
                    "text": "s hoa.stop"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 388.8, 180.0, 79.0, 22.0 ],
                    "text": "s hoa.vol"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 481.0, 180.0, 107.0, 22.0 ],
                    "text": "s hoa.gesture"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.22, 0.25, 0.31, 1.0 ],
                    "fontface": 1,
                    "fontsize": 13.0,
                    "id": "obj-19",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 20.0, 260.0, 190.0, 30.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 210.0, 196.0, 30.0 ],
                    "rounded": 6.0,
                    "text": "▶  Play the 60-second demo",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 220.0, 272.0, 86.0, 22.0 ],
                    "text": "r hoa.play"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.22, 0.25, 0.31, 1.0 ],
                    "fontface": 1,
                    "fontsize": 13.0,
                    "id": "obj-21",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 330.0, 260.0, 80.0, 30.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 888.0, 210.0, 94.0, 30.0 ],
                    "rounded": 6.0,
                    "text": "■  Stop",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 420.0, 272.0, 86.0, 22.0 ],
                    "text": "r hoa.stop"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 305.0, 44.0, 22.0 ],
                    "text": "play"
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 330.0, 305.0, 44.0, 22.0 ],
                    "text": "stop"
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 20.0, 345.0, 250.0, 22.0 ],
                    "saved_object_attributes": {
                        "autostart": 1,
                        "defer": 0,
                        "watch": 0
                    },
                    "text": "node.script simulator.js @autostart 1",
                    "textfile": {
                        "filename": "simulator.js",
                        "flags": 0,
                        "embed": 0,
                        "autowatch": 1
                    }
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 385.0, 79.0, 22.0 ],
                    "text": "s hoa.view"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 4,
                    "outlettype": [ "int", "int", "int", "int" ],
                    "patching_rect": [ 20.0, 430.0, 40.0, 22.0 ],
                    "text": "key"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "bang", "" ],
                    "patching_rect": [ 20.0, 465.0, 50.0, 22.0 ],
                    "text": "sel 32"
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 500.0, 37.0, 22.0 ],
                    "text": "tap"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.22, 0.25, 0.31, 1.0 ],
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-30",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 90.0, 430.0, 130.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 296.0, 132.0, 26.0 ],
                    "rounded": 6.0,
                    "text": "Calibrate front",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 90.0, 500.0, 79.0, 22.0 ],
                    "text": "calibrate"
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 240.0, 430.0, 110.0, 22.0 ],
                    "text": "loadmess set 30"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 430.0, 110.0, 22.0 ],
                    "text": "loadmess set 0.2"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 580.0, 430.0, 110.0, 22.0 ],
                    "text": "loadmess set 0.6"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.07, 0.08, 0.1, 1.0 ],
                    "elementcolor": [ 0.4, 0.45, 0.52, 1.0 ],
                    "floatoutput": 1,
                    "id": "obj-35",
                    "knobcolor": [ 0.33, 0.78, 0.72, 1.0 ],
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "orientation": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 240.0, 465.0, 150.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 770.0, 396.0, 212.0, 16.0 ],
                    "size": 360.0
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.07, 0.08, 0.1, 1.0 ],
                    "elementcolor": [ 0.4, 0.45, 0.52, 1.0 ],
                    "floatoutput": 1,
                    "id": "obj-36",
                    "knobcolor": [ 0.33, 0.78, 0.72, 1.0 ],
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "orientation": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 410.0, 465.0, 150.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 770.0, 418.0, 212.0, 16.0 ],
                    "size": 1.0
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.07, 0.08, 0.1, 1.0 ],
                    "elementcolor": [ 0.4, 0.45, 0.52, 1.0 ],
                    "floatoutput": 1,
                    "id": "obj-37",
                    "knobcolor": [ 0.33, 0.78, 0.72, 1.0 ],
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "orientation": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 580.0, 465.0, 150.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 770.0, 440.0, 212.0, 16.0 ],
                    "size": 1.0
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 240.0, 500.0, 150.0, 22.0 ],
                    "text": "prepend manual_spread"
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 500.0, 150.0, 22.0 ],
                    "text": "prepend manual_reverb"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 580.0, 500.0, 150.0, 22.0 ],
                    "text": "prepend manual_energy"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 545.0, 107.0, 22.0 ],
                    "text": "s hoa.gesture"
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 760.0, 72.0, 86.0, 22.0 ],
                    "text": "r hoa.view"
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "conductor_view.js",
                    "id": "obj-43",
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 760.0, 100.0, 640.0, 470.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 16.0, 64.0, 640.0, 470.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-44",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 760.0, 590.0, 107.0, 22.0 ],
                    "text": "s hoa.gesture"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-45",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 615.0, 900.0, 20.0 ],
                    "text": "2 · BIMANUAL MAPPING  right = ictus, energy, motion  ·  left = azimuth, elevation, spread  ·  torso = reverb",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 160.0, 645.0, 107.0, 22.0 ],
                    "text": "r hoa.gesture"
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 160.0, 680.0, 600.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "gesture_mapping.js",
                        "parameter_enable": 0
                    },
                    "text": "js gesture_mapping.js"
                }
            },
            {
                "box": {
                    "id": "obj-48",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 741.0, 725.0, 79.0, 22.0 ],
                    "text": "s hoa.view"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-49",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 600.0, 800.0, 420.0, 33.0 ],
                    "text": "3 · SCORE + ENSEMBLE  each ictus plays the next chord;\nenergy shapes the accent and brightness",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 200.0, 722.0, 70.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 200.0, 752.0, 51.0, 22.0 ],
                    "text": "reset"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 160.0, 800.0, 130.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "chorale_score.js",
                        "parameter_enable": 0
                    },
                    "text": "js chorale_score.js"
                }
            },
            {
                "box": {
                    "id": "obj-53",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 215.5, 840.0, 50.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "obj-54",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 271.0, 840.0, 79.0, 22.0 ],
                    "text": "s hoa.view"
                }
            },
            {
                "box": {
                    "id": "obj-55",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "signal", "signal", "signal", "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 80.0, 80.0, 980.0, 780.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "code": "// ENSEMBLE  four chorale voices (S A T B), one per output.\n// Each voice: two detuned band-limited saws (polyBLEP) -> 2-pole TPT state-variable low-pass.\n// in1 = articulation envelope from [line~] (beat-driven).\n// Params: n1..n4 = MIDI notes (set per beat by chorale_score.js); bright = 0..1 (right-hand energy).\n\nParam n1(69);\nParam n2(66);\nParam n3(62);\nParam n4(50);\nParam bright(0.3);\nHistory fq1(440.0);\nHistory pa1(0.11); History pb1(0.37); History lv1(0.23);\nHistory sa1(0); History sb1(0);\nHistory fq2(369.994422712);\nHistory pa2(0.22); History pb2(0.74); History lv2(0.46);\nHistory sa2(0); History sb2(0);\nHistory fq3(293.664767917);\nHistory pa3(0.33); History pb3(0.11); History lv3(0.69);\nHistory sa3(0); History sb3(0);\nHistory fq4(146.832383959);\nHistory pa4(0.44); History pb4(0.48); History lv4(0.92);\nHistory sa4(0); History sb4(0);\nHistory brs(0.3);\n\nglide = 1 - exp(-1/(0.025*samplerate));\nkb = 1 - exp(-1/(0.06*samplerate));\nbrn = brs + (clamp(bright, 0, 1) - brs)*kb;\nbrs = brn;\nfc = clamp(160 + 900*brn + 5600*brn*brn, 60, 0.42*samplerate);\ngg = tan(pi*fc/samplerate);\nca = 1/(1 + gg*(gg + 1.25));\ncb = gg*ca;\ncc = gg*cb;\nenvl = clamp(in1, 0, 1);\n\n// voice 1\nfn1 = fq1 + (mtof(n1) - fq1)*glide;\nfq1 = fn1;\nvq1 = fract(lv1 + 4.7/samplerate);\nlv1 = vq1;\nfv1 = fn1*(1 + 0.0022*sin(twopi*vq1));\nia1 = fv1*1.0031/samplerate;\nib1 = fv1*0.9969/samplerate;\nqa1 = fract(pa1 + ia1);\npa1 = qa1;\nqb1 = fract(pb1 + ib1);\npb1 = qb1;\nta1 = qa1/ia1;\nua1 = (qa1 - 1)/ia1;\nba1 = (qa1 < ia1) ? (ta1 + ta1 - ta1*ta1 - 1) : ((qa1 > 1 - ia1) ? (ua1*ua1 + ua1 + ua1 + 1) : 0);\ntb1 = qb1/ib1;\nub1 = (qb1 - 1)/ib1;\nbb1 = (qb1 < ib1) ? (tb1 + tb1 - tb1*tb1 - 1) : ((qb1 > 1 - ib1) ? (ub1*ub1 + ub1 + ub1 + 1) : 0);\nxs1 = 0.5*((2*qa1 - 1 - ba1) + (2*qb1 - 1 - bb1));\nw3v1 = xs1 - sb1;\nw1v1 = ca*sa1 + cb*w3v1;\nw2v1 = sb1 + cb*sa1 + cc*w3v1;\nsa1 = 2*w1v1 - sa1;\nsb1 = 2*w2v1 - sb1;\nout1 = w2v1*envl*0.155;\n\n// voice 2\nfn2 = fq2 + (mtof(n2) - fq2)*glide;\nfq2 = fn2;\nvq2 = fract(lv2 + 5.1/samplerate);\nlv2 = vq2;\nfv2 = fn2*(1 + 0.0022*sin(twopi*vq2));\nia2 = fv2*1.0027/samplerate;\nib2 = fv2*0.9973/samplerate;\nqa2 = fract(pa2 + ia2);\npa2 = qa2;\nqb2 = fract(pb2 + ib2);\npb2 = qb2;\nta2 = qa2/ia2;\nua2 = (qa2 - 1)/ia2;\nba2 = (qa2 < ia2) ? (ta2 + ta2 - ta2*ta2 - 1) : ((qa2 > 1 - ia2) ? (ua2*ua2 + ua2 + ua2 + 1) : 0);\ntb2 = qb2/ib2;\nub2 = (qb2 - 1)/ib2;\nbb2 = (qb2 < ib2) ? (tb2 + tb2 - tb2*tb2 - 1) : ((qb2 > 1 - ib2) ? (ub2*ub2 + ub2 + ub2 + 1) : 0);\nxs2 = 0.5*((2*qa2 - 1 - ba2) + (2*qb2 - 1 - bb2));\nw3v2 = xs2 - sb2;\nw1v2 = ca*sa2 + cb*w3v2;\nw2v2 = sb2 + cb*sa2 + cc*w3v2;\nsa2 = 2*w1v2 - sa2;\nsb2 = 2*w2v2 - sb2;\nout2 = w2v2*envl*0.135;\n\n// voice 3\nfn3 = fq3 + (mtof(n3) - fq3)*glide;\nfq3 = fn3;\nvq3 = fract(lv3 + 5.4/samplerate);\nlv3 = vq3;\nfv3 = fn3*(1 + 0.0022*sin(twopi*vq3));\nia3 = fv3*1.0034/samplerate;\nib3 = fv3*0.9966/samplerate;\nqa3 = fract(pa3 + ia3);\npa3 = qa3;\nqb3 = fract(pb3 + ib3);\npb3 = qb3;\nta3 = qa3/ia3;\nua3 = (qa3 - 1)/ia3;\nba3 = (qa3 < ia3) ? (ta3 + ta3 - ta3*ta3 - 1) : ((qa3 > 1 - ia3) ? (ua3*ua3 + ua3 + ua3 + 1) : 0);\ntb3 = qb3/ib3;\nub3 = (qb3 - 1)/ib3;\nbb3 = (qb3 < ib3) ? (tb3 + tb3 - tb3*tb3 - 1) : ((qb3 > 1 - ib3) ? (ub3*ub3 + ub3 + ub3 + 1) : 0);\nxs3 = 0.5*((2*qa3 - 1 - ba3) + (2*qb3 - 1 - bb3));\nw3v3 = xs3 - sb3;\nw1v3 = ca*sa3 + cb*w3v3;\nw2v3 = sb3 + cb*sa3 + cc*w3v3;\nsa3 = 2*w1v3 - sa3;\nsb3 = 2*w2v3 - sb3;\nout3 = w2v3*envl*0.135;\n\n// voice 4\nfn4 = fq4 + (mtof(n4) - fq4)*glide;\nfq4 = fn4;\nvq4 = fract(lv4 + 4.9/samplerate);\nlv4 = vq4;\nfv4 = fn4*(1 + 0.0022*sin(twopi*vq4));\nia4 = fv4*1.0024/samplerate;\nib4 = fv4*0.9976/samplerate;\nqa4 = fract(pa4 + ia4);\npa4 = qa4;\nqb4 = fract(pb4 + ib4);\npb4 = qb4;\nta4 = qa4/ia4;\nua4 = (qa4 - 1)/ia4;\nba4 = (qa4 < ia4) ? (ta4 + ta4 - ta4*ta4 - 1) : ((qa4 > 1 - ia4) ? (ua4*ua4 + ua4 + ua4 + 1) : 0);\ntb4 = qb4/ib4;\nub4 = (qb4 - 1)/ib4;\nbb4 = (qb4 < ib4) ? (tb4 + tb4 - tb4*tb4 - 1) : ((qb4 > 1 - ib4) ? (ub4*ub4 + ub4 + ub4 + 1) : 0);\nxs4 = 0.5*((2*qa4 - 1 - ba4) + (2*qb4 - 1 - bb4));\nw3v4 = xs4 - sb4;\nw1v4 = ca*sa4 + cb*w3v4;\nw2v4 = sb4 + cb*sa4 + cc*w3v4;\nsa4 = 2*w1v4 - sa4;\nsb4 = 2*w2v4 - sb4;\nout4 = w2v4*envl*0.18;\n",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-2",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 20.0, 70.0, 900.0, 600.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 80.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 140.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 200.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 4"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-2", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-2", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-2", 3 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 160.0, 890.0, 190.0, 22.0 ],
                    "text": "gen~"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "obj-56",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 600.0, 890.0, 400.0, 20.0 ],
                    "text": "gen~ ensemble: 4 voices, polyBLEP saws + SVF low-pass",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-57",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 660.0, 950.0, 620.0, 20.0 ],
                    "text": "4 · HOA ENCODER  ambiX order 3 (ACN/SN3D, 16 ch) + 16-line FDN isotropic diffuse field",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-58",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 32,
                    "outlettype": [ "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal", "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 80.0, 80.0, 980.0, 780.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 80.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 200.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 4"
                                }
                            },
                            {
                                "box": {
                                    "code": "// HOA ENCODER  3rd order, ambiX (ACN channel order, SN3D normalisation), 16 channels.\n// out1..16 = ambiX to the 16-ch recorder; out17..32 = the same ambiX to the binaural decoder\n// (two identical copies, only so that the patch cords to the two objects do not cross).\n// in1..in4 = voices S A T B. Each voice sits at azim + offset*spread, elev.\n// Directions are smoothed as unit vectors (no jumps at +-180 deg).\n// Diffuse field: 16-line Hadamard feedback delay network; line k feeds ambiX channel ACN k-1 directly,\n// scaled by the SN3D diffuse-field weight 1/sqrt(2n+1) -> isotropic up to 3rd order.\n// Params: azim, elev (deg; + azim = left), spread (deg), reverb (0..1).\n\nParam azim(0);\nParam elev(0);\nParam spread(30);\nParam reverb(0.2);\nHistory vx1(1); History vy1(0); History vz1(0);\nHistory vx2(1); History vy2(0); History vz2(0);\nHistory vx3(1); History vy3(0); History vz3(0);\nHistory vx4(1); History vy4(0); History vz4(0);\nHistory rvs(0.2);\nHistory dmp1(0);\nHistory dmp2(0);\nHistory dmp3(0);\nHistory dmp4(0);\nHistory dmp5(0);\nHistory dmp6(0);\nHistory dmp7(0);\nHistory dmp8(0);\nHistory dmp9(0);\nHistory dmp10(0);\nHistory dmp11(0);\nHistory dmp12(0);\nHistory dmp13(0);\nHistory dmp14(0);\nHistory dmp15(0);\nHistory dmp16(0);\nDelay fdn1(32768);\nDelay fdn2(32768);\nDelay fdn3(32768);\nDelay fdn4(32768);\nDelay fdn5(32768);\nDelay fdn6(32768);\nDelay fdn7(32768);\nDelay fdn8(32768);\nDelay fdn9(32768);\nDelay fdn10(32768);\nDelay fdn11(32768);\nDelay fdn12(32768);\nDelay fdn13(32768);\nDelay fdn14(32768);\nDelay fdn15(32768);\nDelay fdn16(32768);\n\nks = 1 - exp(-twopi*3/samplerate);\nrvn = rvs + (clamp(reverb, 0, 1) - rvs)*ks;\nrvs = rvn;\neln = clamp(elev, -90, 90)*(pi/180);\nce = cos(eln);\nse = sin(eln);\n\n// voice 1 direction\nan1 = (azim + 0.375*spread)*(pi/180);\nnx1 = vx1 + (ce*cos(an1) - vx1)*ks;\nny1 = vy1 + (ce*sin(an1) - vy1)*ks;\nnz1 = vz1 + (se - vz1)*ks;\nvx1 = nx1;\nvy1 = ny1;\nvz1 = nz1;\nnr1 = 1/max(sqrt(nx1*nx1 + ny1*ny1 + nz1*nz1), 0.000001);\nx1 = nx1*nr1;\ny1 = ny1*nr1;\nz1 = nz1*nr1;\nh1v1 = y1;\nh2v1 = z1;\nh3v1 = x1;\nh4v1 = 1.732050808*x1*y1;\nh5v1 = 1.732050808*y1*z1;\nh6v1 = 0.5*(3*z1*z1 - 1);\nh7v1 = 1.732050808*x1*z1;\nh8v1 = 0.866025404*(x1*x1 - y1*y1);\nh9v1 = 0.790569415*y1*(3*x1*x1 - y1*y1);\nh10v1 = 3.872983346*x1*y1*z1;\nh11v1 = 0.612372436*y1*(5*z1*z1 - 1);\nh12v1 = 0.5*z1*(5*z1*z1 - 3);\nh13v1 = 0.612372436*x1*(5*z1*z1 - 1);\nh14v1 = 1.936491673*z1*(x1*x1 - y1*y1);\nh15v1 = 0.790569415*x1*(x1*x1 - 3*y1*y1);\n\n// voice 2 direction\nan2 = (azim + 0.125*spread)*(pi/180);\nnx2 = vx2 + (ce*cos(an2) - vx2)*ks;\nny2 = vy2 + (ce*sin(an2) - vy2)*ks;\nnz2 = vz2 + (se - vz2)*ks;\nvx2 = nx2;\nvy2 = ny2;\nvz2 = nz2;\nnr2 = 1/max(sqrt(nx2*nx2 + ny2*ny2 + nz2*nz2), 0.000001);\nx2 = nx2*nr2;\ny2 = ny2*nr2;\nz2 = nz2*nr2;\nh1v2 = y2;\nh2v2 = z2;\nh3v2 = x2;\nh4v2 = 1.732050808*x2*y2;\nh5v2 = 1.732050808*y2*z2;\nh6v2 = 0.5*(3*z2*z2 - 1);\nh7v2 = 1.732050808*x2*z2;\nh8v2 = 0.866025404*(x2*x2 - y2*y2);\nh9v2 = 0.790569415*y2*(3*x2*x2 - y2*y2);\nh10v2 = 3.872983346*x2*y2*z2;\nh11v2 = 0.612372436*y2*(5*z2*z2 - 1);\nh12v2 = 0.5*z2*(5*z2*z2 - 3);\nh13v2 = 0.612372436*x2*(5*z2*z2 - 1);\nh14v2 = 1.936491673*z2*(x2*x2 - y2*y2);\nh15v2 = 0.790569415*x2*(x2*x2 - 3*y2*y2);\n\n// voice 3 direction\nan3 = (azim - 0.125*spread)*(pi/180);\nnx3 = vx3 + (ce*cos(an3) - vx3)*ks;\nny3 = vy3 + (ce*sin(an3) - vy3)*ks;\nnz3 = vz3 + (se - vz3)*ks;\nvx3 = nx3;\nvy3 = ny3;\nvz3 = nz3;\nnr3 = 1/max(sqrt(nx3*nx3 + ny3*ny3 + nz3*nz3), 0.000001);\nx3 = nx3*nr3;\ny3 = ny3*nr3;\nz3 = nz3*nr3;\nh1v3 = y3;\nh2v3 = z3;\nh3v3 = x3;\nh4v3 = 1.732050808*x3*y3;\nh5v3 = 1.732050808*y3*z3;\nh6v3 = 0.5*(3*z3*z3 - 1);\nh7v3 = 1.732050808*x3*z3;\nh8v3 = 0.866025404*(x3*x3 - y3*y3);\nh9v3 = 0.790569415*y3*(3*x3*x3 - y3*y3);\nh10v3 = 3.872983346*x3*y3*z3;\nh11v3 = 0.612372436*y3*(5*z3*z3 - 1);\nh12v3 = 0.5*z3*(5*z3*z3 - 3);\nh13v3 = 0.612372436*x3*(5*z3*z3 - 1);\nh14v3 = 1.936491673*z3*(x3*x3 - y3*y3);\nh15v3 = 0.790569415*x3*(x3*x3 - 3*y3*y3);\n\n// voice 4 direction\nan4 = (azim - 0.375*spread)*(pi/180);\nnx4 = vx4 + (ce*cos(an4) - vx4)*ks;\nny4 = vy4 + (ce*sin(an4) - vy4)*ks;\nnz4 = vz4 + (se - vz4)*ks;\nvx4 = nx4;\nvy4 = ny4;\nvz4 = nz4;\nnr4 = 1/max(sqrt(nx4*nx4 + ny4*ny4 + nz4*nz4), 0.000001);\nx4 = nx4*nr4;\ny4 = ny4*nr4;\nz4 = nz4*nr4;\nh1v4 = y4;\nh2v4 = z4;\nh3v4 = x4;\nh4v4 = 1.732050808*x4*y4;\nh5v4 = 1.732050808*y4*z4;\nh6v4 = 0.5*(3*z4*z4 - 1);\nh7v4 = 1.732050808*x4*z4;\nh8v4 = 0.866025404*(x4*x4 - y4*y4);\nh9v4 = 0.790569415*y4*(3*x4*x4 - y4*y4);\nh10v4 = 3.872983346*x4*y4*z4;\nh11v4 = 0.612372436*y4*(5*z4*z4 - 1);\nh12v4 = 0.5*z4*(5*z4*z4 - 3);\nh13v4 = 0.612372436*x4*(5*z4*z4 - 1);\nh14v4 = 1.936491673*z4*(x4*x4 - y4*y4);\nh15v4 = 0.790569415*x4*(x4*x4 - 3*y4*y4);\n\n// feedback delay network (16x16 Hadamard / 4.0, one-pole damping, alternating injection)\nrin = (in1 + in2 + in3 + in4)*rvn*0.5;\nkd = 1 - exp(-twopi*4500.0/samplerate);\nr1 = fdn1.read(0.0293*samplerate);\ndn1 = dmp1 + (r1 - dmp1)*kd;\ndmp1 = dn1;\nr2 = fdn2.read(0.0317*samplerate);\ndn2 = dmp2 + (r2 - dmp2)*kd;\ndmp2 = dn2;\nr3 = fdn3.read(0.0343*samplerate);\ndn3 = dmp3 + (r3 - dmp3)*kd;\ndmp3 = dn3;\nr4 = fdn4.read(0.0371*samplerate);\ndn4 = dmp4 + (r4 - dmp4)*kd;\ndmp4 = dn4;\nr5 = fdn5.read(0.0403*samplerate);\ndn5 = dmp5 + (r5 - dmp5)*kd;\ndmp5 = dn5;\nr6 = fdn6.read(0.0437*samplerate);\ndn6 = dmp6 + (r6 - dmp6)*kd;\ndmp6 = dn6;\nr7 = fdn7.read(0.0473*samplerate);\ndn7 = dmp7 + (r7 - dmp7)*kd;\ndmp7 = dn7;\nr8 = fdn8.read(0.0511*samplerate);\ndn8 = dmp8 + (r8 - dmp8)*kd;\ndmp8 = dn8;\nr9 = fdn9.read(0.0553*samplerate);\ndn9 = dmp9 + (r9 - dmp9)*kd;\ndmp9 = dn9;\nr10 = fdn10.read(0.0599*samplerate);\ndn10 = dmp10 + (r10 - dmp10)*kd;\ndmp10 = dn10;\nr11 = fdn11.read(0.0649*samplerate);\ndn11 = dmp11 + (r11 - dmp11)*kd;\ndmp11 = dn11;\nr12 = fdn12.read(0.0703*samplerate);\ndn12 = dmp12 + (r12 - dmp12)*kd;\ndmp12 = dn12;\nr13 = fdn13.read(0.0761*samplerate);\ndn13 = dmp13 + (r13 - dmp13)*kd;\ndmp13 = dn13;\nr14 = fdn14.read(0.0827*samplerate);\ndn14 = dmp14 + (r14 - dmp14)*kd;\ndmp14 = dn14;\nr15 = fdn15.read(0.0893*samplerate);\ndn15 = dmp15 + (r15 - dmp15)*kd;\ndmp15 = dn15;\nr16 = fdn16.read(0.0971*samplerate);\ndn16 = dmp16 + (r16 - dmp16)*kd;\ndmp16 = dn16;\nmx1 = 0.25*(dn1 + dn2 + dn3 + dn4 + dn5 + dn6 + dn7 + dn8 + dn9 + dn10 + dn11 + dn12 + dn13 + dn14 + dn15 + dn16);\nmx2 = 0.25*(dn1 - dn2 + dn3 - dn4 + dn5 - dn6 + dn7 - dn8 + dn9 - dn10 + dn11 - dn12 + dn13 - dn14 + dn15 - dn16);\nmx3 = 0.25*(dn1 + dn2 - dn3 - dn4 + dn5 + dn6 - dn7 - dn8 + dn9 + dn10 - dn11 - dn12 + dn13 + dn14 - dn15 - dn16);\nmx4 = 0.25*(dn1 - dn2 - dn3 + dn4 + dn5 - dn6 - dn7 + dn8 + dn9 - dn10 - dn11 + dn12 + dn13 - dn14 - dn15 + dn16);\nmx5 = 0.25*(dn1 + dn2 + dn3 + dn4 - dn5 - dn6 - dn7 - dn8 + dn9 + dn10 + dn11 + dn12 - dn13 - dn14 - dn15 - dn16);\nmx6 = 0.25*(dn1 - dn2 + dn3 - dn4 - dn5 + dn6 - dn7 + dn8 + dn9 - dn10 + dn11 - dn12 - dn13 + dn14 - dn15 + dn16);\nmx7 = 0.25*(dn1 + dn2 - dn3 - dn4 - dn5 - dn6 + dn7 + dn8 + dn9 + dn10 - dn11 - dn12 - dn13 - dn14 + dn15 + dn16);\nmx8 = 0.25*(dn1 - dn2 - dn3 + dn4 - dn5 + dn6 + dn7 - dn8 + dn9 - dn10 - dn11 + dn12 - dn13 + dn14 + dn15 - dn16);\nmx9 = 0.25*(dn1 + dn2 + dn3 + dn4 + dn5 + dn6 + dn7 + dn8 - dn9 - dn10 - dn11 - dn12 - dn13 - dn14 - dn15 - dn16);\nmx10 = 0.25*(dn1 - dn2 + dn3 - dn4 + dn5 - dn6 + dn7 - dn8 - dn9 + dn10 - dn11 + dn12 - dn13 + dn14 - dn15 + dn16);\nmx11 = 0.25*(dn1 + dn2 - dn3 - dn4 + dn5 + dn6 - dn7 - dn8 - dn9 - dn10 + dn11 + dn12 - dn13 - dn14 + dn15 + dn16);\nmx12 = 0.25*(dn1 - dn2 - dn3 + dn4 + dn5 - dn6 - dn7 + dn8 - dn9 + dn10 + dn11 - dn12 - dn13 + dn14 + dn15 - dn16);\nmx13 = 0.25*(dn1 + dn2 + dn3 + dn4 - dn5 - dn6 - dn7 - dn8 - dn9 - dn10 - dn11 - dn12 + dn13 + dn14 + dn15 + dn16);\nmx14 = 0.25*(dn1 - dn2 + dn3 - dn4 - dn5 + dn6 - dn7 + dn8 - dn9 + dn10 - dn11 + dn12 + dn13 - dn14 + dn15 - dn16);\nmx15 = 0.25*(dn1 + dn2 - dn3 - dn4 - dn5 - dn6 + dn7 + dn8 - dn9 - dn10 + dn11 + dn12 + dn13 + dn14 - dn15 - dn16);\nmx16 = 0.25*(dn1 - dn2 - dn3 + dn4 - dn5 + dn6 + dn7 - dn8 - dn9 + dn10 + dn11 - dn12 + dn13 - dn14 - dn15 + dn16);\nfdn1.write(rin + 0.912106298*mx1);\nfdn2.write(0 - rin + 0.905258742*mx2);\nfdn3.write(rin + 0.897898555*mx3);\nfdn4.write(0 - rin + 0.89003911*mx4);\nfdn5.write(rin + 0.881141091*mx5);\nfdn6.write(0 - rin + 0.871784395*mx6);\nfdn7.write(rin + 0.861985579*mx7);\nfdn8.write(0 - rin + 0.851761845*mx8);\nfdn9.write(rin + 0.840602949*mx9);\nfdn10.write(0 - rin + 0.82854897*mx10);\nfdn11.write(rin + 0.815642787*mx11);\nfdn12.write(0 - rin + 0.801929821*mx12);\nfdn13.write(rin + 0.78745777*mx13);\nfdn14.write(0 - rin + 0.771307*mx14);\nfdn15.write(rin + 0.755487482*mx15);\nfdn16.write(0 - rin + 0.737209476*mx16);\n\n// ambiX outputs: dry voices + diffuse field (WET_GAIN / sqrt(2n+1) per channel)\namb1 = in1 + in2 + in3 + in4 + 0.8*dn1;\namb2 = in1*h1v1 + in2*h1v2 + in3*h1v3 + in4*h1v4 + 0.461880215*dn2;\namb3 = in1*h2v1 + in2*h2v2 + in3*h2v3 + in4*h2v4 + 0.461880215*dn3;\namb4 = in1*h3v1 + in2*h3v2 + in3*h3v3 + in4*h3v4 + 0.461880215*dn4;\namb5 = in1*h4v1 + in2*h4v2 + in3*h4v3 + in4*h4v4 + 0.357770876*dn5;\namb6 = in1*h5v1 + in2*h5v2 + in3*h5v3 + in4*h5v4 + 0.357770876*dn6;\namb7 = in1*h6v1 + in2*h6v2 + in3*h6v3 + in4*h6v4 + 0.357770876*dn7;\namb8 = in1*h7v1 + in2*h7v2 + in3*h7v3 + in4*h7v4 + 0.357770876*dn8;\namb9 = in1*h8v1 + in2*h8v2 + in3*h8v3 + in4*h8v4 + 0.357770876*dn9;\namb10 = in1*h9v1 + in2*h9v2 + in3*h9v3 + in4*h9v4 + 0.302371578*dn10;\namb11 = in1*h10v1 + in2*h10v2 + in3*h10v3 + in4*h10v4 + 0.302371578*dn11;\namb12 = in1*h11v1 + in2*h11v2 + in3*h11v3 + in4*h11v4 + 0.302371578*dn12;\namb13 = in1*h12v1 + in2*h12v2 + in3*h12v3 + in4*h12v4 + 0.302371578*dn13;\namb14 = in1*h13v1 + in2*h13v2 + in3*h13v3 + in4*h13v4 + 0.302371578*dn14;\namb15 = in1*h14v1 + in2*h14v2 + in3*h14v3 + in4*h14v4 + 0.302371578*dn15;\namb16 = in1*h15v1 + in2*h15v2 + in3*h15v3 + in4*h15v4 + 0.302371578*dn16;\nout1 = amb1;\nout2 = amb2;\nout3 = amb3;\nout4 = amb4;\nout5 = amb5;\nout6 = amb6;\nout7 = amb7;\nout8 = amb8;\nout9 = amb9;\nout10 = amb10;\nout11 = amb11;\nout12 = amb12;\nout13 = amb13;\nout14 = amb14;\nout15 = amb15;\nout16 = amb16;\nout17 = amb1;\nout18 = amb2;\nout19 = amb3;\nout20 = amb4;\nout21 = amb5;\nout22 = amb6;\nout23 = amb7;\nout24 = amb8;\nout25 = amb9;\nout26 = amb10;\nout27 = amb11;\nout28 = amb12;\nout29 = amb13;\nout30 = amb14;\nout31 = amb15;\nout32 = amb16;\n",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-5",
                                    "maxclass": "codebox",
                                    "numinlets": 4,
                                    "numoutlets": 32,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 20.0, 70.0, 900.0, 600.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 80.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 140.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 200.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 260.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 320.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 380.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 7"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 440.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 500.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 9"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 560.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 10"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 620.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 11"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 680.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 12"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 740.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 13"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 800.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 14"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 860.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 920.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 16"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 980.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 17"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1040.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 18"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1100.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 19"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1160.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 20"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1220.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 21"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1280.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 22"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1340.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 23"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1400.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 24"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1460.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 25"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1520.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 26"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1580.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 27"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1640.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 28"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1700.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 29"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1760.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1820.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 31"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1880.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 32"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 2 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 3 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-5", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-5", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "source": [ "obj-5", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-13", 0 ],
                                    "source": [ "obj-5", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-5", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-5", 9 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-16", 0 ],
                                    "source": [ "obj-5", 10 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-5", 11 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "source": [ "obj-5", 12 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-5", 13 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-20", 0 ],
                                    "source": [ "obj-5", 14 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-5", 15 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-22", 0 ],
                                    "source": [ "obj-5", 16 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 0 ],
                                    "source": [ "obj-5", 17 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-24", 0 ],
                                    "source": [ "obj-5", 18 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "source": [ "obj-5", 19 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "source": [ "obj-5", 20 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-27", 0 ],
                                    "source": [ "obj-5", 21 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-28", 0 ],
                                    "source": [ "obj-5", 22 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "source": [ "obj-5", 23 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "source": [ "obj-5", 24 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "source": [ "obj-5", 25 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-32", 0 ],
                                    "source": [ "obj-5", 26 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-5", 27 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-34", 0 ],
                                    "source": [ "obj-5", 28 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-35", 0 ],
                                    "source": [ "obj-5", 29 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-36", 0 ],
                                    "source": [ "obj-5", 30 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-37", 0 ],
                                    "source": [ "obj-5", 31 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "source": [ "obj-5", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-5", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-5", 3 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 160.0, 950.0, 480.0, 22.0 ],
                    "text": "gen~"
                }
            },
            {
                "box": {
                    "id": "obj-59",
                    "maxclass": "newobj",
                    "numinlets": 16,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 160.0, 1010.0, 242.06451612903226, 22.0 ],
                    "text": "sfrecord~ 16"
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "newobj",
                    "numinlets": 16,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 5,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 80.0, 80.0, 980.0, 780.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 20.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 80.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 140.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 200.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 260.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 320.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 380.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 7"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 440.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 500.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 9"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 560.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 10"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 620.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 11"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 680.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 12"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 740.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 13"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 800.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 14"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 860.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 920.0, 20.0, 40.0, 22.0 ],
                                    "text": "in 16"
                                }
                            },
                            {
                                "box": {
                                    "code": "// BINAURAL DECODER  ambiX order 3 (16 inputs) -> headphones (2 outputs).\n// 1) max-rE quadrature decoder onto a 26-point Lebedev virtual loudspeaker array (exact to order 3).\n// 2) each virtual speaker -> spherical-head model (Brown & Duda 1998): interaural delay below 1.5 kHz,\n//    time-aligned above (avoids comb filtering), first-order head-shadow filter per ear,\n//    plus a gentle direction-dependent shelf (brighter above, duller behind).\n// Coefficients below are generated (see README). Head radius 8.75 cm, c = 343 m/s.\n\nHistory lps0(0); History lfl0(0); History lfr0(0); History lfc0(0);\nHistory xl0(0); History yl0(0); History xr0(0); History yr0(0);\nHistory lps1(0); History lfl1(0); History lfr1(0); History lfc1(0);\nHistory xl1(0); History yl1(0); History xr1(0); History yr1(0);\nHistory lps2(0); History lfl2(0); History lfr2(0); History lfc2(0);\nHistory xl2(0); History yl2(0); History xr2(0); History yr2(0);\nHistory lps3(0); History lfl3(0); History lfr3(0); History lfc3(0);\nHistory xl3(0); History yl3(0); History xr3(0); History yr3(0);\nHistory lps4(0); History lfl4(0); History lfr4(0); History lfc4(0);\nHistory xl4(0); History yl4(0); History xr4(0); History yr4(0);\nHistory lps5(0); History lfl5(0); History lfr5(0); History lfc5(0);\nHistory xl5(0); History yl5(0); History xr5(0); History yr5(0);\nHistory lps6(0); History lfl6(0); History lfr6(0); History lfc6(0);\nHistory xl6(0); History yl6(0); History xr6(0); History yr6(0);\nHistory lps7(0); History lfl7(0); History lfr7(0); History lfc7(0);\nHistory xl7(0); History yl7(0); History xr7(0); History yr7(0);\nHistory lps8(0); History lfl8(0); History lfr8(0); History lfc8(0);\nHistory xl8(0); History yl8(0); History xr8(0); History yr8(0);\nHistory lps9(0); History lfl9(0); History lfr9(0); History lfc9(0);\nHistory xl9(0); History yl9(0); History xr9(0); History yr9(0);\nHistory lps10(0); History lfl10(0); History lfr10(0); History lfc10(0);\nHistory xl10(0); History yl10(0); History xr10(0); History yr10(0);\nHistory lps11(0); History lfl11(0); History lfr11(0); History lfc11(0);\nHistory xl11(0); History yl11(0); History xr11(0); History yr11(0);\nHistory lps12(0); History lfl12(0); History lfr12(0); History lfc12(0);\nHistory xl12(0); History yl12(0); History xr12(0); History yr12(0);\nHistory lps13(0); History lfl13(0); History lfr13(0); History lfc13(0);\nHistory xl13(0); History yl13(0); History xr13(0); History yr13(0);\nHistory lps14(0); History lfl14(0); History lfr14(0); History lfc14(0);\nHistory xl14(0); History yl14(0); History xr14(0); History yr14(0);\nHistory lps15(0); History lfl15(0); History lfr15(0); History lfc15(0);\nHistory xl15(0); History yl15(0); History xr15(0); History yr15(0);\nHistory lps16(0); History lfl16(0); History lfr16(0); History lfc16(0);\nHistory xl16(0); History yl16(0); History xr16(0); History yr16(0);\nHistory lps17(0); History lfl17(0); History lfr17(0); History lfc17(0);\nHistory xl17(0); History yl17(0); History xr17(0); History yr17(0);\nHistory lps18(0); History lfl18(0); History lfr18(0); History lfc18(0);\nHistory xl18(0); History yl18(0); History xr18(0); History yr18(0);\nHistory lps19(0); History lfl19(0); History lfr19(0); History lfc19(0);\nHistory xl19(0); History yl19(0); History xr19(0); History yr19(0);\nHistory lps20(0); History lfl20(0); History lfr20(0); History lfc20(0);\nHistory xl20(0); History yl20(0); History xr20(0); History yr20(0);\nHistory lps21(0); History lfl21(0); History lfr21(0); History lfc21(0);\nHistory xl21(0); History yl21(0); History xr21(0); History yr21(0);\nHistory lps22(0); History lfl22(0); History lfr22(0); History lfc22(0);\nHistory xl22(0); History yl22(0); History xr22(0); History yr22(0);\nHistory lps23(0); History lfl23(0); History lfr23(0); History lfc23(0);\nHistory xl23(0); History yl23(0); History xr23(0); History yr23(0);\nHistory lps24(0); History lfl24(0); History lfr24(0); History lfc24(0);\nHistory xl24(0); History yl24(0); History xr24(0); History yr24(0);\nHistory lps25(0); History lfl25(0); History lfr25(0); History lfc25(0);\nHistory xl25(0); History yl25(0); History xr25(0); History yr25(0);\nDelay sd0(256);\nDelay sd1(256);\nDelay sd2(256);\nDelay sd3(256);\nDelay sd4(256);\nDelay sd5(256);\nDelay sd6(256);\nDelay sd7(256);\nDelay sd8(256);\nDelay sd9(256);\nDelay sd10(256);\nDelay sd11(256);\nDelay sd12(256);\nDelay sd13(256);\nDelay sd14(256);\nDelay sd15(256);\nDelay sd16(256);\nDelay sd17(256);\nDelay sd18(256);\nDelay sd19(256);\nDelay sd20(256);\nDelay sd21(256);\nDelay sd22(256);\nDelay sd23(256);\nDelay sd24(256);\nDelay sd25(256);\n\ncs = 1 - exp(-twopi*3000.0/samplerate);\ncx = 1 - exp(-twopi*1500.0/samplerate);\nkk = samplerate/3920.0;\niv = 1/(1 + kk);\nhsa = (1 - kk)*iv;\ntc = 0.000255102*samplerate + 1;\naccl = 0;\naccr = 0;\n\n// virtual speaker 0: (1.000, 0.000, 0.000)\nsp0 = 0.047619048*in1 + 0.122992967*in4 - 0.072839802*in7 + 0.126162238*in9 - 0.062052432*in14 + 0.080109346*in16;\nse0 = sp0;\ndl0 = sd0.read(0.000255102*samplerate + 1);\ndr0 = sd0.read(0.000255102*samplerate + 1);\ndc0 = sd0.read(tc);\nsd0.write(se0);\nfl0 = lfl0 + (dl0 - lfl0)*cx;\nlfl0 = fl0;\nfr0 = lfr0 + (dr0 - lfr0)*cx;\nlfr0 = fr0;\nfc0 = lfc0 + (dc0 - lfc0)*cx;\nlfc0 = fc0;\nel0 = fl0 + dc0 - fc0;\ner0 = fr0 + dc0 - fc0;\nol0 = ((1 + 0.756433855*kk)*el0 + (1 - 0.756433855*kk)*xl0)*iv - hsa*yl0;\nxl0 = el0;\nyl0 = ol0;\norr0 = ((1 + 0.756433855*kk)*er0 + (1 - 0.756433855*kk)*xr0)*iv - hsa*yr0;\nxr0 = er0;\nyr0 = orr0;\naccl = accl + ol0;\naccr = accr + orr0;\n\n// virtual speaker 1: (-1.000, 0.000, 0.000)\nsp1 = 0.047619048*in1 - 0.122992967*in4 - 0.072839802*in7 + 0.126162238*in9 + 0.062052432*in14 - 0.080109346*in16;\nls1 = lps1 + (sp1 - lps1)*cs;\nlps1 = ls1;\nse1 = sp1 - 0.369042656*(sp1 - ls1);\ndl1 = sd1.read(0.000255102*samplerate + 1);\ndr1 = sd1.read(0.000255102*samplerate + 1);\ndc1 = sd1.read(tc);\nsd1.write(se1);\nfl1 = lfl1 + (dl1 - lfl1)*cx;\nlfl1 = fl1;\nfr1 = lfr1 + (dr1 - lfr1)*cx;\nlfr1 = fr1;\nfc1 = lfc1 + (dc1 - lfc1)*cx;\nlfc1 = fc1;\nel1 = fl1 + dc1 - fc1;\ner1 = fr1 + dc1 - fc1;\nol1 = ((1 + 0.756433855*kk)*el1 + (1 - 0.756433855*kk)*xl1)*iv - hsa*yl1;\nxl1 = el1;\nyl1 = ol1;\norr1 = ((1 + 0.756433855*kk)*er1 + (1 - 0.756433855*kk)*xr1)*iv - hsa*yr1;\nxr1 = er1;\nyr1 = orr1;\naccl = accl + ol1;\naccr = accr + orr1;\n\n// virtual speaker 2: (0.000, 1.000, 0.000)\nsp2 = 0.047619048*in1 + 0.122992967*in2 - 0.072839802*in7 - 0.126162238*in9 - 0.080109346*in10 - 0.062052432*in12;\nse2 = sp2;\ndl2 = sd2.read(0.0*samplerate + 1);\ndr2 = sd2.read(0.000655815*samplerate + 1);\ndc2 = sd2.read(tc);\nsd2.write(se2);\nfl2 = lfl2 + (dl2 - lfl2)*cx;\nlfl2 = fl2;\nfr2 = lfr2 + (dr2 - lfr2)*cx;\nlfr2 = fr2;\nfc2 = lfc2 + (dc2 - lfc2)*cx;\nlfc2 = fc2;\nel2 = fl2 + dc2 - fc2;\ner2 = fr2 + dc2 - fc2;\nol2 = ((1 + 2.0*kk)*el2 + (1 - 2.0*kk)*xl2)*iv - hsa*yl2;\nxl2 = el2;\nyl2 = ol2;\norr2 = ((1 + 0.281433855*kk)*er2 + (1 - 0.281433855*kk)*xr2)*iv - hsa*yr2;\nxr2 = er2;\nyr2 = orr2;\naccl = accl + ol2;\naccr = accr + orr2;\n\n// virtual speaker 3: (0.000, -1.000, 0.000)\nsp3 = 0.047619048*in1 - 0.122992967*in2 - 0.072839802*in7 - 0.126162238*in9 + 0.080109346*in10 + 0.062052432*in12;\nse3 = sp3;\ndl3 = sd3.read(0.000655815*samplerate + 1);\ndr3 = sd3.read(0.0*samplerate + 1);\ndc3 = sd3.read(tc);\nsd3.write(se3);\nfl3 = lfl3 + (dl3 - lfl3)*cx;\nlfl3 = fl3;\nfr3 = lfr3 + (dr3 - lfr3)*cx;\nlfr3 = fr3;\nfc3 = lfc3 + (dc3 - lfc3)*cx;\nlfc3 = fc3;\nel3 = fl3 + dc3 - fc3;\ner3 = fr3 + dc3 - fc3;\nol3 = ((1 + 0.281433855*kk)*el3 + (1 - 0.281433855*kk)*xl3)*iv - hsa*yl3;\nxl3 = el3;\nyl3 = ol3;\norr3 = ((1 + 2.0*kk)*er3 + (1 - 2.0*kk)*xr3)*iv - hsa*yr3;\nxr3 = er3;\nyr3 = orr3;\naccl = accl + ol3;\naccr = accr + orr3;\n\n// virtual speaker 4: (0.000, 0.000, 1.000)\nsp4 = 0.047619048*in1 + 0.122992967*in3 + 0.145679605*in7 + 0.101331198*in13;\nls4 = lps4 + (sp4 - lps4)*cs;\nlps4 = ls4;\nse4 = sp4 + 0.333521432*(sp4 - ls4);\ndl4 = sd4.read(0.000255102*samplerate + 1);\ndr4 = sd4.read(0.000255102*samplerate + 1);\ndc4 = sd4.read(tc);\nsd4.write(se4);\nfl4 = lfl4 + (dl4 - lfl4)*cx;\nlfl4 = fl4;\nfr4 = lfr4 + (dr4 - lfr4)*cx;\nlfr4 = fr4;\nfc4 = lfc4 + (dc4 - lfc4)*cx;\nlfc4 = fc4;\nel4 = fl4 + dc4 - fc4;\ner4 = fr4 + dc4 - fc4;\nol4 = ((1 + 0.756433855*kk)*el4 + (1 - 0.756433855*kk)*xl4)*iv - hsa*yl4;\nxl4 = el4;\nyl4 = ol4;\norr4 = ((1 + 0.756433855*kk)*er4 + (1 - 0.756433855*kk)*xr4)*iv - hsa*yr4;\nxr4 = er4;\nyr4 = orr4;\naccl = accl + ol4;\naccr = accr + orr4;\n\n// virtual speaker 5: (0.000, 0.000, -1.000)\nsp5 = 0.047619048*in1 - 0.122992967*in3 + 0.145679605*in7 - 0.101331198*in13;\nls5 = lps5 + (sp5 - lps5)*cs;\nlps5 = ls5;\nse5 = sp5 - 0.250105791*(sp5 - ls5);\ndl5 = sd5.read(0.000255102*samplerate + 1);\ndr5 = sd5.read(0.000255102*samplerate + 1);\ndc5 = sd5.read(tc);\nsd5.write(se5);\nfl5 = lfl5 + (dl5 - lfl5)*cx;\nlfl5 = fl5;\nfr5 = lfr5 + (dr5 - lfr5)*cx;\nlfr5 = fr5;\nfc5 = lfc5 + (dc5 - lfc5)*cx;\nlfc5 = fc5;\nel5 = fl5 + dc5 - fc5;\ner5 = fr5 + dc5 - fc5;\nol5 = ((1 + 0.756433855*kk)*el5 + (1 - 0.756433855*kk)*xl5)*iv - hsa*yl5;\nxl5 = el5;\nyl5 = ol5;\norr5 = ((1 + 0.756433855*kk)*er5 + (1 - 0.756433855*kk)*xr5)*iv - hsa*yr5;\nxr5 = er5;\nyr5 = orr5;\naccl = accl + ol5;\naccr = accr + orr5;\n\n// virtual speaker 6: (0.707, 0.707, 0.000)\nsp6 = 0.038095238*in1 + 0.069575329*in2 + 0.069575329*in4 + 0.100929791*in5 - 0.058271842*in7 + 0.045316689*in10 - 0.035102157*in12 - 0.035102157*in14 - 0.045316689*in16;\nse6 = sp6;\ndl6 = sd6.read(0.000074718*samplerate + 1);\ndr6 = sd6.read(0.000455459*samplerate + 1);\ndc6 = sd6.read(tc);\nsd6.write(se6);\nfl6 = lfl6 + (dl6 - lfl6)*cx;\nlfl6 = fl6;\nfr6 = lfr6 + (dr6 - lfr6)*cx;\nlfr6 = fr6;\nfc6 = lfc6 + (dc6 - lfc6)*cx;\nlfc6 = fc6;\nel6 = fl6 + dc6 - fc6;\ner6 = fr6 + dc6 - fc6;\nol6 = ((1 + 1.60839599*kk)*el6 + (1 - 1.60839599*kk)*xl6)*iv - hsa*yl6;\nxl6 = el6;\nyl6 = ol6;\norr6 = ((1 + 0.14649631*kk)*er6 + (1 - 0.14649631*kk)*xr6)*iv - hsa*yr6;\nxr6 = er6;\nyr6 = orr6;\naccl = accl + ol6;\naccr = accr + orr6;\n\n// virtual speaker 7: (0.707, -0.707, 0.000)\nsp7 = 0.038095238*in1 - 0.069575329*in2 + 0.069575329*in4 - 0.100929791*in5 - 0.058271842*in7 - 0.045316689*in10 + 0.035102157*in12 - 0.035102157*in14 - 0.045316689*in16;\nse7 = sp7;\ndl7 = sd7.read(0.000455459*samplerate + 1);\ndr7 = sd7.read(0.000074718*samplerate + 1);\ndc7 = sd7.read(tc);\nsd7.write(se7);\nfl7 = lfl7 + (dl7 - lfl7)*cx;\nlfl7 = fl7;\nfr7 = lfr7 + (dr7 - lfr7)*cx;\nlfr7 = fr7;\nfc7 = lfc7 + (dc7 - lfc7)*cx;\nlfc7 = fc7;\nel7 = fl7 + dc7 - fc7;\ner7 = fr7 + dc7 - fc7;\nol7 = ((1 + 0.14649631*kk)*el7 + (1 - 0.14649631*kk)*xl7)*iv - hsa*yl7;\nxl7 = el7;\nyl7 = ol7;\norr7 = ((1 + 1.60839599*kk)*er7 + (1 - 1.60839599*kk)*xr7)*iv - hsa*yr7;\nxr7 = er7;\nyr7 = orr7;\naccl = accl + ol7;\naccr = accr + orr7;\n\n// virtual speaker 8: (-0.707, 0.707, 0.000)\nsp8 = 0.038095238*in1 + 0.069575329*in2 - 0.069575329*in4 - 0.100929791*in5 - 0.058271842*in7 + 0.045316689*in10 - 0.035102157*in12 + 0.035102157*in14 + 0.045316689*in16;\nls8 = lps8 + (sp8 - lps8)*cs;\nlps8 = ls8;\nse8 = sp8 - 0.277931094*(sp8 - ls8);\ndl8 = sd8.read(0.000074718*samplerate + 1);\ndr8 = sd8.read(0.000455459*samplerate + 1);\ndc8 = sd8.read(tc);\nsd8.write(se8);\nfl8 = lfl8 + (dl8 - lfl8)*cx;\nlfl8 = fl8;\nfr8 = lfr8 + (dr8 - lfr8)*cx;\nlfr8 = fr8;\nfc8 = lfc8 + (dc8 - lfc8)*cx;\nlfc8 = fc8;\nel8 = fl8 + dc8 - fc8;\ner8 = fr8 + dc8 - fc8;\nol8 = ((1 + 1.60839599*kk)*el8 + (1 - 1.60839599*kk)*xl8)*iv - hsa*yl8;\nxl8 = el8;\nyl8 = ol8;\norr8 = ((1 + 0.14649631*kk)*er8 + (1 - 0.14649631*kk)*xr8)*iv - hsa*yr8;\nxr8 = er8;\nyr8 = orr8;\naccl = accl + ol8;\naccr = accr + orr8;\n\n// virtual speaker 9: (-0.707, -0.707, 0.000)\nsp9 = 0.038095238*in1 - 0.069575329*in2 - 0.069575329*in4 + 0.100929791*in5 - 0.058271842*in7 - 0.045316689*in10 + 0.035102157*in12 + 0.035102157*in14 + 0.045316689*in16;\nls9 = lps9 + (sp9 - lps9)*cs;\nlps9 = ls9;\nse9 = sp9 - 0.277931094*(sp9 - ls9);\ndl9 = sd9.read(0.000455459*samplerate + 1);\ndr9 = sd9.read(0.000074718*samplerate + 1);\ndc9 = sd9.read(tc);\nsd9.write(se9);\nfl9 = lfl9 + (dl9 - lfl9)*cx;\nlfl9 = fl9;\nfr9 = lfr9 + (dr9 - lfr9)*cx;\nlfr9 = fr9;\nfc9 = lfc9 + (dc9 - lfc9)*cx;\nlfc9 = fc9;\nel9 = fl9 + dc9 - fc9;\ner9 = fr9 + dc9 - fc9;\nol9 = ((1 + 0.14649631*kk)*el9 + (1 - 0.14649631*kk)*xl9)*iv - hsa*yl9;\nxl9 = el9;\nyl9 = ol9;\norr9 = ((1 + 1.60839599*kk)*er9 + (1 - 1.60839599*kk)*xr9)*iv - hsa*yr9;\nxr9 = er9;\nyr9 = orr9;\naccl = accl + ol9;\naccr = accr + orr9;\n\n// virtual speaker 10: (0.707, 0.000, 0.707)\nsp10 = 0.038095238*in1 + 0.069575329*in3 + 0.069575329*in4 + 0.029135921*in7 + 0.100929791*in8 + 0.050464895*in9 - 0.014330395*in13 + 0.052653235*in14 + 0.055501383*in15 + 0.022658345*in16;\nls10 = lps10 + (sp10 - lps10)*cs;\nlps10 = ls10;\nse10 = sp10 + 0.225711745*(sp10 - ls10);\ndl10 = sd10.read(0.000255102*samplerate + 1);\ndr10 = sd10.read(0.000255102*samplerate + 1);\ndc10 = sd10.read(tc);\nsd10.write(se10);\nfl10 = lfl10 + (dl10 - lfl10)*cx;\nlfl10 = fl10;\nfr10 = lfr10 + (dr10 - lfr10)*cx;\nlfr10 = fr10;\nfc10 = lfc10 + (dc10 - lfc10)*cx;\nlfc10 = fc10;\nel10 = fl10 + dc10 - fc10;\ner10 = fr10 + dc10 - fc10;\nol10 = ((1 + 0.756433855*kk)*el10 + (1 - 0.756433855*kk)*xl10)*iv - hsa*yl10;\nxl10 = el10;\nyl10 = ol10;\norr10 = ((1 + 0.756433855*kk)*er10 + (1 - 0.756433855*kk)*xr10)*iv - hsa*yr10;\nxr10 = er10;\nyr10 = orr10;\naccl = accl + ol10;\naccr = accr + orr10;\n\n// virtual speaker 11: (0.707, 0.000, -0.707)\nsp11 = 0.038095238*in1 - 0.069575329*in3 + 0.069575329*in4 + 0.029135921*in7 - 0.100929791*in8 + 0.050464895*in9 + 0.014330395*in13 + 0.052653235*in14 - 0.055501383*in15 + 0.022658345*in16;\nls11 = lps11 + (sp11 - lps11)*cs;\nlps11 = ls11;\nse11 = sp11 - 0.184147493*(sp11 - ls11);\ndl11 = sd11.read(0.000255102*samplerate + 1);\ndr11 = sd11.read(0.000255102*samplerate + 1);\ndc11 = sd11.read(tc);\nsd11.write(se11);\nfl11 = lfl11 + (dl11 - lfl11)*cx;\nlfl11 = fl11;\nfr11 = lfr11 + (dr11 - lfr11)*cx;\nlfr11 = fr11;\nfc11 = lfc11 + (dc11 - lfc11)*cx;\nlfc11 = fc11;\nel11 = fl11 + dc11 - fc11;\ner11 = fr11 + dc11 - fc11;\nol11 = ((1 + 0.756433855*kk)*el11 + (1 - 0.756433855*kk)*xl11)*iv - hsa*yl11;\nxl11 = el11;\nyl11 = ol11;\norr11 = ((1 + 0.756433855*kk)*er11 + (1 - 0.756433855*kk)*xr11)*iv - hsa*yr11;\nxr11 = er11;\nyr11 = orr11;\naccl = accl + ol11;\naccr = accr + orr11;\n\n// virtual speaker 12: (-0.707, 0.000, 0.707)\nsp12 = 0.038095238*in1 + 0.069575329*in3 - 0.069575329*in4 + 0.029135921*in7 - 0.100929791*in8 + 0.050464895*in9 - 0.014330395*in13 - 0.052653235*in14 + 0.055501383*in15 - 0.022658345*in16;\nls12 = lps12 + (sp12 - lps12)*cs;\nlps12 = ls12;\nse12 = sp12 - 0.114951661*(sp12 - ls12);\ndl12 = sd12.read(0.000255102*samplerate + 1);\ndr12 = sd12.read(0.000255102*samplerate + 1);\ndc12 = sd12.read(tc);\nsd12.write(se12);\nfl12 = lfl12 + (dl12 - lfl12)*cx;\nlfl12 = fl12;\nfr12 = lfr12 + (dr12 - lfr12)*cx;\nlfr12 = fr12;\nfc12 = lfc12 + (dc12 - lfc12)*cx;\nlfc12 = fc12;\nel12 = fl12 + dc12 - fc12;\ner12 = fr12 + dc12 - fc12;\nol12 = ((1 + 0.756433855*kk)*el12 + (1 - 0.756433855*kk)*xl12)*iv - hsa*yl12;\nxl12 = el12;\nyl12 = ol12;\norr12 = ((1 + 0.756433855*kk)*er12 + (1 - 0.756433855*kk)*xr12)*iv - hsa*yr12;\nxr12 = er12;\nyr12 = orr12;\naccl = accl + ol12;\naccr = accr + orr12;\n\n// virtual speaker 13: (-0.707, 0.000, -0.707)\nsp13 = 0.038095238*in1 - 0.069575329*in3 - 0.069575329*in4 + 0.029135921*in7 + 0.100929791*in8 + 0.050464895*in9 + 0.014330395*in13 - 0.052653235*in14 - 0.055501383*in15 - 0.022658345*in16;\nls13 = lps13 + (sp13 - lps13)*cs;\nlps13 = ls13;\nse13 = sp13 - 0.410898273*(sp13 - ls13);\ndl13 = sd13.read(0.000255102*samplerate + 1);\ndr13 = sd13.read(0.000255102*samplerate + 1);\ndc13 = sd13.read(tc);\nsd13.write(se13);\nfl13 = lfl13 + (dl13 - lfl13)*cx;\nlfl13 = fl13;\nfr13 = lfr13 + (dr13 - lfr13)*cx;\nlfr13 = fr13;\nfc13 = lfc13 + (dc13 - lfc13)*cx;\nlfc13 = fc13;\nel13 = fl13 + dc13 - fc13;\ner13 = fr13 + dc13 - fc13;\nol13 = ((1 + 0.756433855*kk)*el13 + (1 - 0.756433855*kk)*xl13)*iv - hsa*yl13;\nxl13 = el13;\nyl13 = ol13;\norr13 = ((1 + 0.756433855*kk)*er13 + (1 - 0.756433855*kk)*xr13)*iv - hsa*yr13;\nxr13 = er13;\nyr13 = orr13;\naccl = accl + ol13;\naccr = accr + orr13;\n\n// virtual speaker 14: (0.000, 0.707, 0.707)\nsp14 = 0.038095238*in1 + 0.069575329*in2 + 0.069575329*in3 + 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 - 0.022658345*in10 + 0.052653235*in12 - 0.014330395*in13 - 0.055501383*in15;\nls14 = lps14 + (sp14 - lps14)*cs;\nlps14 = ls14;\nse14 = sp14 + 0.225711745*(sp14 - ls14);\ndl14 = sd14.read(0.000074718*samplerate + 1);\ndr14 = sd14.read(0.000455459*samplerate + 1);\ndc14 = sd14.read(tc);\nsd14.write(se14);\nfl14 = lfl14 + (dl14 - lfl14)*cx;\nlfl14 = fl14;\nfr14 = lfr14 + (dr14 - lfr14)*cx;\nlfr14 = fr14;\nfc14 = lfc14 + (dc14 - lfc14)*cx;\nlfc14 = fc14;\nel14 = fl14 + dc14 - fc14;\ner14 = fr14 + dc14 - fc14;\nol14 = ((1 + 1.60839599*kk)*el14 + (1 - 1.60839599*kk)*xl14)*iv - hsa*yl14;\nxl14 = el14;\nyl14 = ol14;\norr14 = ((1 + 0.14649631*kk)*er14 + (1 - 0.14649631*kk)*xr14)*iv - hsa*yr14;\nxr14 = er14;\nyr14 = orr14;\naccl = accl + ol14;\naccr = accr + orr14;\n\n// virtual speaker 15: (0.000, 0.707, -0.707)\nsp15 = 0.038095238*in1 + 0.069575329*in2 - 0.069575329*in3 - 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 - 0.022658345*in10 + 0.052653235*in12 + 0.014330395*in13 + 0.055501383*in15;\nls15 = lps15 + (sp15 - lps15)*cs;\nlps15 = ls15;\nse15 = sp15 - 0.184147493*(sp15 - ls15);\ndl15 = sd15.read(0.000074718*samplerate + 1);\ndr15 = sd15.read(0.000455459*samplerate + 1);\ndc15 = sd15.read(tc);\nsd15.write(se15);\nfl15 = lfl15 + (dl15 - lfl15)*cx;\nlfl15 = fl15;\nfr15 = lfr15 + (dr15 - lfr15)*cx;\nlfr15 = fr15;\nfc15 = lfc15 + (dc15 - lfc15)*cx;\nlfc15 = fc15;\nel15 = fl15 + dc15 - fc15;\ner15 = fr15 + dc15 - fc15;\nol15 = ((1 + 1.60839599*kk)*el15 + (1 - 1.60839599*kk)*xl15)*iv - hsa*yl15;\nxl15 = el15;\nyl15 = ol15;\norr15 = ((1 + 0.14649631*kk)*er15 + (1 - 0.14649631*kk)*xr15)*iv - hsa*yr15;\nxr15 = er15;\nyr15 = orr15;\naccl = accl + ol15;\naccr = accr + orr15;\n\n// virtual speaker 16: (0.000, -0.707, 0.707)\nsp16 = 0.038095238*in1 - 0.069575329*in2 + 0.069575329*in3 - 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 + 0.022658345*in10 - 0.052653235*in12 - 0.014330395*in13 - 0.055501383*in15;\nls16 = lps16 + (sp16 - lps16)*cs;\nlps16 = ls16;\nse16 = sp16 + 0.225711745*(sp16 - ls16);\ndl16 = sd16.read(0.000455459*samplerate + 1);\ndr16 = sd16.read(0.000074718*samplerate + 1);\ndc16 = sd16.read(tc);\nsd16.write(se16);\nfl16 = lfl16 + (dl16 - lfl16)*cx;\nlfl16 = fl16;\nfr16 = lfr16 + (dr16 - lfr16)*cx;\nlfr16 = fr16;\nfc16 = lfc16 + (dc16 - lfc16)*cx;\nlfc16 = fc16;\nel16 = fl16 + dc16 - fc16;\ner16 = fr16 + dc16 - fc16;\nol16 = ((1 + 0.14649631*kk)*el16 + (1 - 0.14649631*kk)*xl16)*iv - hsa*yl16;\nxl16 = el16;\nyl16 = ol16;\norr16 = ((1 + 1.60839599*kk)*er16 + (1 - 1.60839599*kk)*xr16)*iv - hsa*yr16;\nxr16 = er16;\nyr16 = orr16;\naccl = accl + ol16;\naccr = accr + orr16;\n\n// virtual speaker 17: (0.000, -0.707, -0.707)\nsp17 = 0.038095238*in1 - 0.069575329*in2 - 0.069575329*in3 + 0.100929791*in6 + 0.029135921*in7 - 0.050464895*in9 + 0.022658345*in10 - 0.052653235*in12 + 0.014330395*in13 + 0.055501383*in15;\nls17 = lps17 + (sp17 - lps17)*cs;\nlps17 = ls17;\nse17 = sp17 - 0.184147493*(sp17 - ls17);\ndl17 = sd17.read(0.000455459*samplerate + 1);\ndr17 = sd17.read(0.000074718*samplerate + 1);\ndc17 = sd17.read(tc);\nsd17.write(se17);\nfl17 = lfl17 + (dl17 - lfl17)*cx;\nlfl17 = fl17;\nfr17 = lfr17 + (dr17 - lfr17)*cx;\nlfr17 = fr17;\nfc17 = lfc17 + (dc17 - lfc17)*cx;\nlfc17 = fc17;\nel17 = fl17 + dc17 - fc17;\ner17 = fr17 + dc17 - fc17;\nol17 = ((1 + 0.14649631*kk)*el17 + (1 - 0.14649631*kk)*xl17)*iv - hsa*yl17;\nxl17 = el17;\nyl17 = ol17;\norr17 = ((1 + 1.60839599*kk)*er17 + (1 - 1.60839599*kk)*xr17)*iv - hsa*yr17;\nxr17 = er17;\nyr17 = orr17;\naccl = accl + ol17;\naccr = accr + orr17;\n\n// virtual speaker 18: (0.577, 0.577, 0.577)\nsp18 = 0.032142857*in1 + 0.047931765*in2 + 0.047931765*in3 + 0.047931765*in4 + 0.056773007*in5 + 0.056773007*in6 + 0.056773007*in8 + 0.020813019*in10 + 0.050981275*in11 + 0.016121695*in12 - 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls18 = lps18 + (sp18 - lps18)*cs;\nlps18 = ls18;\nse18 = sp18 + 0.180779443*(sp18 - ls18);\ndl18 = sd18.read(0.000107819*samplerate + 1);\ndr18 = sd18.read(0.000412112*samplerate + 1);\ndc18 = sd18.read(tc);\nsd18.write(se18);\nfl18 = lfl18 + (dl18 - lfl18)*cx;\nlfl18 = fl18;\nfr18 = lfr18 + (dr18 - lfr18)*cx;\nlfr18 = fr18;\nfc18 = lfc18 + (dc18 - lfc18)*cx;\nlfc18 = fc18;\nel18 = fl18 + dc18 - fc18;\ner18 = fr18 + dc18 - fc18;\nol18 = ((1 + 1.441199565*kk)*el18 + (1 - 1.441199565*kk)*xl18)*iv - hsa*yl18;\nxl18 = el18;\nyl18 = ol18;\norr18 = ((1 + 0.224658245*kk)*er18 + (1 - 0.224658245*kk)*xr18)*iv - hsa*yr18;\nxr18 = er18;\nyr18 = orr18;\naccl = accl + ol18;\naccr = accr + orr18;\n\n// virtual speaker 19: (0.577, 0.577, -0.577)\nsp19 = 0.032142857*in1 + 0.047931765*in2 - 0.047931765*in3 + 0.047931765*in4 + 0.056773007*in5 - 0.056773007*in6 - 0.056773007*in8 + 0.020813019*in10 - 0.050981275*in11 + 0.016121695*in12 + 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls19 = lps19 + (sp19 - lps19)*cs;\nlps19 = ls19;\nse19 = sp19 - 0.153101787*(sp19 - ls19);\ndl19 = sd19.read(0.000107819*samplerate + 1);\ndr19 = sd19.read(0.000412112*samplerate + 1);\ndc19 = sd19.read(tc);\nsd19.write(se19);\nfl19 = lfl19 + (dl19 - lfl19)*cx;\nlfl19 = fl19;\nfr19 = lfr19 + (dr19 - lfr19)*cx;\nlfr19 = fr19;\nfc19 = lfc19 + (dc19 - lfc19)*cx;\nlfc19 = fc19;\nel19 = fl19 + dc19 - fc19;\ner19 = fr19 + dc19 - fc19;\nol19 = ((1 + 1.441199565*kk)*el19 + (1 - 1.441199565*kk)*xl19)*iv - hsa*yl19;\nxl19 = el19;\nyl19 = ol19;\norr19 = ((1 + 0.224658245*kk)*er19 + (1 - 0.224658245*kk)*xr19)*iv - hsa*yr19;\nxr19 = er19;\nyr19 = orr19;\naccl = accl + ol19;\naccr = accr + orr19;\n\n// virtual speaker 20: (0.577, -0.577, 0.577)\nsp20 = 0.032142857*in1 - 0.047931765*in2 + 0.047931765*in3 + 0.047931765*in4 - 0.056773007*in5 - 0.056773007*in6 + 0.056773007*in8 - 0.020813019*in10 - 0.050981275*in11 - 0.016121695*in12 - 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls20 = lps20 + (sp20 - lps20)*cs;\nlps20 = ls20;\nse20 = sp20 + 0.180779443*(sp20 - ls20);\ndl20 = sd20.read(0.000412112*samplerate + 1);\ndr20 = sd20.read(0.000107819*samplerate + 1);\ndc20 = sd20.read(tc);\nsd20.write(se20);\nfl20 = lfl20 + (dl20 - lfl20)*cx;\nlfl20 = fl20;\nfr20 = lfr20 + (dr20 - lfr20)*cx;\nlfr20 = fr20;\nfc20 = lfc20 + (dc20 - lfc20)*cx;\nlfc20 = fc20;\nel20 = fl20 + dc20 - fc20;\ner20 = fr20 + dc20 - fc20;\nol20 = ((1 + 0.224658245*kk)*el20 + (1 - 0.224658245*kk)*xl20)*iv - hsa*yl20;\nxl20 = el20;\nyl20 = ol20;\norr20 = ((1 + 1.441199565*kk)*er20 + (1 - 1.441199565*kk)*xr20)*iv - hsa*yr20;\nxr20 = er20;\nyr20 = orr20;\naccl = accl + ol20;\naccr = accr + orr20;\n\n// virtual speaker 21: (0.577, -0.577, -0.577)\nsp21 = 0.032142857*in1 - 0.047931765*in2 - 0.047931765*in3 + 0.047931765*in4 - 0.056773007*in5 + 0.056773007*in6 - 0.056773007*in8 - 0.020813019*in10 + 0.050981275*in11 - 0.016121695*in12 + 0.026326617*in13 + 0.016121695*in14 - 0.020813019*in16;\nls21 = lps21 + (sp21 - lps21)*cs;\nlps21 = ls21;\nse21 = sp21 - 0.153101787*(sp21 - ls21);\ndl21 = sd21.read(0.000412112*samplerate + 1);\ndr21 = sd21.read(0.000107819*samplerate + 1);\ndc21 = sd21.read(tc);\nsd21.write(se21);\nfl21 = lfl21 + (dl21 - lfl21)*cx;\nlfl21 = fl21;\nfr21 = lfr21 + (dr21 - lfr21)*cx;\nlfr21 = fr21;\nfc21 = lfc21 + (dc21 - lfc21)*cx;\nlfc21 = fc21;\nel21 = fl21 + dc21 - fc21;\ner21 = fr21 + dc21 - fc21;\nol21 = ((1 + 0.224658245*kk)*el21 + (1 - 0.224658245*kk)*xl21)*iv - hsa*yl21;\nxl21 = el21;\nyl21 = ol21;\norr21 = ((1 + 1.441199565*kk)*er21 + (1 - 1.441199565*kk)*xr21)*iv - hsa*yr21;\nxr21 = er21;\nyr21 = orr21;\naccl = accl + ol21;\naccr = accr + orr21;\n\n// virtual speaker 22: (-0.577, 0.577, 0.577)\nsp22 = 0.032142857*in1 + 0.047931765*in2 + 0.047931765*in3 - 0.047931765*in4 - 0.056773007*in5 + 0.056773007*in6 - 0.056773007*in8 + 0.020813019*in10 - 0.050981275*in11 + 0.016121695*in12 - 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls22 = lps22 + (sp22 - lps22)*cs;\nlps22 = ls22;\nse22 = sp22 - 0.094895488*(sp22 - ls22);\ndl22 = sd22.read(0.000107819*samplerate + 1);\ndr22 = sd22.read(0.000412112*samplerate + 1);\ndc22 = sd22.read(tc);\nsd22.write(se22);\nfl22 = lfl22 + (dl22 - lfl22)*cx;\nlfl22 = fl22;\nfr22 = lfr22 + (dr22 - lfr22)*cx;\nlfr22 = fr22;\nfc22 = lfc22 + (dc22 - lfc22)*cx;\nlfc22 = fc22;\nel22 = fl22 + dc22 - fc22;\ner22 = fr22 + dc22 - fc22;\nol22 = ((1 + 1.441199565*kk)*el22 + (1 - 1.441199565*kk)*xl22)*iv - hsa*yl22;\nxl22 = el22;\nyl22 = ol22;\norr22 = ((1 + 0.224658245*kk)*er22 + (1 - 0.224658245*kk)*xr22)*iv - hsa*yr22;\nxr22 = er22;\nyr22 = orr22;\naccl = accl + ol22;\naccr = accr + orr22;\n\n// virtual speaker 23: (-0.577, 0.577, -0.577)\nsp23 = 0.032142857*in1 + 0.047931765*in2 - 0.047931765*in3 - 0.047931765*in4 - 0.056773007*in5 - 0.056773007*in6 + 0.056773007*in8 + 0.020813019*in10 + 0.050981275*in11 + 0.016121695*in12 + 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls23 = lps23 + (sp23 - lps23)*cs;\nlps23 = ls23;\nse23 = sp23 - 0.350825933*(sp23 - ls23);\ndl23 = sd23.read(0.000107819*samplerate + 1);\ndr23 = sd23.read(0.000412112*samplerate + 1);\ndc23 = sd23.read(tc);\nsd23.write(se23);\nfl23 = lfl23 + (dl23 - lfl23)*cx;\nlfl23 = fl23;\nfr23 = lfr23 + (dr23 - lfr23)*cx;\nlfr23 = fr23;\nfc23 = lfc23 + (dc23 - lfc23)*cx;\nlfc23 = fc23;\nel23 = fl23 + dc23 - fc23;\ner23 = fr23 + dc23 - fc23;\nol23 = ((1 + 1.441199565*kk)*el23 + (1 - 1.441199565*kk)*xl23)*iv - hsa*yl23;\nxl23 = el23;\nyl23 = ol23;\norr23 = ((1 + 0.224658245*kk)*er23 + (1 - 0.224658245*kk)*xr23)*iv - hsa*yr23;\nxr23 = er23;\nyr23 = orr23;\naccl = accl + ol23;\naccr = accr + orr23;\n\n// virtual speaker 24: (-0.577, -0.577, 0.577)\nsp24 = 0.032142857*in1 - 0.047931765*in2 + 0.047931765*in3 - 0.047931765*in4 + 0.056773007*in5 - 0.056773007*in6 - 0.056773007*in8 - 0.020813019*in10 + 0.050981275*in11 - 0.016121695*in12 - 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls24 = lps24 + (sp24 - lps24)*cs;\nlps24 = ls24;\nse24 = sp24 - 0.094895488*(sp24 - ls24);\ndl24 = sd24.read(0.000412112*samplerate + 1);\ndr24 = sd24.read(0.000107819*samplerate + 1);\ndc24 = sd24.read(tc);\nsd24.write(se24);\nfl24 = lfl24 + (dl24 - lfl24)*cx;\nlfl24 = fl24;\nfr24 = lfr24 + (dr24 - lfr24)*cx;\nlfr24 = fr24;\nfc24 = lfc24 + (dc24 - lfc24)*cx;\nlfc24 = fc24;\nel24 = fl24 + dc24 - fc24;\ner24 = fr24 + dc24 - fc24;\nol24 = ((1 + 0.224658245*kk)*el24 + (1 - 0.224658245*kk)*xl24)*iv - hsa*yl24;\nxl24 = el24;\nyl24 = ol24;\norr24 = ((1 + 1.441199565*kk)*er24 + (1 - 1.441199565*kk)*xr24)*iv - hsa*yr24;\nxr24 = er24;\nyr24 = orr24;\naccl = accl + ol24;\naccr = accr + orr24;\n\n// virtual speaker 25: (-0.577, -0.577, -0.577)\nsp25 = 0.032142857*in1 - 0.047931765*in2 - 0.047931765*in3 - 0.047931765*in4 + 0.056773007*in5 + 0.056773007*in6 + 0.056773007*in8 - 0.020813019*in10 - 0.050981275*in11 - 0.016121695*in12 + 0.026326617*in13 - 0.016121695*in14 + 0.020813019*in16;\nls25 = lps25 + (sp25 - lps25)*cs;\nlps25 = ls25;\nse25 = sp25 - 0.350825933*(sp25 - ls25);\ndl25 = sd25.read(0.000412112*samplerate + 1);\ndr25 = sd25.read(0.000107819*samplerate + 1);\ndc25 = sd25.read(tc);\nsd25.write(se25);\nfl25 = lfl25 + (dl25 - lfl25)*cx;\nlfl25 = fl25;\nfr25 = lfr25 + (dr25 - lfr25)*cx;\nlfr25 = fr25;\nfc25 = lfc25 + (dc25 - lfc25)*cx;\nlfc25 = fc25;\nel25 = fl25 + dc25 - fc25;\ner25 = fr25 + dc25 - fc25;\nol25 = ((1 + 0.224658245*kk)*el25 + (1 - 0.224658245*kk)*xl25)*iv - hsa*yl25;\nxl25 = el25;\nyl25 = ol25;\norr25 = ((1 + 1.441199565*kk)*er25 + (1 - 1.441199565*kk)*xr25)*iv - hsa*yr25;\nxr25 = er25;\nyr25 = orr25;\naccl = accl + ol25;\naccr = accr + orr25;\n\nout1 = accl;\nout2 = accr;\n",
                                    "fontface": 0,
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0,
                                    "id": "obj-17",
                                    "maxclass": "codebox",
                                    "numinlets": 16,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 20.0, 70.0, 900.0, 600.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 20.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 80.0, 700.0, 45.0, 22.0 ],
                                    "text": "out 2"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 9 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 10 ],
                                    "source": [ "obj-11", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 11 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 12 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 13 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 14 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 15 ],
                                    "source": [ "obj-16", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-17", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 1 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 2 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 3 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 4 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 5 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 6 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 7 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 8 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 397.93548387096774, 1045.0, 242.06451612903226, 22.0 ],
                    "text": "gen~"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-61",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 160.0, 1040.0, 234.0, 31.0 ],
                    "text": "16-ch ambiX recording (decode later on\nany loudspeaker array, e.g. IEM Plug-in Suite)",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-62",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 660.0, 1047.0, 640.0, 20.0 ],
                    "text": "5 · BINAURAL DECODER  26-point Lebedev virtual array (max-rE) → spherical-head ITD + head shadow",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-63",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 740.0, 1080.0, 420.0, 20.0 ],
                    "text": "6 · OUTPUT  recordings are taken before the monitor volume",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-64",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 397.93548387096774, 1105.0, 90.0, 22.0 ],
                    "text": "clip~ -1. 1."
                }
            },
            {
                "box": {
                    "id": "obj-65",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 621.0, 1105.0, 90.0, 22.0 ],
                    "text": "clip~ -1. 1."
                }
            },
            {
                "box": {
                    "id": "obj-66",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 397.93548387096774, 1155.0, 242.06451612903226, 22.0 ],
                    "text": "sfrecord~ 2"
                }
            },
            {
                "box": {
                    "id": "obj-67",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 740.0, 1110.0, 79.0, 22.0 ],
                    "text": "r hoa.vol"
                }
            },
            {
                "box": {
                    "id": "obj-68",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 840.0, 1110.0, 90.0, 22.0 ],
                    "text": "loadmess 0.6"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.07, 0.08, 0.1, 1.0 ],
                    "elementcolor": [ 0.4, 0.45, 0.52, 1.0 ],
                    "floatoutput": 1,
                    "id": "obj-69",
                    "knobcolor": [ 0.33, 0.78, 0.72, 1.0 ],
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "orientation": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 740.0, 1140.0, 140.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 738.0, 128.0, 196.0, 16.0 ],
                    "size": 1.0
                }
            },
            {
                "box": {
                    "id": "obj-70",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 740.0, 1170.0, 90.0, 22.0 ],
                    "text": "expr $f1*$f1"
                }
            },
            {
                "box": {
                    "id": "obj-71",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 740.0, 1200.0, 51.0, 22.0 ],
                    "text": "$1 40"
                }
            },
            {
                "box": {
                    "id": "obj-72",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 740.0, 1230.0, 50.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "obj-73",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 160.0, 1275.0, 50.0, 22.0 ],
                    "text": "*~ 0."
                }
            },
            {
                "box": {
                    "id": "obj-74",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 700.0, 1275.0, 50.0, 22.0 ],
                    "text": "*~ 0."
                }
            },
            {
                "box": {
                    "id": "obj-75",
                    "maxclass": "ezdac~",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patching_rect": [ 400.0, 1325.0, 45.0, 45.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 96.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-76",
                    "maxclass": "meter~",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 300.0, 1325.0, 12.0, 60.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 958.0, 92.0, 12.0, 64.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-77",
                    "maxclass": "meter~",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "patching_rect": [ 540.0, 1325.0, 12.0, 60.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 972.0, 92.0, 12.0, 64.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-78",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 860.0, 79.0, 22.0 ],
                    "text": "r hoa.rec"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.07, 0.08, 0.1, 1.0 ],
                    "checkedcolor": [ 0.95, 0.3, 0.3, 1.0 ],
                    "id": "obj-79",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 20.0, 895.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 500.0, 26.0, 26.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-80",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 20.0, 960.0, 114.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "recorder.js",
                        "parameter_enable": 0
                    },
                    "text": "js recorder.js"
                }
            },
            {
                "box": {
                    "id": "obj-81",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 20.0, 1010.0, 79.0, 22.0 ],
                    "text": "s hoa.view"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-82",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 100.0, 200.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 70.0, 200.0, 20.0 ],
                    "text": "1  LISTEN",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.5,
                    "id": "obj-83",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 145.0, 200.0, 32.0 ],
                    "presentation": 1,
                    "presentation_linecount": 2,
                    "presentation_rect": [ 738.0, 90.0, 150.0, 32.0 ],
                    "text": "Click to turn audio on.\nUse headphones (binaural).",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.5,
                    "id": "obj-84",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 190.0, 200.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 738.0, 146.0, 200.0, 18.0 ],
                    "text": "monitor volume",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-85",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 235.0, 200.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 190.0, 200.0, 20.0 ],
                    "text": "2  CONDUCT",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-86",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 280.0, 300.0, 31.0 ],
                    "presentation": 1,
                    "presentation_linecount": 2,
                    "presentation_rect": [ 684.0, 246.0, 287.0, 31.0 ],
                    "text": "Simulated IMUs (baton, left wrist, torso) send OSC\nto port 8000 — the same messages the ESP32 will send.",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-87",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 325.0, 200.0, 31.0 ],
                    "presentation": 1,
                    "presentation_linecount": 2,
                    "presentation_rect": [ 824.0, 294.0, 139.0, 31.0 ],
                    "text": "With real sensors: face the\naudience side, press once.",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-88",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 370.0, 200.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 350.0, 220.0, 20.0 ],
                    "text": "3  PLAY IT YOURSELF",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.5,
                    "id": "obj-89",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 415.0, 320.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 371.0, 304.0, 19.0 ],
                    "text": "Drag in the circle = left hand.   SPACE = baton beat.",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-90",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 460.0, 80.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 394.0, 80.0, 19.0 ],
                    "text": "width",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-91",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 505.0, 80.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 416.0, 80.0, 19.0 ],
                    "text": "reverb",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "obj-92",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 550.0, 80.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 438.0, 84.0, 19.0 ],
                    "text": "beat energy",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 12.0,
                    "id": "obj-93",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 595.0, 200.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 684.0, 480.0, 200.0, 20.0 ],
                    "text": "4  RECORD",
                    "textcolor": [ 0.33, 0.78, 0.72, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 11.5,
                    "id": "obj-94",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 640.0, 300.0, 19.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 718.0, 503.0, 270.0, 19.0 ],
                    "text": "binaural WAV + 16-ch ambiX  →  recordings/",
                    "textcolor": [ 0.93, 0.95, 0.97, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.5,
                    "id": "obj-95",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1900.0, 685.0, 900.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 16.0, 546.0, 978.0, 18.0 ],
                    "text": "OSC in:  /conductor/right/acc   /conductor/right/gyro   /conductor/left/euler   /conductor/torso/euler   ·   HOA: ambiX O3 → 26 virtual speakers → spherical-head binaural (ITD + head shadow)",
                    "textcolor": [ 0.62, 0.67, 0.74, 1.0 ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-23", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-24", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-28", 0 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-35", 0 ],
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-36", 0 ],
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "source": [ "obj-34", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-38", 0 ],
                    "source": [ "obj-35", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-39", 0 ],
                    "source": [ "obj-36", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-40", 0 ],
                    "source": [ "obj-37", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-38", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-39", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-43", 0 ],
                    "source": [ "obj-42", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-44", 0 ],
                    "source": [ "obj-43", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-46", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-48", 0 ],
                    "source": [ "obj-47", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 0 ],
                    "source": [ "obj-47", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "midpoints": [ 556.8333333333333, 875.0, 169.5, 875.0 ],
                    "source": [ "obj-47", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 0 ],
                    "midpoints": [ 363.16666666666663, 712.0, 145.0, 712.0, 145.0, 935.0, 169.5, 935.0 ],
                    "source": [ "obj-47", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-52", 0 ],
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "source": [ "obj-52", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-54", 0 ],
                    "source": [ "obj-52", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "source": [ "obj-53", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 3 ],
                    "source": [ "obj-55", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 2 ],
                    "source": [ "obj-55", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 1 ],
                    "source": [ "obj-55", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-58", 0 ],
                    "source": [ "obj-55", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 15 ],
                    "source": [ "obj-58", 15 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 14 ],
                    "source": [ "obj-58", 14 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 13 ],
                    "source": [ "obj-58", 13 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 12 ],
                    "source": [ "obj-58", 12 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 11 ],
                    "source": [ "obj-58", 11 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 10 ],
                    "source": [ "obj-58", 10 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 9 ],
                    "source": [ "obj-58", 9 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 8 ],
                    "source": [ "obj-58", 8 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 7 ],
                    "source": [ "obj-58", 7 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 6 ],
                    "source": [ "obj-58", 6 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 5 ],
                    "source": [ "obj-58", 5 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 4 ],
                    "source": [ "obj-58", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 3 ],
                    "source": [ "obj-58", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 2 ],
                    "source": [ "obj-58", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 1 ],
                    "source": [ "obj-58", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 0 ],
                    "source": [ "obj-58", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 15 ],
                    "source": [ "obj-58", 31 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 14 ],
                    "source": [ "obj-58", 30 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 13 ],
                    "source": [ "obj-58", 29 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 12 ],
                    "source": [ "obj-58", 28 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 11 ],
                    "source": [ "obj-58", 27 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 10 ],
                    "source": [ "obj-58", 26 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 9 ],
                    "source": [ "obj-58", 25 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 8 ],
                    "source": [ "obj-58", 24 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 7 ],
                    "source": [ "obj-58", 23 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 6 ],
                    "source": [ "obj-58", 22 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 5 ],
                    "source": [ "obj-58", 21 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 4 ],
                    "source": [ "obj-58", 20 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 3 ],
                    "source": [ "obj-58", 19 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 2 ],
                    "source": [ "obj-58", 18 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 1 ],
                    "source": [ "obj-58", 17 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-60", 0 ],
                    "source": [ "obj-58", 16 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-64", 0 ],
                    "source": [ "obj-60", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-65", 0 ],
                    "source": [ "obj-60", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-66", 0 ],
                    "order": 0,
                    "source": [ "obj-64", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-73", 0 ],
                    "order": 1,
                    "source": [ "obj-64", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-66", 1 ],
                    "order": 1,
                    "source": [ "obj-65", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-74", 0 ],
                    "order": 0,
                    "source": [ "obj-65", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-69", 0 ],
                    "source": [ "obj-67", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-69", 0 ],
                    "source": [ "obj-68", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-70", 0 ],
                    "source": [ "obj-69", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-71", 0 ],
                    "source": [ "obj-70", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-72", 0 ],
                    "source": [ "obj-71", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-73", 1 ],
                    "order": 1,
                    "source": [ "obj-72", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-74", 1 ],
                    "order": 0,
                    "source": [ "obj-72", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-75", 0 ],
                    "order": 0,
                    "source": [ "obj-73", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-76", 0 ],
                    "order": 1,
                    "source": [ "obj-73", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-75", 1 ],
                    "order": 1,
                    "source": [ "obj-74", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-77", 0 ],
                    "order": 0,
                    "source": [ "obj-74", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-79", 0 ],
                    "source": [ "obj-78", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-80", 0 ],
                    "source": [ "obj-79", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 0 ],
                    "source": [ "obj-80", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-66", 0 ],
                    "midpoints": [ 29.5, 990.0, 10.0, 990.0, 10.0, 1140.0, 407.43548387096774, 1140.0 ],
                    "source": [ "obj-80", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-81", 0 ],
                    "source": [ "obj-80", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-9", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "source": [ "obj-9", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-9", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-9", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-18", 0 ],
                    "source": [ "obj-9", 5 ]
                }
            }
        ],
        "autosave": 0,
        "bgcolor": [ 0.11, 0.12, 0.15, 1.0 ],
        "editing_bgcolor": [ 0.11, 0.12, 0.15, 1.0 ]
    }
}
//@ pragma UseQApplication
import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import Quickshell.Hyprland
import QtQuick.Layouts

// colors:
//  #41875a   dark bg  -- moss
//  #284a34   super dark moss
//  #14b478   light fg -- moss
//  #3e4887   medium fg --sapphire
//  fast color switch  %s/this/that/g 

Scope {
  Variants {
    model: Quickshell.screens.filter(screen => screen.name === "DP-1")

    PanelWindow {
      id: sidebarPanel

      required property var modelData
      property int offset_x: 0
      property int offset_y: 0

      screen: modelData

      anchors {
        top: true
        bottom: true
        right: true
      }

      implicitWidth: 44
      Layout.fillHeight: true
      color: "transparent"



      Rectangle {
        anchors.fill: parent
        color: "black"
        opacity: 0.5

      }
      Rectangle {
        anchors.fill: parent
        color: "#2e4a38"
        opacity: 0.3

        // this Rect fills the whole bar for color adjustments

      }

      Column {
        x: 4
        spacing: 2 
        anchors.top: parent.top
        
        Rectangle {
            width: 6
            height: 12
            color: "transparent"
          }

        Connections {
          target: Hyprland
          onRawEvent: {
            if (event.name === "workspace") {
              Hyprland.refreshWorkspaces()
              Hyprland.refreshMonitors()
            }
          }
        }

        Repeater {
          model: Hyprland.workspaces

          delegate: Item {
            width: 35
            height: 35
            property var ws: modelData
            visible: ws.id === 1 || ws.id === 3 || ws.id === 5 || ws.id === 7 || ws.id === 4 || ws.id === 2 || ws.id === 6 || ws.id === 8 


            Rectangle {
              id: wsButton
              width:  28
              height: 28
              radius: 6
              anchors.centerIn: parent
              scale: mouseArea.containsMouse ? 1.2 : (ws.focused ? 1.2 : (ws.active ? 1.2 : 1.0))
              Behavior on scale { NumberAnimation { duration: 150 } } 
              color: "black"
              opacity: ws.active ? 0.5 : 0.2
            }

            Text {
              anchors.centerIn: wsButton
              text: "⚷"
              rotation: ws.focused ? 0 : (ws.active ? 22 : 90)
              Behavior on rotation { NumberAnimation { duration: 50 } } 
              color: ws.active ? "#acf2cf" : "#41875a"
              font.pixelSize: ws.focused ? 24 : (ws.active ? 24 : 20)
              font.family: "GohuFont 14 Nerd Font Mono"
              font.bold: true
            }

            MouseArea {
              id: mouseArea
              anchors.fill: parent
              hoverEnabled: true
              onClicked: ws.activate()
            }
          }
        }

        Text {
          text: "󰌆   󰌆   󰌆   󰌆"
          font.pixelSize: 9
          opacity: 0.4
          x: -4
          color: "white"
        }

        ThemeSelector {
          x: 4
        }

      }  // column ends here

      ColumnLayout {
        anchors.bottom: parent.bottom
        x: 7
        spacing: 6

        SyncThings {
          id: syncer
        }

        Rectangle {
          width: 30
          height: 30
          radius: 15
          color: "black"
          opacity: 0.6

          Text {
            id: syncStatusText
            text: syncer.syncIcon
            y: -1
            x: 5
            font.pixelSize: 21
            font.bold: true
            color: "#41875a"
          }

          Timer {
            id: syncStarter
            interval: 2000
            repeat: false
            onTriggered: {
              syncer.syncIcon = " "
              syncer.syncNow()
              syncStatusText.x = 4.3
              syncStatusText.y = 1
              syncStatusText.font.pixelSize = 21
            }
          }

          Timer {
            id: syncIconRefresher
            interval: 30000
            repeat: false
            onTriggered: {
              syncStatusText.x = 5
              syncStatusText.y = -1 
              syncer.syncIcon = "󰘿"
            }
          }

          MouseArea {
            id: syncButton
            anchors.fill: parent
            onClicked: {
              syncer.syncIcon = ""
              syncStatusText.x = 9.5
              syncStatusText.y = 1.2
              syncStatusText.font.pixelSize = 17
              syncStarter.restart()
              syncIconRefresher.restart()
            }
          }
        }

        Rectangle {
          width: 6
          height: 10
          color: "transparent"
        }

        Text {
          text: "󰌆   󰌆   󰌆   󰌆"
          font.pixelSize: 9
          padding: -7
          opacity: 0.4
          color: "white"
        }

        Rectangle {
          width: 6
          height: 8
          color: "transparent"
        }

        Repeater {
          model: SystemTray.items

          delegate: Rectangle {
            id: trayIconRect
            width: 30
            height: 30
            radius: 6
            color: "transparent"

            Image {
              anchors.centerIn: parent
              width:  25
              height: 25
              source: modelData.icon
            }

            MouseArea {
              anchors.fill: parent
              acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton

              onPressed: (mouse) => {
                if (mouse.button === Qt.LeftButton) {
                  modelData.activate()
                } else if (mouse.button === Qt.RightButton) {
                  modelData.display(

                    sidebarPanel, 0, 2500

                  )
                } else if (mouse.button == Qt.MiddleButton) {
                  modelData.secondaryActivate() }
                }
              }  // mous area ends
            }
          }
          Rectangle {
            width: 6
            height: 8
            color: "transparent"
          }
        }
      }
    }
  }

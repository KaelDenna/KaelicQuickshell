import Quickshell
import Quickshell.Io 
import QtQuick
import QtQuick.Layouts

Scope {
  Variants {
    model: Quickshell.screens.filter(screen => screen.name === "HDMI-A-1")
    PanelWindow {

      required propertu var modelData
      screen: modelData
      anchors.top: true
      anchors.bottom: true
      anchors.left: true
      implicitWidth: Theme.panel_width
      color: Theme.Panel_bg

      RowLayout {
        ColumnBoundaries {}

        Rectangle {
          anchors.top: true
          anchors.bottom: true
          Layout.fillwidth: true

          // Main Column Below 🍄‍🟫

          Column {

            ClockModule {
            }

            Separator {}

            DateModule {
            }

            Separator {}

            WorkSpaceButtons {
            }

            Separator {}

            WindSays {
            }

            Separator {}

            VpnModule {
            }

            Separator {}

            VolumeModule {
            }

            Separator {}

            ThemeModule {
            }

            Separator {}

            CommandModule {
            }

            Separator {}

            NotificationCenter {
            }



          }
        }

        ColumnBoundaries {}
      }
    }
  }
}

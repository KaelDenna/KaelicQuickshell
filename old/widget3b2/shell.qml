import Quickshell
import QtQuick
import Quickshell.Hyprland
import QtQuick.Layouts

Scope {
  Variants {
    model: Quickshell.screens.filter(screen => screen.name === "HDMI-A-1")

    PanelWindow {


      required property var modelData
      screen: modelData

      anchors {
        top: true
        bottom: true
        left: true
      }

      implicitWidth: 162
      color: KaelTheme.theme_transparent

      Rectangle {
        anchors.fill: parent
        color: KaelTheme.theme_tint_overwrite
        opacity: 0.5
      }

      Rectangle {
        anchors.fill: parent
        color: KaelTheme.theme_tint
        opacity: 0.3
      }

      SystemClock {
        id: clockGetter
        precision: SystemClock.Minutes
      }

      function ordinalSuffix(day) {
        if (day >= 11 && day <= 13) return "th";
        switch (day % 10) {
          case 1: return "st";
          case 2: return "nd";
          case 3: return "rd";
          default: return "th";
        }
      }

      function formatDate(d) {
        const day = d.getDate();                                    
        const month = Qt.formatDate(d, "MMM"); 
        const year = d.getFullYear();
        return `${day}${ordinalSuffix(day)} ${month} ${year}`;
      }

      Column {
        id: columnOne
        anchors.horizontalCenter: parent.horizontalCenter
        y: 5
        spacing: 5

        Rectangle {
          id: timeRect
          width: 150
          height: 60
          color: KaelTheme.theme_bg
          anchors.horizontalCenter: parent.horizontalCenter
          radius: 8
          opacity:0.5
        }
        Text {
          id: clockText
          font.pixelSize: 40
          font.family: "BigBlueTerm437 Nerd Font"
          font.bold: true
          color: KaelTheme.theme_font_medium
          anchors.horizontalCenter: parent.horizontalCenter
          y: 12
          text: Qt.formatTime(clockGetter.date, "HH:mm")
        }
        Text {
          id: separatorOne
          height: 20
          anchors.top: parent
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: timeRect.height + 2
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

        Rectangle {
          id: dateRect
          width: 152
          anchors.horizontalCenter: parent.horizontalCenter
          y: timeRect.height + separatorOne.height
          height: 40
          color: KaelTheme.theme_bg
          radius: 8
          opacity: 0.5
        }

        Text {
          id: dateText
          font.pixelSize: 28
          font.family: "Kingthings Petrock Light"
          font.bold: false
          color: KaelTheme.theme_font_medium
          anchors.centerIn: dateRect
          text: formatDate(clockGetter.date)
        }

        Text {
          id: separatorTwo
          height: 22
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: timeRect.height + dateRect.height + separatorOne.height + 1
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

        Row {
          Connections {
            target: Hyprland
            onRawEvent: {
              if (event.name === "workspace") {
                Hyprland.refreshWorkspaces()
                Hyprland.refreshMonitors()
              }
            }
          }
          spacing: 3 
          anchors.horizontalCenter: parent.horizontalCenter
          y: timeRect.height + dateRect.height + separatorOne.height + separatorTwo.height - 8
          id: rowOne

          Repeater {
            model: Hyprland.workspaces
            delegate: Item {
              width: 35
              height: 35
              property var ws: modelData

              visible: ws.id === 9 || ws.id === 10 || ws.id === 11 || ws.id === 12

              Rectangle {
                id: wsButton
                width:  28
                height: 28
                radius: 6
                anchors.centerIn: parent
                scale: mouseArea.containsMouse ? 1.2 : (ws.focused ? 1.2 : (ws.active ? 1.2 : 1.1))
                Behavior on scale { NumberAnimation { duration: 150 } } 
                color: KaelTheme.theme_bg
                // opacity: ws.focused ? 0.3 : (ws.active ? 0.6 : 0.3)
                opacity: ws.active ? 0.5 : 0.2
              }

              Text {
                anchors.centerIn: wsButton
                text: "⚷"
                rotation: ws.focused ? 0 : (ws.active ? 22 : 90)
                Behavior on rotation { NumberAnimation { duration: 50 } } 
                color: ws.active ? KaelTheme.theme_font_bright : KaelTheme.theme_fg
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
        }
      }
    Column {
      anchors.horizontalCenter: parent.horizontalCenter
      y: 200
        Text {
          anchors.top: parent
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: -25
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

        Rectangle {
          anchors.horizontalCenter: parent.horizontalCenter
          height: 116
          width: 152
          color: KaelTheme.theme_bg
          opacity: 0.4
          y: -8
          radius: 11
        }

        WindBlownLeaf {
          id: callTheWind
        }

        Rectangle {  //  the button
          id: windRect
          height: 50
          y: elodin.height + 1 
          width: 68
          color: KaelTheme.theme_transparent
          radius: 8
          x: 2.5 

          MouseArea {
            id: windCurious
            anchors.fill: parent
            onClicked: {
              callTheWind.learnToListen()
            }
          }
          opacity:0.7

          Text {
            text: ""
            y: -9
            color: KaelTheme.theme_font_dull
            padding: 6
            font.pixelSize: windCurious.containsMouse ? 42 : 44
            Behavior on font.pixelSize { NumberAnimation { duration: 30 } } 

          }
        }

        Rectangle {  //  the button
          id: moonRect
          height: 50
          y: elodin.height + 1 
          width: 68
          color: KaelTheme.theme_transparent
          radius: 8
          x: -70.8 

          MouseArea {
            id: moonCurious
            anchors.fill: parent
            onClicked: {
              callTheWind.learnToSee()
            }
          }
          opacity:0.7

          Text {
            text: ""
            color: KaelTheme.theme_font_dull
            padding: 17
            y: -22
            font.pixelSize: moonCurious.containsMouse ? 43 : 45
            Behavior on font.pixelSize { NumberAnimation { duration: 30 } } 

          }
        }
            

        Rectangle {
          id: elodin
          y: -4
          height: 50
          width: 144
          color: KaelTheme.theme_fg
          opacity: 0.3   // --the output box
          radius: 8
          anchors.horizontalCenter: parent.horizontalCenter
        }

        RowLayout {
          anchors.centerIn: elodin
          height: 50
          width: 158
          id: theHouseOfTheWind
          spacing: 1

          Rectangle {
            Layout.minimumWidth: 8 
            Layout.maximumWidth: 60
            Layout.preferredWidth: 50
            Layout.fillWidth: true
            height: 20
            color: KaelTheme.theme_transparent
          }

          Text {
            id: jaxBoyo
            text: callTheWind.jaxSays
            color: KaelTheme.theme_font_contrast
            font.pixelSize: 32
          }

          Rectangle {
            Layout.minimumWidth: 1 
            Layout.maximumWidth: 60
            Layout.preferredWidth: 50
            Layout.fillWidth: true
            height: 20
            color: KaelTheme.theme_transparent
          }

          Text {
            id: wordCell
            text: callTheWind.windSays 
            Layout.minimumWidth: 5
            Layout.maximumWidth: 95
            height: 30
            wrapMode: Text.Wrap
            color: KaelTheme.theme_font_contrast
            font.pixelSize: 16 
            font.bold: true
          }

          Rectangle {
            Layout.minimumWidth: 6 
            Layout.maximumWidth: 60
            Layout.preferredWidth: 50
            Layout.fillWidth: true
            height: 20
            color: KaelTheme.theme_transparent
          }

          Rectangle {
            Layout.minimumWidth: 1 
            Layout.maximumWidth: 60
            Layout.preferredWidth: 50
            Layout.fillWidth: true
            height: 20
            color: KaelTheme.theme_transparent
          }

          Rectangle {
            Layout.minimumWidth: 1 
            Layout.maximumWidth: 60
            Layout.preferredWidth: 50
            Layout.fillWidth: true
            height: 20
            color: KaelTheme.theme_transparent
          }

        }

        Text {
          anchors.top: parent
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: 110
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

        VpnMonitor {
          anchors.horizontalCenter: parent.horizontalCenter
        y: 128
      }

        Text {
          anchors.top: parent
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: 180
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

        AudioSliders {
          y: 191
          opacity: 0.8
        }
      

        Text {
          anchors.top: parent
          anchors.horizontalCenter: parent.horizontalCenter
          text: "   󰌆      󰌆      󰌆      󰌆      󰌆      󰌆        󰌆      󰌆      󰌆      󰌆" 
          y: 249
          color: KaelTheme.theme_font_contrast
          opacity: 0.4
        }

      } 
      // Column ends here

    }
  }
}

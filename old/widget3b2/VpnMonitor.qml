import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

Item {
  id: root
  width: adapterRow.width
  height: adapterRow.height

  property var adapterList: [1,2,3,4]

  Process {
    id: vpnProc
    command: ["/home/kael/.config/Wind/vpntester.sh"] 

    stdout: StdioCollector {
      onStreamFinished: {
        try {
          root.adapterList = JSON.parse(text)
        } catch (e) {
          console.log("JSON Parse error:", e)
        }
      }
    }
  }

  Timer {
    interval: 1090
    running: true
    repeat: true
    triggeredOnStart: true
    onTriggered: vpnProc.running = true
  }

  RowLayout {
    id: adapterRow
    spacing: 5
    width: 150

    Repeater {
      model: root.adapterList

      delegate: Rectangle {
       // width: 34
       height: 51
        Layout.minimumWidth: 20
        Layout.maximumWidth: 50
        Layout.preferredWidth: 50
        Layout.fillWidth: true
        radius: 8

        color: {
          if (modelData.state === "connected") return KaelTheme.theme_tint // Green
          if (modelData.state === "connecting") return KaelTheme.theme_bg // purp
          return KaelTheme.theme_bg // Dark Grey for disconnected
        }

        opacity: modelData.state === "connected" ? 0.7 : 0.24

        Text {
          id: digitTester
          property bool isFourDigits: modelData.speed  >=1000
          anchors.horizontalCenter: parent.horizontalCenter
          y: isFourDigits ? 3.4 : 5
          text: isFourDigits ? (modelData.speed / 1024).toFixed(1) : modelData.speed
          color: isFourDigits ? KaelTheme.theme_font_bright : KaelTheme.theme_font_contrast
          font.bold: true
          font.pixelSize: isFourDigits ? 14 : 14
          font.family: "JetBrains Mono" }
          Text {
            anchors.horizontalCenter: parent.horizontalCenter
            y: 26
            text: modelData.name === "USB" ? "" : (modelData.name === "Ethernet" ? "" : (modelData.name === "Kael" ? "󰌆" : (modelData.name === "wifi" ? "" : "🤔")))
            font.pixelSize: 16
            font.family: "JetBrains Mono"
            color: digitTester.isFourDigits ? KaelTheme.theme_font_bright : KaelTheme.theme_font_dull
          }

        MouseArea {
          anchors.fill: parent
          onClicked: console.log(modelData.name + ": " + modelData.state)
        }
      }
    }
  }
}

import QtQuick
import QtQuick.Layouts 
import QtQuick.Controls 
import Quickshell
import Quickshell.Io 
import QtQuick.Controls.Material

Column {
  id: root
  spacing: -20
  width: 152
  x: -76

  property var sinkModel: []

  Process {
    id: fetchProc
    command: ["/home/kael/.config/Wind/get_audio_sinks.sh"]

    stdout: StdioCollector {
      onStreamFinished: {
        try {
          sinkModel = JSON.parse(text.trim())
        } catch (e) {
          console.log("Audio JSON parse error:", e, "raw:", text)
          sinkModel = []
        }
      }
    }
  }

  Timer {
    id: refreshBoyo
    interval: 300
    repeat: true
    running: true
    triggeredOnStart: true
    onTriggered: fetchProc.running = true
  }

  Repeater {
    id:callumnsDad
    model: sinkModel

    ColumnLayout {
      id:callumn
      height: 46
      width: 150

      Slider {
        id: sliderAmount
        width: parent.width
        Layout.fillWidth: true
        from: 0.0
        to: 1
        stepSize: 0.01
        value: modelData.volume

        background: Rectangle {
          radius: 20
          id: sliderRect
          height: callumn.height / 2.3
          color: KaelTheme.theme_volume_bg

          Rectangle {
            height: sliderRect.height
            width: ((sliderAmount.width * sliderAmount.value)*0.88) + 20
            radius: 20
            color: KaelTheme.theme_volume_fg
          }
        }

        handle.visible: false
        
        onPressedChanged: {
          if (pressed) { refreshBoyo.running = false }
          else { refreshBoyo.running = true }
        }

        onMoved : setVolume(modelData.id, value)
      }

    }
  }

  function setVolume(id, vol) {
    var proc = Qt.createQmlObject('
    import Quickshell.Io;
    Process { running: false }
    ', root);
    proc.command = ["wpctl", "set-volume", String(id), String(vol.toFixed(2))];
    proc.running = true
  }
}

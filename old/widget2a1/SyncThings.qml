import Quickshell
import Quickshell.Io 
import QtQuick

Item {
  id: root
  property string syncIcon: "󰘿"

  Process {
    id: rSync
    running: false
    command: ["/home/kael/.config/Wind/syncthingsplease.sh"]
    stdout: StdioCollector {
      onStreamFinished: {
      root.syncIcon = text.trim()
      runStopper.restart()
    }
       
    }
  }

  Timer {
    id: runStopper
    interval: 19000
    repeat: false 
    onTriggered: {
      rSync.running = false 
    }
  }

  function syncNow() {
    rSync.running = true
  }
}


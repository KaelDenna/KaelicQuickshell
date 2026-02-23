import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  property string windSays: "this is quite lovely!"
  property string jaxSays: "🍎"

  Process {
    id: jurgen
    running: false
    command: ["/home/kael/.config/Wind/windblownleaf.sh"]
    stdout: StdioCollector {
      onStreamFinished: 
      root.windSays = text.trim()

    }
  }

  function learnToListen() {
    jurgen.running = true
      root.jaxSays = " 🌞"
  }

  function learnToSee() {
    root.windSays = moonPhase()
  }

  function moonPhase() {

    const cycle = 29.530588853
    const epoch = new Date(2026, 0, 18)
    const now = new Date()
    const days = (now - epoch) / 86400000

    const phaseIndex =
    Math.floor((days % cycle) / (cycle / 8))

    const icons = [
            " 🌑"," 🌒"," 🌓"," 🌔",
            " 🌕"," 🌖"," 🌗"," 🌘"
        ]

        const names = [
            "New Moon",
            "Waxing Crescent",
            "First Quarter",
            "Waxing Gibbous",
            "Full Moon",
            "Waning Gibbous",
            "Last Quarter",
            "Waning Crescent"
        ]

        root.jaxSays  = icons[phaseIndex]
        root.windSays = names[phaseIndex]
  }
}


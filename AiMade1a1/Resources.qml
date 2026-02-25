import QtQuick
import Quickshell

Frame {

    Column {
        anchors.centerIn: parent
        spacing: 6

        Text {
            text: "CPU  " + cpuUsage + "%"
            font.pixelSize: Theme.resource_font_size
            color: Theme.cpu_color
        }

        Text {
            text: "RAM  " + memoryUsage + "%"
            font.pixelSize: Theme.resource_font_size
            color: Theme.memory_color
        }

        Text {
            text: "VRAM " + vramFree + "MB"
            font.pixelSize: Theme.resource_font_size
            color: Theme.vram_color
        }
    }

    property int cpuUsage: 0
    property int memoryUsage: 0
    property string vramFree: "0"

    Timer {
        interval: 2000
        running: true
        repeat: true
        onTriggered: {
            cpuUsage = Sys.readCpu()
            memoryUsage = Sys.readMemory()
            vramFree = Sys.readVram()
        }
    }
}

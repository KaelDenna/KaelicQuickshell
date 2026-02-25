import QtQuick
import Quickshell

ShellRoot {

    PanelWindow {
        id: leftBar
        screen: "HDMI-A-1"
        anchors.left: parent.left
        width: Theme.left_bar_width
        color: "transparent"

        LeftBar {}
    }

    PanelWindow {
        id: rightBar
        screen: "DP-1"
        anchors.right: parent.right
        width: Theme.right_bar_width
        color: "transparent"

        RightBar {}
    }

    PopupPlatform {}

    MonitorBorder { screen: "HDMI-A-1" }
    MonitorBorder { screen: "DP-1" }
}

import QtQuick
import Quickshell

PanelWindow {

    visible: PopupManager.visible
    screen: PopupManager.targetScreen

    width: Theme.popup_width
    height: Theme.popup_height

    anchors.centerIn: parent

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        radius: Theme.popup_radius
        color: Theme.popup_bg
        opacity: Theme.popup_opacity
    }

    Row {
        anchors.fill: parent
        anchors.margins: Theme.popup_padding
        spacing: Theme.popup_column_spacing

        // LEFT COLUMN
        Column {
            width: parent.width * 0.6
            spacing: 20

            AppLauncher {}
            ThemeSelector {}
            SystemTray {}
        }

        // RIGHT COLUMN
        Column {
            width: parent.width * 0.4
            spacing: 12

            Notifications { limit: 5 }
        }
    }
}

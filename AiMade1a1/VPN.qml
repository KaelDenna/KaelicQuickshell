import QtQuick
import Quickshell

Frame {

    property string activeNode: ""

    Row {
        anchors.centerIn: parent
        spacing: 12

        vpnButton("denver", "Denver")
        vpnButton("atlanta", "Atlanta")
        vpnButton("closest", "Closest")
    }

    function vpnButton(key, label) {
        return Qt.createQmlObject(`
            import QtQuick
            Rectangle {
                width: 80; height: 28
                radius: 6
                color: "${Theme.inner_color}"
                opacity: activeNode === "${key}" ? 1.0 : ${Theme.vpn_inactive_opacity}

                Text {
                    anchors.centerIn: parent
                    text: "${label}"
                    font.pixelSize: ${Theme.vpn_font_size}
                    color: "${Theme.global_text_color}"
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        activeNode = "${key}"
                        Sys.exec("speedify_cli connect us ${key}")
                    }
                }
            }
        `, parent)
    }
}

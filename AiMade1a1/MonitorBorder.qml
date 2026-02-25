import QtQuick
import QtQuick.Effects
import Quickshell

PanelWindow {
    id: root
    required property string screen

    screen: screen
    anchors.fill: parent
    color: "transparent"
    z: -50

    // Fullscreen blur of entire monitor
    MultiEffect {
        anchors.fill: parent
        source: ShaderEffectSource {
            sourceItem: null
            live: true
        }

        blurEnabled: true
        blur: Theme.blur_radius
    }

    // Outer tint layer
    Rectangle {
        anchors.fill: parent
        color: Theme.border_outer_tint_color
        opacity: Theme.border_outer_tint_opacity
    }

    // Clear center cutout
    Rectangle {
        width: parent.width - Theme.border_cutout_margin * 2
        height: parent.height - Theme.border_cutout_margin * 2
        anchors.centerIn: parent
        radius: Theme.border_cutout_radius
        color: "transparent"

        layer.enabled: true
        layer.smooth: true
        layer.effect: OpacityMask {
            maskSource: Rectangle {
                width: parent.width
                height: parent.height
                radius: Theme.border_cutout_radius
                color: "black"
            }
        }
    }
}

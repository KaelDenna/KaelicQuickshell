import QtQuick

Item {
    width: Theme.widget_outer_width
    height: Theme.widget_outer_height

    Rectangle {
        anchors.fill: parent
        radius: Theme.outer_radius
        color: Theme.outer_color
        opacity: Theme.outer_opacity
    }

    Rectangle {
        width: Theme.widget_inner_width
        height: Theme.widget_inner_height
        anchors.centerIn: parent
        radius: Theme.inner_radius
        color: Theme.inner_color
        opacity: Theme.inner_opacity
    }

    default property alias content: inner.data
}

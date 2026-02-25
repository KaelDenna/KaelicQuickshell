pragma Singleton
import QtQuick

QtObject {
    property bool visible: false
    property string targetScreen: ""

    function open(screenName) {
        targetScreen = screenName
        visible = true
    }

    function close() {
        visible = false
    }
}

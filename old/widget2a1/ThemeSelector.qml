import Quickshell
import Quickshell.Io 
import QtQuick
import QtQuick.Layouts

Item {
  id: root
  width: themeColumn.width
  height: themeColumn.height
  property string iconViewOne: "󰳭"
  property string iconViewTwo: "󰳭"
  property string iconViewThree: "󰳭"

  Process {
    id: blueThemeBasher
    command: ["/home/kael/.config/Wind/ThemeChanger/darkBlue.sh"]
    running: false

    stdout: StdioCollector {
      onStreamFinished: {
        iconViewOne = this.text
        textDisplayOne.x = 3.8
        iconViewThree = "󰳭"
        textDisplayThree.x = 4.5
        iconViewTwo = "󰳭"
        textDisplayTwo = 4.5
      }
    }
  }

  Process {
    id: orangeThemeBasher
    command: ["/home/kael/.config/Wind/ThemeChanger/brightOrange.sh"]
    running: false

    stdout: StdioCollector {
      onStreamFinished: {
        iconViewTwo = this.text
        textDisplayTwo.x = 3.8
        iconViewOne = "󰳭"
        textDisplayOne.x = 4.5
        iconViewThree = "󰳭"
        textDisplayThree = 4.5
      }
    }
  }

  Process {
    id: greenThemeBasher
    command: ["/home/kael/.config/Wind/ThemeChanger/venomGreen.sh"]
    running: false

    stdout: StdioCollector {
      onStreamFinished: {
        iconViewThree = this.text
        textDisplayThree.x = 3.8
        iconViewOne = "󰳭"
        textDisplayOne.x = 4.5
        iconViewTwo = "󰳭"
        textDisplayTwo = 4.5
      }
    }
  }

  ColumnLayout {
    id: themeColumn
    width: 30
    y: 10
    spacing: 8
    anchors.horizontalCenter: parent.horizontalCenter

    Rectangle {
      height: 29
      width:  29
      color: "#1c5659"
      radius: 6

      Text {
        id: textDisplayOne
        text: iconViewOne
        x: 4.6
        y: -5
        font.pixelSize: 24
      }

      MouseArea {
        anchors.fill: parent
        onClicked: blueThemeBasher.running = true
      }
    }
    Rectangle {
      height: 29
      width:  29
      color: "#b59651"
      radius: 6

      Text {
        id: textDisplayTwo
        text: iconViewTwo
        x: 4.6
        y: -5
        font.pixelSize: 24
      }

      MouseArea {
        anchors.fill: parent
        onClicked: orangeThemeBasher.running = true
      }
    }
    Rectangle {
      height: 29
      width:  29
      color: "#1a4028"
      radius: 6

      Text {
        id: textDisplayThree
        text: iconViewThree
        x: 4.6
        y: -5
        font.pixelSize: 24
      }

      MouseArea {
        anchors.fill: parent
        onClicked: greenThemeBasher.running = true
      }
    }
  }
}

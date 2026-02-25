Column {
  anchors.fill: parent
  anchors.margins: Theme.icon_margin
  spacing: Theme.bar_spacing_between_modules
  Rectangle {
    anchors.fill: parent
    color: Theme.bar_tint_color
    opacity: Theme.bar_tint_opacity

    layer.enabled: true
    layer.effect: MultiEffect {
      blurEnabled: true
      blur: Theme.blur_radius
    }

    Clock {}
    Resources {}
    VPN {}
    Audio {}

    IconButton {
      icon: ""
      onClicked: PopupManager.open("HDMI-A-1")
    }
  }
}

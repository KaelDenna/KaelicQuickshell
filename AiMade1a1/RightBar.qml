Column {
  anchors.fill: parent
  anchors.margins: Theme.icon_margin
  spacing: 20
  Rectangle {
    anchors.fill: parent
    color: Theme.bar_tint_color
    opacity: Theme.bar_tint_opacity

    layer.enabled: true
    layer.effect: MultiEffect {
      blurEnabled: true
      blur: Theme.blur_radius
    }

    Workspaces { count: 8 }
    Sync {}

    Item { Layout.fillHeight: true }

    IconButton {
      icon: ""
      onClicked: PopupManager.open("DP-1")
    }
  }
}

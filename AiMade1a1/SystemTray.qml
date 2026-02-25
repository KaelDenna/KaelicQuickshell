StatusNotifier {
    id: trayModel
}

Flow {
    model: trayModel.items
    delegate: TrayItemDelegate {}
}

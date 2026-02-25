Column {

    TextField {
        id: search
        placeholderText: "Launch..."
    }

    ApplicationsModel { id: apps }

    Repeater {
        model: apps

        delegate: Item {
            visible: name.toLowerCase().includes(search.text.toLowerCase())

            Row {
                spacing: 10
                Image { source: icon }
                Text { text: name }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: apps.launch(index)
            }
        }
    }
}

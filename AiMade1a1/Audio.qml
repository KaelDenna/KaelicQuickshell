Frame {

    Column {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        AudioRow { label: "Speaker A"; stream: "speakerA" }
        AudioRow { label: "Speaker B"; stream: "speakerB" }
        AudioRow { label: "Zen"; stream: "zen" }
        AudioRow { label: "Telegram"; stream: "telegram" }
        AudioRow { label: "mpv"; stream: "mpv" }
    }
}

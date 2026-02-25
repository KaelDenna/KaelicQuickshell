Column {
    NotificationModel {
        id: notifications
        limit: 5
    }

    Repeater {
        model: notifications
        delegate: Text {
            text: summary
        }
    }
}

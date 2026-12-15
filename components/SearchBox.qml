import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

TextField
{
    signal searchChanged(string text)
    signal launchRequested()

    Layout.fillWidth: true
    Layout.alignment: Qt.AlignTop

    Layout.preferredHeight: 32
    focus: true

    onTextChanged: searchChanged(text)

    Keys.onPressed: event => {
        if (event.key === Qt.Key_Return) {
            launchRequested()
            event.accepted = true
        }
    }

    placeholderText: "Enter App name"
}

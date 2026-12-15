import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

TextField
{
    id: searchbox

    signal searchChanged(string text)
    signal launchRequested()
    signal favoriteApp()

    Layout.fillWidth: true
    Layout.alignment: Qt.AlignTop
    Layout.preferredHeight: 32

    focus: true

    onTextChanged: searchChanged(text)

    Keys.onPressed: event => {
        switch (event.key) 
        {
            case Qt.Key_Return:
                launchRequested()
                event.accepted = true
                break;
            case Qt.Key_Control:
                favoriteApp()
                event.accepted = true
                break;
        }
    }

    placeholderText: "Enter App name"
}
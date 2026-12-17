import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../services"

TextField
{
    id: searchbox

    signal searchChanged(string text)
    signal launchRequested()
    signal favoriteApp()
    signal toggleFavoritesDisplay()

    signal moveSelectorUp()
    signal moveSelectorDown()

    Layout.fillWidth: true
    Layout.alignment: Qt.AlignTop
    Layout.preferredHeight: 32

    focus: true
    Keys.enabled: true

    onTextChanged: searchChanged(text)

    Keys.onPressed: event => {
        console.log("Key:", event.key, "Modifiers:", event.modifiers)

        if (event.key === Qt.Key_F && event.modifiers === Qt.ControlModifier) {
            favoriteApp()
            event.accepted = true
            return
        }
        else if (event.key === Qt.Key_F && event.modifiers === Qt.AltModifier) {
            FavoritesManager.toggleFavoritesDisplay()
            event.accepted = true
            return
        }

        switch (event.key) 
        {
            case Qt.Key_Return:
                launchRequested()
                event.accepted = true
                break;

            case Qt.Key_Up:
                moveSelectorUp()
                event.accepted = true
                break;

            case Qt.Key_Down:
                moveSelectorDown()
                event.accepted = true
                break;
        }
    }

    placeholderText: "Enter App name"
}
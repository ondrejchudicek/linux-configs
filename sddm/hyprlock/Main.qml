import QtQuick
import QtQuick.Effects

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "black"

    readonly property string mono: "JetBrainsMono Nerd Font"
    property int session: sessionModel.lastIndex
    property bool failed: false
    property date now: new Date()
    // First login has no "last user", so fall back to the first account
    readonly property string user: userModel.lastUser
        || userModel.data(userModel.index(0, 0), Qt.UserRole + 1)

    Timer { interval: 1000; running: true; repeat: true; onTriggered: root.now = new Date() }

    // Background: blur, contrast and brightness as in hyprlock
    Image {
        id: wallpaper
        anchors.fill: parent
        source: config.background
        fillMode: Image.PreserveAspectCrop
        visible: false
    }
    MultiEffect {
        anchors.fill: parent
        source: wallpaper
        autoPaddingEnabled: false
        blurEnabled: true
        blur: 1
        blurMax: 32
        contrast: -0.1
        saturation: 0.1
    }
    Rectangle { anchors.fill: parent; color: "black"; opacity: 0.18 }

    // Time (130pt) and date (30pt)
    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -240
        text: Qt.formatTime(root.now, "HH:mm")
        color: Qt.rgba(1, 1, 1, 1)
        font { family: root.mono; pixelSize: 173 }
    }
    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -105
        text: Qt.locale("en_US").toString(root.now, "dddd, dd MMMM")
        color: Qt.rgba(1, 1, 1, 1)
        font { family: root.mono; pixelSize: 40 }
    }

    // Password field
    Item {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 225
        width: 250
        height: 60
        clip: true

        TextInput {
            id: password
            focus: true
            opacity: 0
            echoMode: TextInput.Password
            onTextEdited: root.failed = false
            onAccepted: sddm.login(root.user, text, root.session)
            Keys.onEscapePressed: clear()
            Keys.onPressed: event => {
                if (event.key === Qt.Key_F2 && sessionModel.rowCount() > 0) {
                    root.session = (root.session + 1) % sessionModel.rowCount()
                    event.accepted = true
                }
            }
        }
        Row {
            anchors.centerIn: parent
            spacing: 2
            Repeater {
                model: password.text.length
                Rectangle { width: 12; height: 12; radius: 6; color: "#c8c8c8" }
            }
        }
        Text {
            anchors.centerIn: parent
            visible: password.text.length === 0
            text: root.failed ? "Failed" : "Password"
            color: "#99ffffff"
            font { family: root.mono; pixelSize: 15 }
        }
    }
    Rectangle {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 256
        width: 250
        height: 1
        color: "white"
    }

    // Selected session, changed with F2
    Text {
        anchors { bottom: parent.bottom; right: parent.right; margins: 20 }
        text: sessionModel.data(sessionModel.index(root.session, 0), Qt.UserRole + 4) || ""
        color: "#66ffffff"
        font { family: root.mono; pixelSize: 14 }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.failed = true
            password.clear()
        }
    }
    // Hide the mouse pointer
    MouseArea { anchors.fill: parent; cursorShape: Qt.BlankCursor; onClicked: password.forceActiveFocus() }
}

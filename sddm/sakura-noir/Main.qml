// Sakura Noir login screen for SDDM, laid out like hyprlock/hyprlock.conf:
// clock, date, password box and keyboard layout in the middle of the blurred band.
// Bottom left: user and session (click the session to switch). Bottom right: power.
// Test without logging out: sddm-greeter-qt6 --test-mode --theme <this folder>

import QtQuick

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: c.base

    // palette, see theme/palette.json (Qt colors with alpha are #AARRGGBB)
    QtObject {
        id: c
        readonly property color base:    "#16131F"
        readonly property color boxFill: "#CC16131F"
        readonly property color overlay: "#806C79"
        readonly property color subtext: "#C1A0AC"
        readonly property color text:    "#F0D9E4"
        readonly property color pink:    "#E8A6C8"
        readonly property color red:     "#E8899E"
        readonly property color orange:  "#EBAA8A"
        readonly property color blue:    "#9AAEE0"
    }
    readonly property string font: "JetBrainsMono Nerd Font"

    property string user: userModel.lastUser
    property int session: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    property bool failed: false
    property bool checking: false

    Connections {
        target: sddm
        function onLoginFailed() {
            root.checking = false
            root.failed = true
            password.text = ""
            password.forceActiveFocus()
        }
    }

    function login() {
        root.checking = true
        sddm.login(root.user, password.text, root.session)
    }

    // hidden lists, only used to read user and session names
    Item {
        visible: false
        Repeater { id: sessions; model: sessionModel; delegate: Item { property string name: model.name } }
        Repeater { id: users; model: userModel; delegate: Item { property string name: model.name } }
    }
    Component.onCompleted: {
        if (root.user === "" && users.count > 0)
            root.user = users.itemAt(0).name
        password.forceActiveFocus()
    }

    Image {
        anchors.fill: parent
        source: config.background
        fillMode: Image.PreserveAspectCrop
        smooth: true
    }

    // clock and date (hyprlock: 96 bold at +100, 20 at +10)
    Timer {
        interval: 1000; running: true; repeat: true; triggeredOnStart: true
        onTriggered: {
            var now = new Date()
            clock.text = Qt.formatTime(now, "HH:mm")
            date.text = Qt.formatDate(now, "dddd, dd MMMM")
        }
    }
    Text {
        id: clock
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -100
        color: c.text
        font { family: root.font; pixelSize: 96; bold: true }
    }
    Text {
        id: date
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -10
        color: c.text
        font { family: root.font; pixelSize: 20 }
    }

    // password box (hyprlock: 300x50 at -100, outline 1, rounding 4)
    Rectangle {
        id: box
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 100
        width: 300; height: 50
        radius: 4
        color: c.boxFill
        border.width: 1
        border.color: root.checking ? c.blue
                    : root.failed ? c.red
                    : keyboard.capsLock ? c.orange
                    : c.pink

        TextInput {
            id: password
            anchors.fill: parent
            anchors.margins: 12
            verticalAlignment: TextInput.AlignVCenter
            horizontalAlignment: TextInput.AlignHCenter
            echoMode: TextInput.Password
            passwordCharacter: "●"
            color: c.text
            font { family: root.font; pixelSize: 14; letterSpacing: 2 }
            clip: true
            focus: true
            onTextChanged: if (text !== "") root.failed = false
            onAccepted: root.login()
        }
        Text {
            anchors.centerIn: parent
            visible: password.text === ""
            text: root.checking ? "checking…" : root.failed ? "wrong password" : "password"
            color: root.checking ? c.blue : root.failed ? c.red : c.overlay
            font { family: root.font; pixelSize: 14 }
        }
    }

    // keyboard layout and caps lock (hyprlock: 12 at -155)
    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: 155
        color: keyboard.capsLock ? c.orange : c.text
        font { family: root.font; pixelSize: 12 }
        text: {
            var name = keyboard.layouts.length > 0
                     ? keyboard.layouts[keyboard.currentLayout].shortName.toUpperCase() : ""
            return keyboard.capsLock ? name + "  CAPS" : name
        }
    }

    // bottom left: user  ·  session
    Row {
        anchors { left: parent.left; bottom: parent.bottom; margins: 24 }
        spacing: 12
        Text {
            text: "  " + root.user
            color: c.subtext
            font { family: root.font; pixelSize: 14 }
        }
        Text {
            text: "  " + (sessions.count > 0 && sessions.itemAt(root.session)
                                ? sessions.itemAt(root.session).name : "")
            color: sessionArea.containsMouse ? c.pink : c.subtext
            font { family: root.font; pixelSize: 14 }
            MouseArea {
                id: sessionArea
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    root.session = (root.session + 1) % sessions.count
                    password.forceActiveFocus()
                }
            }
        }
    }

    // bottom right: suspend, reboot, power off
    Row {
        anchors { right: parent.right; bottom: parent.bottom; margins: 24 }
        spacing: 20
        Repeater {
            model: [
                { icon: "", ok: sddm.canSuspend,  act: function() { sddm.suspend() } },
                { icon: "", ok: sddm.canReboot,   act: function() { sddm.reboot() } },
                { icon: "", ok: sddm.canPowerOff, act: function() { sddm.powerOff() } }
            ]
            delegate: Text {
                visible: modelData.ok
                text: modelData.icon
                color: area.containsMouse ? (index === 2 ? c.red : c.pink) : c.subtext
                font { family: root.font; pixelSize: 18 }
                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: modelData.act()
                }
            }
        }
    }
}

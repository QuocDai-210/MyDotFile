import QtQuick

// Unlock overlay: drawn over the desktop after unlock, fades the blast flash out.
Item {
    id: exit
    anchors.fill: parent
    signal finished()

    function start() { fade.restart() }

    Rectangle {
        id: flash
        anchors.fill: parent
        color: (typeof shellRoot !== "undefined" && shellRoot.config && shellRoot.config.themeMode === "light") ? "#000000" : "#ffffff"
    }

    SequentialAnimation {
        id: fade
        NumberAnimation { target: flash; property: "opacity"; from: 1; to: 0; duration: 500; easing.type: Easing.OutCubic }
        ScriptAction { script: exit.finished() }
    }
}

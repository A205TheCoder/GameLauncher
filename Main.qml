import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
ApplicationWindow {
    id: root
    width: 1500
    height: 900
    minimumWidth: 900
    minimumHeight: 600
    visible: true
    title: "GameLauncher"
    color: "#07090e"
    palette.window: "#11151e"
    palette.windowText: "#f5f7fb"
    palette.base: "#11151e"
    palette.text: "#f5f7fb"
    palette.button: "#202633"
    palette.buttonText: "#f5f7fb"
    property string page: "Home"
    property url poster: ""
    property string pendingId: ""
    property string pendingName: ""
    property color accent: "#7040e8"
    function report(message) {
        if(message !== "") {
            notice.text = message
            notice.open()
        }
    }
    function navigate(p) {
        page = p
        search.text = ""
        poster = ""
    }
    property var filtered: gameManager.games.filter(function(g) {
        return (page !== "Favorites" || g.favorite) &&
               (page !== "Recent" || g.played) &&
               g.name.toLowerCase().indexOf(search.text.trim().toLowerCase()) !== -1
    })
    component ActionButton: Button {
        id: btn
        property bool primary: false
        implicitHeight: 46
        contentItem: Text {
            text: btn.text
            color: "#f5f7fb"
            font.pixelSize: 15
            font.bold: btn.primary
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }
        background: Rectangle {
            radius: 10
            color: btn.primary ? (btn.hovered ? "#8252f5" : root.accent) : (btn.hovered ? "#303747" : "#202633")
        }
    }
    component Field: TextField {
        color: "#f5f7fb"
        placeholderTextColor: "#8f9bb0"
        padding: 12
        selectByMouse: true
        background: Rectangle {
            color: "#11151e"
            radius: 8
            border.color: parent.activeFocus ? root.accent : "#292f3b"
        }
    }
    RowLayout {
        anchors.fill: parent
        spacing: 0
        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: 245
            color: "#0b0e14"
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 24
                spacing: 10
                Text {
                    text: "GAME LAUNCHER"
                    color: "white"
                    font.pixelSize: 21
                    font.bold: true
                }
                Text {
                    text: "MY GAME HUB"
                    color: "#8f9bb0"
                    font.pixelSize: 12
                    font.letterSpacing: 2
                }
                Item { Layout.preferredHeight: 32 }
                Repeater {
                    model: ["Home","Library","Recent","Favorites"]
                    delegate: ActionButton {
                        required property string modelData
                        text: modelData
                        primary: root.page === modelData
                        Layout.fillWidth: true
                        onClicked: root.navigate(modelData)
                    }
                }
                Rectangle {
                    Layout.fillWidth: true
                    Layout.topMargin: 20
                    Layout.bottomMargin: 12
                    height: 1
                    color: "#292f3b"
                }
                ActionButton {
                    text: "Settings"
                    Layout.fillWidth: true
                    onClicked: {
                        notice.text = "Your library is saved automatically.\n\nDatabase: " + gameManager.databasePath
                        notice.open()
                    }
                }
                ActionButton {
                    text: "About"
                    Layout.fillWidth: true
                    onClicked: {
                        notice.text = "My Game Hub\nVersion 1.0\nNative C++ / Qt 6"
                        notice.open()
                    }
                }
                Item { Layout.fillHeight: true }
                Text {
                    text: "Version 1.0 • C++ Edition"
                    color: "#8f9bb0"
                    font.pixelSize: 12
                }
            }
        }
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Image {
                anchors.fill: parent
                source: root.poster
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
                visible: status === Image.Ready
            }
            Rectangle {
                anchors.fill: parent
                color: "#07090e"
                opacity: 0.72
            }
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 30
                spacing: 24
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12
                    ColumnLayout {
                        Layout.fillWidth: true
                        Text {
                            text: root.page === "Home" ? "Your Games" : root.page
                            color: "#f5f7fb"
                            font.pixelSize: 36
                            font.bold: true
                        }
                        Text {
                            text: ({
                                Home:"All your games in one place.",
                                Library:"Every game in your collection.",
                                Recent:"Your recently played games.",
                                Favorites:"Your favorite games."
                            })[root.page]
                            color: "#8f9bb0"
                            font.pixelSize: 14
                        }
                    }
                    Field {
                        id: search
                        placeholderText: "Search games..."
                        Layout.preferredWidth: 220
                        onTextChanged: root.poster = ""
                    }
                    ActionButton {
                        text: "+ Add Game"
                        primary: true
                        Layout.preferredWidth: 125
                        onClicked: addDialog.open()
                    }
                }
                GridView {
                    id: grid
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true
                    model: root.filtered
                    property int columns: Math.max(1,Math.floor(width/310))
                    cellWidth: width/columns
                    cellHeight: 475
                    ScrollBar.vertical: ScrollBar {}
                    delegate: Rectangle {
                        id: card
                        required property var modelData
                        width: grid.cellWidth-16
                        height: grid.cellHeight-16
                        radius: 18
                        color: hover.hovered ? "#171c27" : "#11151e"
                        border.color: hover.hovered ? root.accent : "#292f3b"
                        border.width: hover.hovered ? 2 : 1
                        HoverHandler {
                            id: hover
                            onHoveredChanged: {
                                var url = gameManager.imageUrl(card.modelData.poster)
                                if(hovered) root.poster = url
                                else if(root.poster.toString() === url.toString()) root.poster = ""
                            }
                        }
                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 10
                            Item {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 245
                                Rectangle {
                                    anchors.fill: parent
                                    radius: 12
                                    color: "#050609"
                                }
                                Image {
                                    id: logo
                                    anchors.fill: parent
                                    anchors.margins: 22
                                    source: gameManager.imageUrl(card.modelData.logo)
                                    fillMode: Image.PreserveAspectFit
                                    asynchronous: true
                                }
                                Text {
                                    anchors.centerIn: parent
                                    width: parent.width-30
                                    text: card.modelData.name
                                    visible: logo.status !== Image.Ready
                                    wrapMode: Text.WordWrap
                                    horizontalAlignment: Text.AlignHCenter
                                    color: "white"
                                    font.pixelSize: 22
                                    font.bold: true
                                }
                                ActionButton {
                                    anchors.right: parent.right
                                    anchors.top: parent.top
                                    anchors.margins: 8
                                    width: 44
                                    text: card.modelData.favorite ? "★" : "☆"
                                    onClicked: root.report(gameManager.toggleFavorite(card.modelData.id))
                                }
                            }
                            Text {
                                Layout.fillWidth: true
                                text: card.modelData.name
                                color: "white"
                                font.pixelSize: 20
                                font.bold: true
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }
                            Text {
                                Layout.fillWidth: true
                                text: card.modelData.description
                                color: "#8f9bb0"
                                wrapMode: Text.WordWrap
                                maximumLineCount: 2
                                elide: Text.ElideRight
                            }
                            Text {
                                text: card.modelData.played ? "Played" : "Not played yet"
                                color: "#8f9bb0"
                            }
                            Item { Layout.fillHeight: true }
                            RowLayout {
                                Layout.fillWidth: true
                                ActionButton {
                                    text: "▶ PLAY"
                                    primary: true
                                    Layout.fillWidth: true
                                    onClicked: root.report(gameManager.playGame(card.modelData.id))
                                }
                                ActionButton {
                                    text: "⋮"
                                    Layout.preferredWidth: 48
                                    onClicked: cardMenu.open()
                                    Menu {
                                        id: cardMenu
                                        MenuItem {
                                            text: "Remove from Library"
                                            onTriggered: {
                                                root.pendingId = card.modelData.id
                                                root.pendingName = card.modelData.name
                                                confirmRemove.open()
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Text {
                        anchors.centerIn: parent
                        visible: grid.count === 0
                        text: search.text.length ? "No games found." : root.page === "Favorites" ? "No favorite games yet." : root.page === "Recent" ? "No recently played games." : "Your library is empty. Add a game to begin."
                        color: "#8f9bb0"
                        font.pixelSize: 20
                    }
                }
            }
        }
    }
    Dialog {
        id: addDialog
        anchors.centerIn: parent
        width: Math.min(root.width-40,650)
        modal: true
        title: "Add Game"
        onOpened: {
            gameName.clear()
            description.clear()
            exe.clear()
            logoPath.clear()
            posterPath.clear()
            formError.text = ""
        }
        ColumnLayout {
            anchors.fill: parent
            spacing: 12
            Field {
                id: gameName
                placeholderText: "Game name"
                Layout.fillWidth: true
            }
            Field {
                id: description
                placeholderText: "Description"
                Layout.fillWidth: true
            }
            RowLayout {
                Layout.fillWidth: true
                Field {
                    id: exe
                    placeholderText: "Game executable"
                    Layout.fillWidth: true
                }
                ActionButton {
                    text: "Browse"
                    onClicked: {
                        picker.targetField = exe
                        picker.nameFilters = ["Executables (*.exe)"]
                        picker.open()
                    }
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Field {
                    id: logoPath
                    placeholderText: "Game logo (optional)"
                    Layout.fillWidth: true
                }
                ActionButton {
                    text: "Browse"
                    onClicked: {
                        picker.targetField = logoPath
                        picker.nameFilters = ["Images (*.png *.jpg *.jpeg *.webp)"]
                        picker.open()
                    }
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Field {
                    id: posterPath
                    placeholderText: "Hover poster (optional)"
                    Layout.fillWidth: true
                }
                ActionButton {
                    text: "Browse"
                    onClicked: {
                        picker.targetField = posterPath
                        picker.nameFilters = ["Images (*.png *.jpg *.jpeg *.webp)"]
                        picker.open()
                    }
                }
            }
            Text {
                id: formError
                color: "#d44b4b"
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
            }
            RowLayout {
                Layout.alignment: Qt.AlignRight
                ActionButton {
                    text: "Cancel"
                    onClicked: addDialog.close()
                }
                ActionButton {
                    text: "Add Game"
                    primary: true
                    onClicked: {
                        var error = gameManager.addGame(gameName.text,description.text,exe.text,logoPath.text,posterPath.text)
                        if(error === "") addDialog.close()
                        else formError.text = error
                    }
                }
            }
        }
    }
    FileDialog {
        id: picker
        property var targetField
        onAccepted: if(targetField) targetField.text = gameManager.localPath(selectedFile)
    }
    MessageDialog {
        id: notice
        title: "GameLauncher"
        buttons: MessageDialog.Ok
    }
    MessageDialog {
        id: confirmRemove
        title: "Remove Game"
        text: "Remove '" + root.pendingName + "' from your library? Game files will not be deleted."
        buttons: MessageDialog.Yes | MessageDialog.No
        onButtonClicked: function(button,role) {
            if(button === MessageDialog.Yes)
                root.report(gameManager.removeGame(root.pendingId))
        }
    }
    Connections {
        target: gameManager
        function onGamesChanged() { root.poster = "" }
    }
    Component.onCompleted: root.report(gameManager.startupError)
}
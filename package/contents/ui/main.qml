import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import QtQuick.Controls
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.plasmoid

import org.dekart.start as StartMenu

PlasmoidItem {
    id: root

    StartMenu.Backend {
        id: backend
        onHideRequested: {
            root.expanded = false
        }
    }

    Plasmoid.icon: backend.resolvedIcon

    fullRepresentation: Item {
        Layout.preferredWidth:  400
        Layout.preferredHeight: 400

        Layout.minimumWidth:  400
        Layout.minimumHeight: 400

        Layout.maximumWidth:  400
        Layout.maximumHeight: 400

        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            ListView {
                id: listView

                Layout.fillWidth:  true
                Layout.fillHeight: true
                Layout.topMargin:   8
                Layout.leftMargin:  8
                Layout.rightMargin: 8

                Connections {
                    target: root
                    onExpandedChanged: {
                        if (root.expanded) {
                            listView.positionViewAtBeginning()
                        }
                    }
                }

                model: backend.applicationList
                clip: true

                delegate: PlasmaComponents.ItemDelegate {
                    width: listView.width
                    height: 48

                    contentItem: Row {
                        spacing: 12
                        anchors.verticalCenter: parent.verticalCenter

                        Kirigami.Icon {
                            width: 32
                            height: 32
                            anchors.verticalCenter: parent.verticalCenter
                            source: modelData.icon
                        }

                        PlasmaComponents.Label {
                            anchors.verticalCenter: parent.verticalCenter
                            text: modelData.name
                            elide: Text.ElideRight
                            color: Kirigami.Theme.textColor
                        }
                    }

                    onClicked: {
                        backend.launchApplication(modelData.exec);
                    }
                }
            }

            Pane {
                Layout.alignment: Qt.AlignBottom
                Layout.fillWidth: true
                Layout.topMargin: 0

                background: Rectangle {
                    radius: Kirigami.Units.cornerRadius
                    color: Qt.darker(Kirigami.Theme.backgroundColor, 1.25)
                }

                contentItem: RowLayout {
                    anchors.margins: 8

                    RowLayout {
                        ProfileIcon {
                            width:  40
                            height: 40
                            Layout.alignment: Qt.AlignVCenter
                            source: backend.userProfilePicture
                        }

                        Kirigami.Heading {
                            Layout.alignment: Qt.AlignVCenter
                            text: backend.userName
                            elide: Text.ElideRight
                        }
                    }

                    RowLayout {
                        Layout.alignment: Qt.AlignRight

                        IconButton {
                            width:  40
                            height: 40
                            source: "system-lock-screen"
                            onClicked: {
                                backend.lockScreen()
                            }
                        }

                        IconButton {
                            width:  40
                            height: 40
                            source: "system-log-out"
                            onClicked: {
                                backend.logoutDialog()
                            }
                        }

                        IconButton {
                            width:  40
                            height: 40
                            source: "system-reboot"
                            onClicked: {
                                backend.restartDialog()
                            }
                        }

                        IconButton {
                            width:  40
                            height: 40
                            source: "system-shutdown"
                            onClicked: {
                                backend.shutdownDialog()
                            }
                        }
                    }
                }
            }
        }
    }
}

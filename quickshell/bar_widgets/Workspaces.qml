import QtQuick
import QtQuick.Layouts
import Quickshell

RowLayout {
	anchors.fill: parent
	anchors.margins: 8

	Repeater {
		model: niri.workspaces

		Rectangle {
			visible: index < 11
			width: 15
			height: 15
			radius: 10
			color: model.isActive ? "#000" : "#333"
			MouseArea {
				anchors.fill: parent
				cursorShape: Qt.PointingHandCursor
				onClicked: niri.focusWorkspaceById(model.id)
			}
		}
	}
}

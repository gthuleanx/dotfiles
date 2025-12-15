import QtQuick
import QtQuick.Layouts
import Quickshell

import qs.utils
import qs.bar_widgets

Scope {
	Variants {
		model: Quickshell.screens;

		PanelWindow {
			// screen list will inject screen into here
			required property var modelData

			screen: modelData

			anchors {
				top: true
				left: true
				right: true
			}

			implicitHeight: 30

			Rectangle {
				anchors.fill: parent
				RowLayout {
					anchors {
						left: parent.left
						leftMargin: 25
					}
					Loader {
						active: true
						sourceComponent: Workspaces {}
					}
				}
				Clock {
					anchors.centerIn: parent
				}
			}
		}
	}
}


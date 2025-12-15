import Quickshell
import Quickshell.Wayland
import Niri 0.1

Scope {
	Niri {
		id: niri
		Component.onCompleted: connect()
	}

	LazyLoader {
		active: true
		component: Bar {}
	}
}


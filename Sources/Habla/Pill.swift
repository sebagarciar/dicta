import AppKit

/// Small floating label near the bottom centre. It never takes focus.
/// The panel is built new on every show and closed on hide. A panel kept alive for days
/// stopped appearing on screen, so nothing is reused.
@MainActor
final class Pill {
    private var panel: NSPanel?

    private func makePanel(text: String) -> NSPanel {
        let panel = NSPanel(contentRect: NSRect(x: 0, y: 0, width: 150, height: 36),
                            styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        panel.level = .statusBar
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.ignoresMouseEvents = true
        panel.isReleasedWhenClosed = false
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        let box = NSVisualEffectView(frame: panel.contentView!.bounds)
        box.material = .hudWindow
        box.state = .active
        box.wantsLayer = true
        box.layer?.cornerRadius = 18
        box.autoresizingMask = [.width, .height]
        let label = NSTextField(labelWithString: text)
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.alignment = .center
        label.frame = NSRect(x: 0, y: 8, width: 150, height: 20)
        label.autoresizingMask = [.width]
        box.addSubview(label)
        panel.contentView = box
        return panel
    }

    func show(_ text: String) {
        hide()
        let panel = makePanel(text: text)
        if let screen = NSScreen.main ?? NSScreen.screens.first {
            let f = screen.visibleFrame
            panel.setFrameOrigin(NSPoint(x: f.midX - 75, y: f.minY + 60))
        }
        panel.orderFrontRegardless()
        self.panel = panel
    }

    func hide() {
        panel?.orderOut(nil)
        panel?.close()
        panel = nil
    }
}

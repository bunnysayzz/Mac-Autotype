import Cocoa

class ContentViewController: NSViewController {
    
    private var textView: NSTextView!
    private var delaySlider: NSSlider!
    private var delayLabel: NSTextField!
    private var typeButton: NSButton!
    private var statusLabel: NSTextField!
    private var scrollView: NSScrollView!
    private var footerView: NSView!
    private var githubButton: NSButton!
    
    override func loadView() {
        self.view = NSView(frame: NSRect(x: 0, y: 0, width: 400, height: 500))
        self.view.wantsLayer = true
        self.view.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupFooter()
    }
    
    override func viewDidAppear() {
        super.viewDidAppear()
        // Make the text view the first responder to properly handle keyboard shortcuts
        self.view.window?.makeFirstResponder(textView)
    }
    
    private func setupUI() {
        // Title
        let titleLabel = NSTextField(labelWithString: "AutoType")
        titleLabel.font = NSFont.boldSystemFont(ofSize: 18)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(titleLabel)
        
        // Instructions
        let instructionsLabel = NSTextField(wrappingLabelWithString: "Paste your text below. Click 'Start Typing' and switch to your target application within 5 seconds.")
        instructionsLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(instructionsLabel)
        
        // Text view for input
        scrollView = NSScrollView(frame: .zero)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.hasVerticalScroller = true
        scrollView.hasHorizontalScroller = false
        scrollView.autohidesScrollers = true
        scrollView.borderType = .bezelBorder
        
        textView = NSTextView(frame: .zero)
        textView.isEditable = true
        textView.isSelectable = true
        textView.isRichText = false
        textView.allowsUndo = true
        textView.enabledTextCheckingTypes = 0 // Disable text checking
        textView.font = NSFont.systemFont(ofSize: 12)
        textView.textContainerInset = NSSize(width: 5, height: 5)
        textView.autoresizingMask = [.width, .height]
        
        scrollView.documentView = textView
        view.addSubview(scrollView)
        
        // Delay slider
        let sliderLabel = NSTextField(labelWithString: "Typing Delay:")
        sliderLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(sliderLabel)
        
        delaySlider = NSSlider(value: 0.01, minValue: 0.010, maxValue: 0.1, target: self, action: #selector(sliderChanged(_:)))
        delaySlider.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(delaySlider)
        
        delayLabel = NSTextField(labelWithString: "0.01 seconds")
        delayLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(delayLabel)
        
        // Type button
        typeButton = NSButton(title: "Start Typing", target: self, action: #selector(startTyping(_:)))
        typeButton.bezelStyle = .rounded
        typeButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(typeButton)
        
        // Status label
        statusLabel = NSTextField(labelWithString: "Ready")
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.textColor = NSColor.secondaryLabelColor
        view.addSubview(statusLabel)
        
        // Layout constraints
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            instructionsLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            instructionsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            instructionsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            scrollView.topAnchor.constraint(equalTo: instructionsLabel.bottomAnchor, constant: 10),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            scrollView.heightAnchor.constraint(equalToConstant: 200),
            
            sliderLabel.topAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: 15),
            sliderLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            delaySlider.centerYAnchor.constraint(equalTo: sliderLabel.centerYAnchor),
            delaySlider.leadingAnchor.constraint(equalTo: sliderLabel.trailingAnchor, constant: 10),
            delaySlider.widthAnchor.constraint(equalToConstant: 150),
            
            delayLabel.centerYAnchor.constraint(equalTo: delaySlider.centerYAnchor),
            delayLabel.leadingAnchor.constraint(equalTo: delaySlider.trailingAnchor, constant: 10),
            
            typeButton.topAnchor.constraint(equalTo: sliderLabel.bottomAnchor, constant: 20),
            typeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            statusLabel.topAnchor.constraint(equalTo: typeButton.bottomAnchor, constant: 15),
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor, constant: -20)
        ])
    }
    
    private func setupFooter() {
        // Create footer view
        footerView = NSView(frame: .zero)
        footerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footerView)
        
        // Create "Created by" label
        let createdByLabel = NSTextField(labelWithString: "Created by Azhar")
        createdByLabel.translatesAutoresizingMaskIntoConstraints = false
        createdByLabel.textColor = NSColor.secondaryLabelColor
        createdByLabel.font = NSFont.systemFont(ofSize: 11)
        footerView.addSubview(createdByLabel)
        
        // Create GitHub button with logo
        githubButton = NSButton(frame: .zero)
        githubButton.translatesAutoresizingMaskIntoConstraints = false
        githubButton.bezelStyle = .inline
        githubButton.isBordered = false
        githubButton.title = ""
        githubButton.target = self
        githubButton.action = #selector(openGitHub)
        githubButton.toolTip = "Visit GitHub Profile"
        
        // Set GitHub logo image
        githubButton.image = createGitHubLogoImage()
        
        footerView.addSubview(githubButton)
        
        // Add constraints
        NSLayoutConstraint.activate([
            footerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            footerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            footerView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            footerView.heightAnchor.constraint(equalToConstant: 30),
            
            createdByLabel.centerXAnchor.constraint(equalTo: footerView.centerXAnchor, constant: -15),
            createdByLabel.centerYAnchor.constraint(equalTo: footerView.centerYAnchor),
            
            githubButton.leadingAnchor.constraint(equalTo: createdByLabel.trailingAnchor, constant: 5),
            githubButton.centerYAnchor.constraint(equalTo: footerView.centerYAnchor),
            githubButton.widthAnchor.constraint(equalToConstant: 20),
            githubButton.heightAnchor.constraint(equalToConstant: 20)
        ])
        
        // Update status label constraints to be above footer
        if let statusLabelBottomConstraint = statusLabel.constraints.first(where: { $0.firstAttribute == .bottom }) {
            statusLabelBottomConstraint.isActive = false
        }
        
        statusLabel.bottomAnchor.constraint(equalTo: footerView.topAnchor, constant: -10).isActive = true
    }
    
    private func createGitHubLogoImage() -> NSImage {
        let size = NSSize(width: 16, height: 16)
        let image = NSImage(size: size)
        
        image.lockFocus()
        
        // Set up the drawing context
        NSGraphicsContext.current?.imageInterpolation = .high
        
        // GitHub logo path
        let path = NSBezierPath()
        
        // Scale to fit in 16x16
        let transform = NSAffineTransform()
        transform.scale(by: 0.015625) // Scale from 1024 to 16
        
        // Main octopus head (circle)
        path.move(to: NSPoint(x: 512, y: 0))
        path.curve(to: NSPoint(x: 0, y: 512), controlPoint1: NSPoint(x: 229.12, y: 0), controlPoint2: NSPoint(x: 0, y: 229.12))
        path.curve(to: NSPoint(x: 512, y: 1024), controlPoint1: NSPoint(x: 0, y: 794.88), controlPoint2: NSPoint(x: 229.12, y: 1024))
        path.curve(to: NSPoint(x: 1024, y: 512), controlPoint1: NSPoint(x: 794.88, y: 1024), controlPoint2: NSPoint(x: 1024, y: 794.88))
        path.curve(to: NSPoint(x: 512, y: 0), controlPoint1: NSPoint(x: 1024, y: 229.12), controlPoint2: NSPoint(x: 794.88, y: 0))
        path.close()
        
        // Octopus face details
        let facePath = NSBezierPath()
        
        // Right eye
        facePath.move(to: NSPoint(x: 650, y: 650))
        facePath.appendOval(in: NSRect(x: 650, y: 650, width: 80, height: 80))
        
        // Left eye
        facePath.move(to: NSPoint(x: 300, y: 650))
        facePath.appendOval(in: NSRect(x: 300, y: 650, width: 80, height: 80))
        
        // Tentacles
        facePath.move(to: NSPoint(x: 512, y: 300))
        facePath.curve(to: NSPoint(x: 380, y: 400), controlPoint1: NSPoint(x: 450, y: 320), controlPoint2: NSPoint(x: 400, y: 350))
        facePath.curve(to: NSPoint(x: 300, y: 500), controlPoint1: NSPoint(x: 360, y: 450), controlPoint2: NSPoint(x: 320, y: 480))
        
        facePath.move(to: NSPoint(x: 512, y: 300))
        facePath.curve(to: NSPoint(x: 644, y: 400), controlPoint1: NSPoint(x: 574, y: 320), controlPoint2: NSPoint(x: 624, y: 350))
        facePath.curve(to: NSPoint(x: 724, y: 500), controlPoint1: NSPoint(x: 664, y: 450), controlPoint2: NSPoint(x: 704, y: 480))
        
        // Bottom tentacles
        facePath.move(to: NSPoint(x: 512, y: 750))
        facePath.curve(to: NSPoint(x: 450, y: 850), controlPoint1: NSPoint(x: 500, y: 800), controlPoint2: NSPoint(x: 480, y: 830))
        facePath.curve(to: NSPoint(x: 400, y: 900), controlPoint1: NSPoint(x: 420, y: 870), controlPoint2: NSPoint(x: 410, y: 890))
        
        facePath.move(to: NSPoint(x: 512, y: 750))
        facePath.curve(to: NSPoint(x: 574, y: 850), controlPoint1: NSPoint(x: 524, y: 800), controlPoint2: NSPoint(x: 544, y: 830))
        facePath.curve(to: NSPoint(x: 624, y: 900), controlPoint1: NSPoint(x: 604, y: 870), controlPoint2: NSPoint(x: 614, y: 890))
        
        path.transform(using: transform as AffineTransform)
        facePath.transform(using: transform as AffineTransform)
        
        // Draw the main shape
        NSColor.secondaryLabelColor.setFill()
        path.fill()
        
        // Draw the face details
        NSColor.windowBackgroundColor.setFill()
        facePath.fill()
        
        image.unlockFocus()
        
        image.isTemplate = true // This allows the image to adapt to the system's appearance
        return image
    }
    
    @objc private func sliderChanged(_ sender: NSSlider) {
        let value = sender.doubleValue
        delayLabel.stringValue = String(format: "%.3f seconds", value)
    }
    
    @objc private func startTyping(_ sender: NSButton) {
        let text = textView.string
        guard !text.isEmpty else {
            statusLabel.stringValue = "Error: No text to type"
            return
        }
        
        // Check for accessibility permissions
        if !checkAccessibilityPermissions() {
            statusLabel.stringValue = "Error: Accessibility permissions required"
            return
        }
        
        statusLabel.stringValue = "Starting in 5 seconds..."
        typeButton.isEnabled = false
        
        // Close the popover to allow user to switch to target app
        if let appDelegate = NSApp.delegate as? AppDelegate {
            appDelegate.closePopover(nil)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.statusLabel.stringValue = "Typing..."
            self.performTyping(text: text)
        }
    }
    
    // Function to check and request accessibility permissions
    private func checkAccessibilityPermissions() -> Bool {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true]
        let accessEnabled = AXIsProcessTrustedWithOptions(options as CFDictionary)
        return accessEnabled
    }
    
    private func performTyping(text: String) {
        let delay = delaySlider.doubleValue
        
        DispatchQueue.global(qos: .userInitiated).async {
            // Add a small initial delay to ensure we're in the target app
            Thread.sleep(forTimeInterval: 0.5)
            
            // Split text into lines, exactly like the Python code
            let lines = text.components(separatedBy: .newlines)
            var totalChars = 0
            let totalToType = text.count
            
            for (index, line) in lines.enumerated() {
                // Remove all tabs from the line, exactly like the Python code: line = line.replace('\t', '')
                let processedLine = line.replacingOccurrences(of: "\t", with: "")

                // Skip empty lines
                if processedLine.isEmpty {
                    if index < lines.count - 1 {
                        self.pressEnter()
                        Thread.sleep(forTimeInterval: delay)
                    }
                    continue
                }

                // Type each character in the line
                for char in processedLine {
                    // Type the character
                    if char == "a" || char == "A" {
                        // Special handling for 'a' character
                        self.typeLetterA(isUppercase: char == "A")
                    } else {
                        self.typeCharacter(String(char))
                    }

                    // Wait between keystrokes (very small delay like in Python)
                    Thread.sleep(forTimeInterval: delay)

                    // Update progress
                    totalChars += 1
                    let progress = Double(totalChars) / Double(totalToType) * 100
                    DispatchQueue.main.async {
                        self.statusLabel.stringValue = String(format: "Typing... %.1f%%", progress)
                    }
                }

                // Press Enter after each line, but not after the last one
                if index < lines.count - 1 {
                    self.pressEnter()
                    Thread.sleep(forTimeInterval: delay)
                    totalChars += 1
                }
            }
            
            DispatchQueue.main.async {
                self.statusLabel.stringValue = "Typing completed"
                self.typeButton.isEnabled = true
            }
        }
    }
    
    // Special method to handle typing the letter 'a'
    private func typeLetterA(isUppercase: Bool = false) {
        guard let source = CGEventSource(stateID: .hidSystemState) else { return }
        
        // Key code for 'a' is 0x00
        let keyCode: CGKeyCode = 0x00
        let flags: CGEventFlags = isUppercase ? .maskShift : []
        
        // Create key down event
        let keyDown = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: true)
        keyDown?.flags = flags
        keyDown?.post(tap: .cghidEventTap)
        
        // Ensure enough delay for the key to register
        usleep(5000) // 5ms delay
        
        // Create key up event
        let keyUp = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: false)
        keyUp?.post(tap: .cghidEventTap)
        
        // Additional delay after key up
        usleep(1000) // 1ms delay
    }
    
    private func typeCharacter(_ character: String) {
        guard let source = CGEventSource(stateID: .hidSystemState) else { return }
        
        // Convert character to keycode and modifiers
        let keyInfo = self.keyCodeForChar(character)
        
        // Debug output for troubleshooting
        print("Typing character: \(character), keyCode: \(keyInfo.keyCode), modifiers: \(keyInfo.modifiers)")
        
        // If we have a valid keycode
        if keyInfo.keyCode != 0 {
            // Create key down event
            let keyDown = CGEvent(keyboardEventSource: source, virtualKey: keyInfo.keyCode, keyDown: true)
            keyDown?.flags = keyInfo.modifiers
            
            // For letter 'a' (keyCode 0x00), ensure proper event creation
            if keyInfo.keyCode == 0x00 {
                // Special handling for 'a'
                keyDown?.setIntegerValueField(.keyboardEventKeycode, value: 0)
            }
            
            // Post the key down event
            keyDown?.post(tap: .cghidEventTap)
            
            // Small delay between key down and key up to ensure character is typed
            usleep(5000) // 5ms delay (increased from 1ms)
            
            // Create key up event
            let keyUp = CGEvent(keyboardEventSource: source, virtualKey: keyInfo.keyCode, keyDown: false)
            
            // For letter 'a', ensure proper event creation
            if keyInfo.keyCode == 0x00 {
                keyUp?.setIntegerValueField(.keyboardEventKeycode, value: 0)
            }
            
            // Post the key up event
            keyUp?.post(tap: .cghidEventTap)
            
            // Additional small delay after key up
            usleep(1000) // 1ms delay
        } else {
            // For unsupported characters, try using a fallback method
            print("Unable to type character: \(character)")
            
            // Try an alternative approach for problematic characters
            if character == "a" {
                // Hardcoded fallback for 'a'
                let aKeyCode: CGKeyCode = 0x00
                let keyDown = CGEvent(keyboardEventSource: source, virtualKey: aKeyCode, keyDown: true)
                keyDown?.post(tap: .cghidEventTap)
                usleep(5000)
                let keyUp = CGEvent(keyboardEventSource: source, virtualKey: aKeyCode, keyDown: false)
                keyUp?.post(tap: .cghidEventTap)
            }
        }
    }
    
    private func pressEnter() {
        guard let source = CGEventSource(stateID: .hidSystemState) else { return }
        
        // Key code for Return key
        let keyCode: CGKeyCode = 0x24
        
        // Create key down event
        let keyDown = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: true)
        keyDown?.post(tap: .cghidEventTap)
        
        // Create key up event
        let keyUp = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: false)
        keyUp?.post(tap: .cghidEventTap)
    }
    
    private func pressTab() {
        guard let source = CGEventSource(stateID: .hidSystemState) else { return }
        
        // Key code for Tab key
        let keyCode: CGKeyCode = 0x30
        
        // Create key down event
        let keyDown = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: true)
        keyDown?.post(tap: .cghidEventTap)
        
        // Create key up event
        let keyUp = CGEvent(keyboardEventSource: source, virtualKey: keyCode, keyDown: false)
        keyUp?.post(tap: .cghidEventTap)
    }
    
    // Helper function to convert characters to key codes
    private func keyCodeForChar(_ character: String) -> (keyCode: CGKeyCode, modifiers: CGEventFlags) {
        // This is a simplified implementation - a complete implementation would map all characters
        // to their corresponding key codes and modifiers
        
        let char = character.first ?? " "
        
        // Check if it's a capital letter
        if char.isUppercase && char.isLetter {
            // Find the lowercase key code and add shift modifier
            let lowerChar = String(char).lowercased().first!
            let keyCode = self.basicKeyCodeMap[lowerChar] ?? 0
            return (keyCode, .maskShift)
        }
        
        // Check for special characters that require shift
        if let (keyCode, _) = self.shiftKeyCodeMap[char] {
            return (keyCode, .maskShift)
        }
        
        // Regular character
        if let keyCode = self.basicKeyCodeMap[char] {
            return (keyCode, [])
        }
        
        // For characters not in our map, try to use Unicode input method
        print("Character not found in keymap: \(char)")
        return (0x09, []) // Default to 'v' key (for paste fallback)
    }
    
    // Basic mapping of characters to key codes (limited set for demonstration)
    private let basicKeyCodeMap: [Character: CGKeyCode] = [
        // Letters - verified key codes for macOS
        "a": 0x00, "b": 0x0B, "c": 0x08, "d": 0x02, "e": 0x0E, "f": 0x03, "g": 0x05, "h": 0x04,
        "i": 0x22, "j": 0x26, "k": 0x28, "l": 0x25, "m": 0x2E, "n": 0x2D, "o": 0x1F, "p": 0x23,
        "q": 0x0C, "r": 0x0F, "s": 0x01, "t": 0x11, "u": 0x20, "v": 0x09, "w": 0x0D, "x": 0x07,
        "y": 0x10, "z": 0x06, 
        
        // Numbers and common symbols
        " ": 0x31, "1": 0x12, "2": 0x13, "3": 0x14, "4": 0x15, "5": 0x17,
        "6": 0x16, "7": 0x1A, "8": 0x1C, "9": 0x19, "0": 0x1D, "-": 0x1B, "=": 0x18, ";": 0x29,
        "'": 0x27, ",": 0x2B, ".": 0x2F, "/": 0x2C, "\\": 0x2A, "`": 0x32, "[": 0x21, "]": 0x1E,
        "\t": 0x30, "\n": 0x24, "\r": 0x24
    ]
    
    // Mapping for characters that require shift key
    private let shiftKeyCodeMap: [Character: (CGKeyCode, CGEventFlags)] = [
        "!": (0x12, .maskShift), "@": (0x13, .maskShift), "#": (0x14, .maskShift),
        "$": (0x15, .maskShift), "%": (0x17, .maskShift), "^": (0x16, .maskShift),
        "&": (0x1A, .maskShift), "*": (0x1C, .maskShift), "(": (0x19, .maskShift),
        ")": (0x1D, .maskShift), "_": (0x1B, .maskShift), "+": (0x18, .maskShift),
        "{": (0x21, .maskShift), "}": (0x1E, .maskShift), "|": (0x2A, .maskShift),
        ":": (0x29, .maskShift), "\"": (0x27, .maskShift), "<": (0x2B, .maskShift),
        ">": (0x2F, .maskShift), "?": (0x2C, .maskShift), "~": (0x32, .maskShift)
    ]
    
    @objc private func openGitHub() {
        if let url = URL(string: "https://github.com/bunnysayzz") {
            NSWorkspace.shared.open(url)
        }
    }
} 
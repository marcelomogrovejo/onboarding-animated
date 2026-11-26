//
//  FocusScene.swift
//  OnboardingFancyDemo.SwiftUI
//
//  Created by Marcelo Mogrovejo on 26/11/2026.
//

import SwiftUI
import SpriteKit

final class FocusScene: SKScene {
    private let chips: [Chip]
    private let displayScale: CGFloat
    private let backgroundColorConfig: SKColor
    private let restitution: CGFloat
    private let gravityY: CGFloat
    private let startDelay: TimeInterval
    private let onSelectionChange: ([String]) -> Void
    private var chipNodes: [(node: SKSpriteNode, chip: Chip)] = []
    private var selectedChips: Set<UUID> = []

    init(size: CGSize, chips: [Chip], displayScale: CGFloat, backgroundColor: SKColor, gravityY: CGFloat, bounceFactor: CGFloat, startDelay: TimeInterval, onSelectionChange: @escaping ([String]) -> Void) {
        self.chips = chips
        self.displayScale = displayScale
        self.backgroundColorConfig = backgroundColor
        self.gravityY = gravityY
        self.restitution = bounceFactor
        self.startDelay = startDelay
        self.onSelectionChange = onSelectionChange
        super.init(size: size)
        scaleMode = .resizeFill
    }

    required init?(coder: NSCoder) { nil }

    override func didMove(to view: SKView) {
        backgroundColor = backgroundColorConfig
        let extendedFrame = CGRect(x: frame.minX, y: frame.minY, width: frame.width, height: frame.height + 1000)
        physicsBody = SKPhysicsBody(edgeLoopFrom: extendedFrame)
        physicsWorld.gravity = CGVector(dx: 0, dy: gravityY)
        let attractor = SKFieldNode.radialGravityField()
        attractor.categoryBitMask = 0x40
        attractor.strength = 0.0
        attractor.falloff = 0.0
        attractor.minimumRadius = 100
        attractor.position = CGPoint(x: frame.minX, y: frame.height * 0.2)
        addChild(attractor)
        DispatchQueue.main.asyncAfter(deadline: .now() + startDelay) {
            self.spawn(y: self.frame.height + 200)
        }
    }

    private func spawn(y: CGFloat) {
        for(i, chip) in chips.enumerated() {
            let view = renderedChipView(chip, selected: false)
            let image = render(view: view)
            let texture = SKTexture(image: image)
            let node = SKSpriteNode(texture: texture)
            node.size = image.size
            let corner = node.size.height / 2
            let bodyRect = CGRect(origin: CGPoint(x: -node.size.width / 2, y: -node.size.height / 2), size: node.size)
            let path = CGPath(roundedRect: bodyRect, cornerWidth: corner, cornerHeight: corner, transform: nil)
            node.physicsBody = SKPhysicsBody(polygonFrom: path)
            node.physicsBody?.restitution = restitution
            node.physicsBody?.usesPreciseCollisionDetection = true
            node.name = chip.id.uuidString
            let w = node.frame.width
            let x = CGFloat.random(in: (w / 2 + 16)...(size.width - w / 2 - 16))
            node.position = CGPoint(x: x, y: y + CGFloat.random(in: 0...80))
            node.alpha = 0
            node.run(.sequence([.wait(forDuration: 0.01 * Double(i)), .fadeIn(withDuration: 0)]))
            addChild(node)
            chipNodes.append((node, chip))
        }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let location = touches.first?.location(in: self) else { return }
        if let touched = nodes(at: location).compactMap({ $0 as? SKSpriteNode }).first,
           let match = chipNodes.first(where: { $0.node == touched }) {
            let id = match.chip.id
            let isSelected = selectedChips.contains(id)
            if isSelected { selectedChips.remove(id) }
            else { selectedChips.insert(id) }
            let newView = renderedChipView(match.chip, selected: !isSelected)
            let newImage = render(view: newView)
            touched.texture = SKTexture(image: newImage)
            let selectedTitles = chipNodes
                .filter { selectedChips.contains($0.chip.id) }
                .map { $0.chip.title }
            onSelectionChange(selectedTitles)
        }
    }

    private func renderedChipView(_ chip: Chip, selected: Bool) -> some View {
        HStack(spacing: 12) {
            Image(systemName: chip.icon).resizable().scaledToFit()
                .frame(width: 20, height: 20).foregroundStyle(chip.color)
            Text(chip.title)
                .font(.system(size: 17)).bold().foregroundStyle(.black)
        }
        .padding(.horizontal, 18).padding(.vertical, 12)
        .background(chip.color.opacity(0.1), in: Capsule())
        .overlay( Capsule().strokeBorder(Color.black, lineWidth: selected ? 2 : 0) )
    }

    private func render(view: some View) -> UIImage {
        let renderer = ImageRenderer(content: view)
        renderer.scale = displayScale
        renderer.isOpaque = false
        return renderer.uiImage ?? UIImage()
    }
}

extension Color {
    /// Approximate CSS Magenta (#FF00FF)
    static let magenta = Color(.sRGB, red: 1.0, green: 0.0, blue: 1.0, opacity: 1.0)
    /// Approximate LimeGreen (#32CD32)
    static let lime = Color(.sRGB, red: 0.196, green: 0.804, blue: 0.196, opacity: 1.0)
    /// Approximate OrangeRed (#FF4500)
    static let orangeRed = Color(.sRGB, red: 1.0, green: 0.2706, blue: 0.0, opacity: 1.0)
    /// A slightly lighter brown variant
    static let brown2 = Color(.sRGB, red: 0.65, green: 0.40, blue: 0.25, opacity: 1.0)
}

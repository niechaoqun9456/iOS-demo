import SwiftUI

struct ContentView: View {
    @State private var selectedTab: HomeTab
    @State private var toastMessage: String?
    @State private var toastTask: Task<Void, Never>?

    init(selectedTab: HomeTab = HomeTab.fromLaunchArguments()) {
        _selectedTab = State(initialValue: selectedTab)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Theme.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                TopAppBar()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        HeroCard {
                            showToast("Explore")
                        }
                        .padding(.top, 16)
                        .padding(.horizontal, 16)

                        RecentSection { title in
                            showToast(title)
                        }
                        .padding(.top, 20)

                        ListSection { title in
                            showToast(title)
                        }
                        .padding(.top, 24)
                    }
                    .padding(.bottom, 96)
                }

                BottomNavigationBar(selectedTab: $selectedTab)
            }
            .ignoresSafeArea(edges: .bottom)

            VStack {
                Spacer(minLength: 0)
                HStack {
                    Spacer(minLength: 0)
                    FloatingActionButton {
                        showToast("Create")
                    }
                    .padding(.trailing, 16)
                    .padding(.bottom, 84)
                }
            }
            .ignoresSafeArea()

            if let toastMessage {
                VStack {
                    Spacer(minLength: 0)
                    ToastBanner(message: toastMessage)
                        .padding(.bottom, 156)
                }
                .ignoresSafeArea()
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .allowsHitTesting(false)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: toastMessage)
        .preferredColorScheme(.dark)
    }

    private func showToast(_ message: String) {
        toastTask?.cancel()
        toastMessage = message
        toastTask = Task { @MainActor in
            try? await Task.sleep(for: .seconds(1.6))
            guard !Task.isCancelled else { return }
            toastMessage = nil
        }
    }
}

private struct TopAppBar: View {
    var body: some View {
        HStack {
            Text("For You")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(.white)
                .padding(.leading, 24)

            Spacer(minLength: 0)

            Circle()
                .fill(Theme.avatarFill.opacity(0.4))
                .frame(width: 36, height: 36)
                .padding(.trailing, 16)
                .accessibilityLabel("Profile avatar")
        }
        .frame(maxWidth: .infinity)
        .frame(height: 64)
        .background(Theme.surface)
    }
}

private struct HeroCard: View {
    let onExplore: () -> Void

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Theme.heroStart, Theme.heroEnd],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

            VStack(alignment: .leading, spacing: 0) {
                Text("Dynamic Color")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white.opacity(0.7))

                Text("Material You 3\nis here")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .lineSpacing(5.6)
                    .padding(.top, 4)

                Spacer(minLength: 0)

                Button(action: onExplore) {
                    Text("Explore")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                        .frame(width: 100, height: 36)
                        .background(Capsule().fill(Color.white.opacity(0.2)))
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("hero-explore")
            }
            .padding(.top, 24)
            .padding(.leading, 24)
            .padding(.bottom, 16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: Theme.glow.opacity(0.4), radius: 16, x: 0, y: 12)
    }
}

private struct RecentSection: View {
    let onSelect: (String) -> Void

    private let cards: [(title: String, background: Color, foreground: Color)] = [
        ("Design", Theme.designCard, Theme.onPastel),
        ("Projects", Theme.projectsCard, Theme.onPastel),
        ("Archive", Theme.archiveCard, .white),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)
                .padding(.leading, 16)

            HStack(spacing: 12) {
                ForEach(cards, id: \.title) { card in
                    Button {
                        onSelect(card.title)
                    } label: {
                        Text(card.title)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(card.foreground)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                            .padding(.leading, 12)
                            .padding(.bottom, 16)
                            .frame(height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .fill(card.background)
                            )
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("recent-\(card.title.lowercased())")
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

private struct ListSection: View {
    let onSelect: (String) -> Void

    private let rows: [(title: String, subtitle: String)] = [
        ("Settings", "Manage preferences"),
        ("Notifications", "3 new alerts"),
        ("Privacy", "Control your data"),
    ]

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(rows.enumerated()), id: \.element.title) { index, row in
                Button {
                    onSelect(row.title)
                } label: {
                    HStack(spacing: 16) {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Theme.avatarFill.opacity(0.2))
                            .frame(width: 40, height: 40)

                        VStack(alignment: .leading, spacing: 1) {
                            Text(row.title)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(.white)
                            Text(row.subtitle)
                                .font(.system(size: 13, weight: .regular))
                                .foregroundStyle(.white.opacity(0.5))
                        }

                        Spacer(minLength: 0)
                    }
                    .padding(.leading, 16)
                    .padding(.trailing, 16)
                    .padding(.top, 16)
                    .frame(maxWidth: .infinity)
                    .frame(height: 64, alignment: .top)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("list-\(row.title.lowercased())")
                .overlay(alignment: .bottom) {
                    if index < rows.count - 1 {
                        Rectangle()
                            .fill(Color.white.opacity(0.08))
                            .frame(height: 0.5)
                            .padding(.leading, 72)
                            .padding(.trailing, 16)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .background(Theme.surface)
    }
}

private struct FloatingActionButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("+")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(Theme.onPastel)
                .frame(width: 56, height: 56)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(Theme.designCard)
                )
                .shadow(color: Theme.glow.opacity(0.4), radius: 8, x: 0, y: 4)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("fab")
        .accessibilityLabel("Create")
    }
}

private struct BottomNavigationBar: View {
    @Binding var selectedTab: HomeTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(HomeTab.allCases) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    VStack(spacing: 12) {
                        ZStack {
                            if selectedTab == tab {
                                Capsule()
                                    .fill(Theme.tabIndicator)
                                    .frame(width: 64, height: 32)
                            }
                        }
                        .frame(height: 32)

                        Text(tab.rawValue)
                            .font(.system(size: 12, weight: selectedTab == tab ? .medium : .regular))
                            .foregroundStyle(selectedTab == tab ? Color.white : Color.white.opacity(0.5))
                    }
                    .padding(.top, 12)
                    .frame(maxWidth: .infinity)
                    .frame(height: 80, alignment: .top)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("tab-\(tab.rawValue.lowercased())")
                .accessibilityAddTraits(selectedTab == tab ? .isSelected : [])
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(Theme.surface)
    }
}

private struct ToastBanner: View {
    let message: String

    var body: some View {
        Text(message)
            .font(.system(size: 14, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(Theme.surface.opacity(0.96))
                    .overlay(
                        Capsule()
                            .stroke(Color.white.opacity(0.08), lineWidth: 0.5)
                    )
            )
            .accessibilityIdentifier("toast")
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}

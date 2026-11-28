import SwiftUI

// Tab order/labels match the Android app's bottom nav exactly: Home, Feed,
// Hub, Cart, LayerAI. Track Order isn't its own tab on Android either — on
// both platforms it's reached from the account tab (Hub) instead.
//
// Each tab tints differently when selected, same spirit as the website's
// multi-color gradient identity rather than one flat accent everywhere:
// Home/Feed/Hub stay the core brand green, Cart picks up the sky blue,
// LayerAI gets the purple it already uses for its own icon.
private enum AppTab: Hashable {
    case home, feed, hub, cart, layerAI
}

struct RootView: View {
    @EnvironmentObject private var session: SessionStore
    @EnvironmentObject private var cart: CartStore
    @State private var selection: AppTab = .home

    var body: some View {
        if session.isLoading {
            ProgressView("Loading Nextlayer3D…")
        } else {
            TabView(selection: $selection) {
                NavigationStack {
                    ProductListView()
                }
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(AppTab.home)

                NavigationStack {
                    FeedView()
                }
                .tabItem { Label("Feed", systemImage: "square.stack") }
                .tag(AppTab.feed)

                NavigationStack {
                    AccountView()
                }
                .tabItem { Label("Hub", systemImage: "person.crop.circle") }
                .tag(AppTab.hub)

                NavigationStack {
                    CartView()
                }
                .tabItem { Label("Cart", systemImage: "cart") }
                .badge(cart.itemCount)
                .tag(AppTab.cart)

                NavigationStack {
                    LayerAiView()
                }
                .tabItem { Label("LayerAI", systemImage: "sparkles") }
                .tag(AppTab.layerAI)
            }
            .tint(tintColor)
        }
    }

    private var tintColor: Color {
        switch selection {
        case .home, .feed, .hub: return AccentColors.nlGreen
        case .cart: return AccentColors.nlSky
        case .layerAI: return AccentColors.nlPurple
        }
    }
}

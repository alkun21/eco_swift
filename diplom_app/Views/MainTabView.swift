//
//  MainTabView.swift
//  diplom_app
//
//  Нижняя навигация: Главная, Каталог, Сканер (центр), Карта, Профиль.
//

import SwiftUI
import MapKit

enum TabItem: Int, CaseIterable {
    case home = 0
    case catalog
    case scan
    case map
    case profile
}

struct MainTabView: View {
    @Binding var isLoggedIn: Bool
    @Binding var userNickname: String
    @State private var selectedTab: TabItem = .home

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .home:
                    HomeView(nickname: userNickname)
                case .catalog:
                    CatalogPlaceholderView()
                case .scan:
                    ScannerAssistantView()
                case .map:
                    MapPlaceholderView()
                case .profile:
                    ProfileView(
                        nickname: userNickname,
                        onLogout: {
                            isLoggedIn = false
                        }
                    )
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            tabBar
        }
        .ignoresSafeArea(edges: .bottom)
    }

    private var tabBar: some View {
        HStack(spacing: 0) {
            tabButton(.home, icon: "house")
            tabButton(.catalog, icon: "square.stack.3d.up")
            scanButton
            tabButton(.map, icon: "mappin.circle")
            tabButton(.profile, icon: "person")
        }
        .padding(.horizontal, 7)
        .padding(.top, 20)
        .padding(.bottom, 24)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.08), radius: 12, y: -4)
        .padding(.horizontal, 1)
    }

    private func tabButton(_ tab: TabItem, icon: String) -> some View {
        Button {
            selectedTab = tab
        } label: {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(selectedTab == tab ? Color.appTextPrimary : Color.appTextDark.opacity(0.5))
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    private var scanButton: some View {
        Button {
            selectedTab = .scan
        } label: {
            ZStack {
                Circle()
                    .fill(Color.appTextPrimary)
                    .frame(width: 56, height: 56)
                Image(systemName: "viewfinder")
                    .font(.system(size: 26))
                    .foregroundColor(.white)
            }
            .offset(y: -2)
        }
        .buttonStyle(.plain)
    }
}

// Заглушки для вкладок (позже заменить на реальные экраны)
struct CatalogPlaceholderView: View {
    var body: some View {
        Text("Каталог")
            .font(AppFonts.h2)
            .foregroundColor(Color.appTextPrimary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.appBackground)
    }
}

struct ScanPlaceholderView: View {
    var body: some View {
        Text("Сканер")
            .font(AppFonts.h2)
            .foregroundColor(Color.appTextPrimary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.appBackground)
    }
}

struct MapPlaceholderView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 51.16, longitude: 71.43), // центр по точкам в Астане
        span: MKCoordinateSpan(latitudeDelta: 0.18, longitudeDelta: 0.18)
    )

    // Реальные пункты приёма/переработки в Астане
    private let points: [MapPoint] = [
        MapPoint(
            title: "LS ASTANA — перерабатываемые отходы",
            coordinate: CLLocationCoordinate2D(latitude: 51.12889005814676, longitude: 71.49277458852514)
        ),
        MapPoint(
            title: "Qarqyn — приём вещей в дар",
            coordinate: CLLocationCoordinate2D(latitude: 51.127113943142994, longitude: 71.42218862673906)
        ),
        MapPoint(
            title: "Приём макулатуры",
            coordinate: CLLocationCoordinate2D(latitude: 51.221989802523915, longitude: 71.39518030396728)
        ),
        MapPoint(
            title: "Qazaq Kat — катализаторы",
            coordinate: CLLocationCoordinate2D(latitude: 51.19725532635199, longitude: 71.34745843814527)
        ),
        MapPoint(
            title: "Taza Qala — переработка отходов",
            coordinate: CLLocationCoordinate2D(latitude: 51.097745902815035, longitude: 71.42034900396729)
        )
    ]

    var body: some View {
        ZStack(alignment: .topLeading) {
            Map(coordinateRegion: $region, annotationItems: points) { point in
                MapAnnotation(coordinate: point.coordinate) {
                    VStack(spacing: 4) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title2)
                            .foregroundColor(.appPrimaryGreen)
                        Text(point.title)
                            .font(AppFonts.bodySmall)
                            .foregroundColor(.appTextDark)
                            .padding(6)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.appBackgroundWhite.opacity(0.9))
                            )
                    }
                }
            }
            .ignoresSafeArea(edges: .bottom)

            VStack(alignment: .leading, spacing: 8) {
                Text("Карта точек переработки")
                    .font(AppFonts.h2)
                    .foregroundColor(.appTextPrimary)
                Text("Пины на карте — пример мест, где могут принимать вторсырьё.")
                    .font(AppFonts.bodySmall)
                    .foregroundColor(.appTextDark)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.appBackgroundWhite.opacity(0.9))
            )
            .padding(.top, 16)
            .padding(.leading, 16)
        }
    }
}

struct MapPoint: Identifiable {
    let id = UUID()
    let title: String
    let coordinate: CLLocationCoordinate2D
}

#Preview {
    MainTabView(isLoggedIn: .constant(true), userNickname: .constant("NickName"))
}

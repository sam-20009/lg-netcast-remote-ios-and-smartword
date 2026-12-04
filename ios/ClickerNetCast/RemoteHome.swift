import SwiftUI
struct RemoteHome: View {
    @State private var tab = 0
    @State private var ip = ""
    @State private var showConnect = false
    var body: some View {
        ZStack {
            Color(red: 0.025, green: 0.03, blue: 0.045).ignoresSafeArea()
            VStack(spacing: 22) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("iClick").font(.system(size: 12, weight: .bold, design: .rounded)).tracking(2.2).foregroundStyle(.white.opacity(0.55))
                        Text("Living Room").font(.system(size: 25, weight: .semibold, design: .rounded)).foregroundStyle(.white)
                    }
                    Spacer()
                    Button { showConnect = true } label: {
                        Image(systemName: "tv").font(.title3).foregroundStyle(.white).frame(width: 48, height: 48).background(.white.opacity(0.1), in: Circle())
                    }
                }.padding(.horizontal, 24).padding(.top, 18)
                Spacer(minLength: 2)
                VStack(spacing: 14) {
                    HStack {
                        Label("REMOTE", systemImage: "circle.fill").font(.system(size: 10, weight: .bold)).tracking(2).foregroundStyle(.white.opacity(0.45))
                        Spacer()
                        Image(systemName: "wave.3.right").foregroundStyle(.white.opacity(0.4))
                    }
                    ZStack {
                        RoundedRectangle(cornerRadius: 32).fill(.white.opacity(0.025))
                        RoundedRectangle(cornerRadius: 32).stroke(.white.opacity(0.09), lineWidth: 1).padding(8)
                        VStack(spacing: 0) {
                            pad("chevron.up")
                            HStack {
                                pad("chevron.left")
                                Spacer()
                                Text("OK").font(.system(size: 14, weight: .semibold)).tracking(1).foregroundStyle(.white).frame(width: 66, height: 66).background(.white.opacity(0.12), in: Circle())
                                Spacer()
                                pad("chevron.right")
                            }
                            pad("chevron.down")
                        }.padding(24)
                    }.frame(height: 285)
                    HStack {
                        Label("Touch surface", systemImage: "hand.draw")
                        Spacer()
                        Text("Swipe to navigate")
                    }.font(.system(size: 11, weight: .medium)).foregroundStyle(.white.opacity(0.45))
                }
                .padding(20)
                .background(LinearGradient(colors: [.white.opacity(0.09), .white.opacity(0.025)], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 40))
                .overlay(RoundedRectangle(cornerRadius: 40).stroke(.white.opacity(0.09), lineWidth: 1))
                .padding(.horizontal, 20)
                HStack {
                    action("chevron.left", "Back")
                    Spacer()
                    action("house", "Home")
                    Spacer()
                    action("playpause", "Play/Pause")
                    Spacer()
                    action("ellipsis", "More")
                }.padding(.horizontal, 30)
                Spacer(minLength: 2)
                HStack {
                    tabButton("Remote", "rectangle.roundedtop", 0)
                    tabButton("Apps", "square.grid.2x2", 1)
                    tabButton("Keyboard", "keyboard", 2)
                    tabButton("Settings", "slider.horizontal.3", 3)
                }.padding(.vertical, 15).background(.white.opacity(0.045))
            }
        }
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showConnect) {
            NavigationStack {
                Form {
                    Section("Television") {
                        TextField("TV IP address", text: $ip).keyboardType(.decimalPad)
                        Button("Save TV") { showConnect = false }
                    }
                    Section {
                        Text("This is an early interface preview. TV discovery, pairing and command transport are not connected yet.").font(.footnote)
                    }
                }
                .navigationTitle("Connect TV")
                .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { showConnect = false } } }
            }.presentationDetents([.medium])
        }
    }
    private func pad(_ name: String) -> some View {
        Button {} label: {
            Image(systemName: name).font(.system(size: 17, weight: .semibold)).foregroundStyle(.white.opacity(0.85))
                .frame(maxWidth: .infinity).frame(height: 48).contentShape(Rectangle())
        }
    }
    private func action(_ icon: String, _ title: String) -> some View {
        Button {} label: {
            VStack(spacing: 7) {
                Image(systemName: icon).font(.system(size: 18)).frame(width: 48, height: 48).background(.white.opacity(0.09), in: Circle())
                Text(title).font(.system(size: 10)).foregroundStyle(.white.opacity(0.5))
            }.foregroundStyle(.white)
        }
    }
    private func tabButton(_ title: String, _ icon: String, _ index: Int) -> some View {
        Button { tab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon)
                Text(title).font(.system(size: 10))
            }.foregroundStyle(tab == index ? .white : .white.opacity(0.4)).frame(maxWidth: .infinity)
        }
    }
}

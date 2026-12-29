import SwiftUI

struct ContentView: View {
    @State private var isUnlocked = false
    @State private var passwordInput = ""
    @State private var showError = false
    @State private var statusMessage = "Pronto para iniciar"
    @State private var sensiLevel: Double = 85
    @State private var gameBoosterOn = false
    @State private var focusModeOn = false

    let neonPurple = Color(red: 0.72, green: 0.15, blue: 1.0)
    let darkBg = Color(red: 0.05, green: 0.01, blue: 0.10)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [darkBg, Color(red: 0.14, green: 0.02, blue: 0.25), darkBg],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if isUnlocked {
                mainPanelView
            } else {
                loginView
            }
        }
    }

    var loginView: some View {
        VStack(spacing: 24) {
            Spacer()

            Text("PAINEL FF")
                .font(.system(size: 36, weight: .black, design: .rounded))
                .foregroundColor(.white)
                .shadow(color: neonPurple, radius: 14)
                .shadow(color: neonPurple.opacity(0.8), radius: 24)

            Text("Digite a senha para entrar")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.75))

            SecureField("Senha", text: $passwordInput)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color.black.opacity(0.45))
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(neonPurple, lineWidth: 2)
                        .shadow(color: neonPurple, radius: 8)
                )
                .foregroundColor(.white)
                .padding(.horizontal, 32)

            if showError {
                Text("Senha incorreta! Tente novamente.")
                    .font(.caption.bold())
                    .foregroundColor(.pink)
            }

            Button(action: checkPassword) {
                Text("ENTRAR")
                    .font(.headline.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(neonPurple)
                    .cornerRadius(14)
                    .shadow(color: neonPurple, radius: 12)
            }
            .padding(.horizontal, 32)

            Spacer()
        }
    }

    var mainPanelView: some View {
        ScrollView {
            VStack(spacing: 18) {
                Text("PAINEL FF")
                    .font(.system(size: 30, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: neonPurple, radius: 12)
                    .padding(.top, 20)

                Text(statusMessage)
                    .font(.footnote.bold())
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.black.opacity(0.4))
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(neonPurple.opacity(0.8), lineWidth: 1)
                    )

                // Botão para abrir o Free Fire
                Button(action: openFreeFire) {
                    HStack {
                        Image(systemName: "flame.fill")
                        Text("ABRIR FREE FIRE")
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(colors: [neonPurple, Color.purple], startPoint: .leading, endPoint: .trailing)
                    )
                    .cornerRadius(16)
                    .shadow(color: neonPurple, radius: 12)
                }

                // Card Game Booster
                neonCard {
                    Toggle(isOn: $gameBoosterOn) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Game Booster (Dicas/Foco)")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text("Prepara checklist antes da partida")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.65))
                        }
                    }
                    .tint(neonPurple)
                    .applyGameBoosterChange(value: gameBoosterOn) { newValue in
                        statusMessage = newValue ? "Game Booster ativado!" : "Game Booster desativado"
                    }
                }

                // Card Sensibilidade (Guia / Referência)
                neonCard {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Guia de Sensibilidade")
                                .font(.headline)
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(Int(sensiLevel))")
                                .font(.headline.bold())
                                .foregroundColor(neonPurple)
                        }
                        Slider(value: $sensiLevel, in: 50...200, step: 1)
                            .tint(neonPurple)
                        Text("Sugestão Geral no jogo: \(Int(sensiLevel)) | Ponto Vermelho: \(max(50, Int(sensiLevel) - 10))")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.75))
                    }
                }

                // Botão Ajustes do iPhone (Acessibilidade / Toque)
                Button(action: openSettings) {
                    HStack {
                        Image(systemName: "gearshape.fill")
                        Text("ABRIR AJUSTES DO IPHONE")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(14)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(neonPurple, lineWidth: 1.5)
                    )
                }

                // Card Modo Foco
                neonCard {
                    Toggle(isOn: $focusModeOn) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Lembrete: Não Perturbe")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text("Evite notificações durante a partida")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.65))
                        }
                    }
                    .tint(neonPurple)
                    .applyFocusModeChange(value: focusModeOn) { newValue in
                        statusMessage = newValue ? "Lembrete de foco ativo!" : "Lembrete desativado"
                    }
                }

                Button("Bloquear Painel") {
                    isUnlocked = false
                    passwordInput = ""
                    showError = false
                }
                .font(.footnote.bold())
                .foregroundColor(.white.opacity(0.6))
                .padding(.top, 8)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 30)
        }
    }

    func neonCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .padding()
            .background(Color.black.opacity(0.45))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(neonPurple.opacity(0.9), lineWidth: 1.5)
                    .shadow(color: neonPurple.opacity(0.6), radius: 6)
            )
    }

    func checkPassword() {
        if passwordInput.lowercased().trimmingCharacters(in: .whitespacesAndNewlines) == "painel" {
            showError = false
            withAnimation {
                isUnlocked = true
            }
        } else {
            showError = true
        }
    }

    func openFreeFire() {
        guard let url = URL(string: "freefire://") else { return }
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
            statusMessage = "Abrindo Free Fire..."
        } else {
            statusMessage = "Free Fire não encontrado ou não permitido."
        }
    }

    func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }
}

private extension View {
    @ViewBuilder
    func applyGameBoosterChange(value: Bool, action: @escaping (Bool) -> Void) -> some View {
        if #available(iOS 17.0, *) {
            self.onChange(of: value) { _, newValue in
                action(newValue)
            }
        } else {
            self.onChange(of: value, perform: action)
        }
    }

    @ViewBuilder
    func applyFocusModeChange(value: Bool, action: @escaping (Bool) -> Void) -> some View {
        if #available(iOS 17.0, *) {
            self.onChange(of: value) { _, newValue in
                action(newValue)
            }
        } else {
            self.onChange(of: value, perform: action)
        }
    }
}

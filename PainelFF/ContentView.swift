import SwiftUI
import UIKit

struct ContentView: View {
    @State private var isUnlocked = false
    @State private var passwordInput = ""
    @State private var showError = false
    @State private var statusMessage = "Pronto para iniciar"
    @State private var sensiLevel: Double = 85
    @State private var gameBoosterOn = false
    @State private var focusModeOn = false
    @State private var codeInput = ""
    @State private var parsedCount = 0
    @State private var isApplying = false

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
        .onAppear {
            prepareLocalStorage()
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
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.black.opacity(0.4))
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(neonPurple.opacity(0.8), lineWidth: 1)
                    )

                // Espaço para colar códigos de qualquer tamanho + botão APLICAR
                neonCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Colar Códigos")
                                .font(.headline)
                                .foregroundColor(.white)
                            Spacer()
                            Text("Linhas: \(lineCount(in: codeInput)) • Lidos: \(parsedCount)")
                                .font(.caption.monospacedDigit())
                                .foregroundColor(.white.opacity(0.7))
                        }

                        ZStack(alignment: .topLeading) {
                            if codeInput.isEmpty {
                                Text("Cole aqui seus códigos (qualquer tamanho, mais de 1.000 linhas)...")
                                    .font(.footnote)
                                    .foregroundColor(.white.opacity(0.35))
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 12)
                                    .allowsHitTesting(false)
                            }

                            LargeCodeTextView(text: $codeInput)
                                .frame(height: 190)
                                .padding(6)
                        }
                        .background(Color.black.opacity(0.55))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(neonPurple.opacity(0.75), lineWidth: 1)
                        )

                        Button(action: applyLargeCodeInput) {
                            HStack {
                                if isApplying {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Image(systemName: "checkmark.circle.fill")
                                }
                                Text(isApplying ? "APLICANDO..." : "APLICAR")
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [neonPurple, Color.purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                            .shadow(color: neonPurple.opacity(0.8), radius: 10)
                        }
                        .disabled(isApplying)
                    }
                }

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
                    .applyBoolChange(value: gameBoosterOn) { newValue in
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
                    .applyBoolChange(value: focusModeOn) { newValue in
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

    func lineCount(in text: String) -> Int {
        guard !text.isEmpty else { return 0 }
        return text.components(separatedBy: .newlines).count
    }

    func prepareLocalStorage() {
        let fm = FileManager.default
        if let docsURL = fm.urls(for: .documentDirectory, in: .userDomainMask).first {
            let folderURL = docsURL.appendingPathComponent("CodigosAplicados", isDirectory: true)
            try? fm.createDirectory(at: folderURL, withIntermediateDirectories: true)
            statusMessage = fm.isWritableFileAtPath(folderURL.path)
                ? "Armazenamento local pronto"
                : "Verifique pasta do app"
        }
    }

    func applyLargeCodeInput() {
        let rawText = codeInput
        let trimmed = rawText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            statusMessage = "Cole um texto de códigos antes de clicar em APLICAR."
            return
        }

        isApplying = true
        statusMessage = "Processando \(lineCount(in: rawText)) linhas..."

        Task.detached(priority: .userInitiated) {
            let lines = rawText.components(separatedBy: .newlines)
            var validEntries: [String] = []
            var newSensi: Double?
            var newBooster: Bool?
            var newFocus: Bool?

            for line in lines {
                let item = line.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !item.isEmpty else { continue }
                validEntries.append(item)

                let lower = item.lowercased()
                if let num = Double(lower) {
                    newSensi = min(max(num, 50), 200)
                    continue
                }

                let separator: Character? = lower.contains("=") ? "=" : (lower.contains(":") ? ":" : nil)
                if let sep = separator {
                    let parts = lower.split(separator: sep, maxSplits: 1).map {
                        String($0).trimmingCharacters(in: .whitespaces)
                    }
                    if parts.count == 2 {
                        let key = parts[0]
                        let val = parts[1]
                        if ["sensi", "sensibilidade", "geral"].contains(key), let num = Double(val) {
                            newSensi = min(max(num, 50), 200)
                        } else if ["booster", "gamebooster"].contains(key) {
                            newBooster = ["on", "true", "1", "sim", "ativar"].contains(val)
                        } else if ["foco", "focus", "naoperturbe"].contains(key) {
                            newFocus = ["on", "true", "1", "sim", "ativar"].contains(val)
                        }
                    }
                }
            }

            if let docsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
                let savedFile = docsURL
                    .appendingPathComponent("CodigosAplicados", isDirectory: true)
                    .appendingPathComponent("ultimo_codigo.txt")
                try? rawText.write(to: savedFile, atomically: true, encoding: .utf8)
            }

            let count = validEntries.count
            await MainActor.run {
                parsedCount = count
                if let s = newSensi { sensiLevel = s }
                if let b = newBooster { gameBoosterOn = b }
                if let f = newFocus { focusModeOn = f }
                isApplying = false
                statusMessage = "Aplicado com sucesso: \(count) linhas lidas."
            }
        }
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

private struct LargeCodeTextView: UIViewRepresentable {
    @Binding var text: String

    func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()
        textView.backgroundColor = .clear
        textView.textColor = .white
        textView.tintColor = UIColor(red: 0.72, green: 0.15, blue: 1.0, alpha: 1.0)
        textView.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .regular)
        textView.autocapitalizationType = .none
        textView.autocorrectionType = .no
        textView.smartDashesType = .no
        textView.smartQuotesType = .no
        textView.delegate = context.coordinator
        textView.text = text
        return textView
    }

    func updateUIView(_ uiView: UITextView, context: Context) {
        if uiView.text != text {
            uiView.text = text
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(text: $text)
    }

    final class Coordinator: NSObject, UITextViewDelegate {
        @Binding var text: String

        init(text: Binding<String>) {
            _text = text
        }

        func textViewDidChange(_ textView: UITextView) {
            text = textView.text ?? ""
        }
    }
}

private extension View {
    @ViewBuilder
    func applyBoolChange(value: Bool, action: @escaping (Bool) -> Void) -> some View {
        if #available(iOS 17.0, *) {
            self.onChange(of: value) { _, newValue in
                action(newValue)
            }
        } else {
            self.onChange(of: value, perform: action)
        }
    }
}

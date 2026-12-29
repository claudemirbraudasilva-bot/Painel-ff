import SwiftUI

struct ContentView: View {
    @State private var turboAtivo = false
    @State private var fpsEstavel = false
    @State private var modoFoco = false
    @State private var statusTexto = "Pronto para otimizar"
    @State private var barraProgresso: CGFloat = 0.0
    @State private var carregando = false
    
    @AppStorage("sensiGeral") private var sensiGeral: Double = 95
    @AppStorage("sensiRedDot") private var sensiRedDot: Double = 85
    
    let roxoEscuro = Color(red: 0.08, green: 0.02, blue: 0.16)
    let roxoVibrante = Color(red: 0.65, green: 0.15, blue: 1.0)
    let roxoBrilhante = Color(red: 0.82, green: 0.45, blue: 1.0)
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [roxoEscuro, Color(red: 0.22, green: 0.04, blue: 0.38), roxoEscuro]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 6) {
                        Image(systemName: "flame.fill")
                            .font(.system(size: 46))
                            .foregroundStyle(roxoBrilhante)
                            .shadow(color: roxoVibrante, radius: 14)
                        
                        Text("FF PAINEL PRO")
                            .font(.system(size: 28, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(color: roxoVibrante, radius: 10)
                        
                        Text(statusTexto)
                            .font(.subheadline)
                            .foregroundColor(roxoBrilhante)
                    }
                    .padding(.top, 20)
                    
                    if carregando {
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white.opacity(0.15))
                                .frame(height: 12)
                            RoundedRectangle(cornerRadius: 10)
                                .fill(roxoVibrante)
                                .frame(width: barraProgresso * 300, height: 12)
                                .shadow(color: roxoBrilhante, radius: 8)
                        }
                        .frame(width: 300)
                        .animation(.easeInOut(duration: 0.6), value: barraProgresso)
                    }
                    
                    VStack(spacing: 16) {
                        Text("FUNÇÕES DO SISTEMA")
                            .font(.caption.bold())
                            .foregroundColor(.white.opacity(0.7))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        ToggleLinha(titulo: "Modo Turbo", subtitulo: "Prioridade visual e desempenho", icone: "bolt.fill", ativo: $turboAtivo, cor: roxoVibrante)
                        ToggleLinha(titulo: "Estabilizar FPS", subtitulo: "Menos engasgos visuais", icone: "speedometer", ativo: $fpsEstavel, cor: roxoVibrante)
                        ToggleLinha(titulo: "Modo Foco", subtitulo: "Dicas para evitar distrações", icone: "moon.stars.fill", ativo: $modoFoco, cor: roxoVibrante)
                    }
                    .padding()
                    .background(Color.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(roxoBrilhante.opacity(0.5), lineWidth: 1.5)
                    )
                    .cornerRadius(20)
                    .shadow(color: roxoVibrante.opacity(0.35), radius: 12)
                    
                    VStack(spacing: 12) {
                        Text("MINHA SENSIBILIDADE")
                            .font(.caption.bold())
                            .foregroundColor(.white.opacity(0.7))
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Geral")
                                Spacer()
                                Text("\(Int(sensiGeral))")
                                    .foregroundColor(roxoBrilhante)
                                    .bold()
                            }
                            Slider(value: $sensiGeral, in: 0...100, step: 1)
                                .tint(roxoVibrante)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text("Ponto Vermelho")
                                Spacer()
                                Text("\(Int(sensiRedDot))")
                                    .foregroundColor(roxoBrilhante)
                                    .bold()
                            }
                            Slider(value: $sensiRedDot, in: 0...100, step: 1)
                                .tint(roxoVibrante)
                        }
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.white.opacity(0.08))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(roxoBrilhante.opacity(0.5), lineWidth: 1.5)
                    )
                    .cornerRadius(20)
                    
                    Button(action: simularOtimizacao) {
                        HStack {
                            Image(systemName: "sparkles")
                            Text("OTIMIZAR AGORA")
                                .font(.headline.bold())
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white.opacity(0.15))
                        .foregroundColor(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(roxoBrilhante, lineWidth: 1.5)
                        )
                        .cornerRadius(16)
                    }
                    
                    Button(action: abrirFreeFire) {
                        HStack {
                            Image(systemName: "gamecontroller.fill")
                                .font(.title3)
                            Text("ABRIR FREE FIRE")
                                .font(.title3.weight(.heavy))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(colors: [roxoVibrante, roxoBrilhante], startPoint: .leading, endPoint: .trailing)
                        )
                        .foregroundColor(.white)
                        .cornerRadius(18)
                        .shadow(color: roxoVibrante.opacity(0.9), radius: 16, x: 0, y: 0)
                    }
                    .padding(.bottom, 30)
                }
                .padding(.horizontal)
            }
        }
    }
    
    func simularOtimizacao() {
        carregando = true
        barraProgresso = 0.2
        statusTexto = "Aplicando perfil gamer..."
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
            barraProgresso = 0.7
            statusTexto = "Salvando sensibilidade..."
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            barraProgresso = 1.0
            statusTexto = "Perfil pronto! Bom jogo."
            turboAtivo = true
        }
    }
    
    func abrirFreeFire() {
        if let url = URL(string: "freefire://") {
            UIApplication.shared.open(url) { sucesso in
                if !sucesso {
                    statusTexto = "Free Fire não encontrado neste iPhone"
                }
            }
        }
    }
}

struct ToggleLinha: View {
    let titulo: String
    let subtitulo: String
    let icone: String
    @Binding var ativo: Bool
    let cor: Color
    
    var body: some View {
        Toggle(isOn: $ativo) {
            HStack(spacing: 12) {
                Image(systemName: icone)
                    .font(.title3)
                    .foregroundColor(ativo ? cor : .gray)
                    .frame(width: 28)
                VStack(alignment: .leading, spacing: 2) {
                    Text(titulo)
                        .font(.headline)
                        .foregroundColor(.white)
                    Text(subtitulo)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.65))
                }
            }
        }
        .tint(cor)
    }
}

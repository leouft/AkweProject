import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'app_theme.dart';
import 'database_helper.dart';

// --- TELA DA GRADE DE SINTOMAS (Saúde - 3 e Saúde - 4) ---
class HealthSymptomsScreen extends StatefulWidget {
  final String bodyPart;

  const HealthSymptomsScreen({super.key, required this.bodyPart});

  @override
  State<HealthSymptomsScreen> createState() => _HealthSymptomsScreenState();
}

class _HealthSymptomsScreenState extends State<HealthSymptomsScreen> {
  int? selectedSymptomIndex;

  static const Set<String> _upperLimbParts = {
    'superior',
    'superiores',
    'membro_superior',
    'membros_superiores',
    'superior_dir',
    'superior_esq',
    'braco',
    'bracos',
    'braco_dir',
    'braco_esq',
    'antebraco',
    'antebracos',
    'antebraco_dir',
    'antebraco_esq',
    'mao',
    'maos',
    'mao_dir',
    'mao_esq',
    'ombro',
    'ombros',
    'ombro_dir',
    'ombro_esq',
    'cotovelo',
    'cotovelos',
    'cotovelo_dir',
    'cotovelo_esq',
  };

  static const Set<String> _lowerLimbParts = {
    'inferior',
    'inferiores',
    'membro_inferior',
    'membros_inferiores',
    'coxa',
    'coxas',
    'coxa_esq_tela',
    'coxa_dir_tela',
    'joelho',
    'joelhos',
    'canela',
    'canelas',
    'canela_esq_tela',
    'canela_dir_tela',
    'perna',
    'pernas',
    'perna_esq_tela',
    'perna_dir_tela',
    'tornozelo',
    'tornozelos',
    'calcanhar',
    'pe',
    'pes',
    'pe_esq_tela',
    'pe_dir_tela',
  };

  // ===================================================================
  // ID DAS TRADUCOES DA ABA SAUDE
  //  CORRIGIR AS QUE FALTOU DEPOIS
  // ===================================================================

  // ABA CABEÇA
  // ===================================================================
  final List<Map<String, dynamic>> headSymptoms = [
    {
      'label': 'Dor de cabeça',
      'icon': 'assets/icons/dor_cabeca.svg',
      'colored': 'false',
      // Dor de cabeça (aba CABEÇA) — linha 1, 1º bloco: cabeça laranja com raios em cima
      'id_traducao': 3389,
    },
    {
      'label': 'Enxaqueca',
      'icon': 'assets/icons/enxaqueca.svg',
      'colored': 'false',
      // Enxaqueca/dor de pescoço (aba CABEÇA) — linha 1, 2º bloco: cabeça de perfil com raios na testa
      'id_traducao': 3390,
    },
    {
      'label': 'Espirro/Gripe',
      'icon': 'assets/icons/espirro_gripe.svg',
      'colored': 'false',
      // Espirro/gripe (aba CABEÇA) — linha 1, 3º bloco: rosto de olhos fechados espirrando
      'id_traducao': 3391,
    },
    {
      'label': 'Tontura',
      'icon': 'assets/icons/tontura.svg',
      'colored': 'false',
      // Tontura (aba CABEÇA) — linha 2, 1º bloco: cabeça com estrelinhas girando em volta
      'id_traducao': null, // FALTANDO
    },
    {
      'label': 'Febre',
      'icon': 'assets/icons/febre.svg',
      'colored': 'false',
      // Febre (aba CABEÇA) — linha 2, 2º bloco: rostinho com cara de mal-estar
      'id_traducao': 3388,
    },
    {
      'label': 'Tosse',
      'icon': 'assets/icons/tosse.svg',
      'colored': 'false',
      // Tosse (aba CABEÇA) — linha 2, 3º bloco: pessoa de perfil com a mão na boca
      'id_traducao': 3393,
    },
    {
      'label': 'Problema de audição',
      'icon': 'assets/icons/problema_de_audicao.svg',
      'colored': 'false',
      // Problema de audição (aba CABEÇA) — linha 3, 1º bloco: orelha riscada
      'id_traducao': 3394,
    },
    {
      'label': 'Manchas/Alergia',
      'icon': 'assets/icons/manchas_alergia.svg',
      'colored': 'false',
      // Manchas/alergia (aba CABEÇA) — linha 3, 2º bloco: estrela/explosão pontiaguda
      'id_traducao': 3374,
    },
    {
      'label': 'Dor de dente',
      'icon': 'assets/icons/dor_de_dente.svg',
      'colored': 'false',
      // Dor de dente (aba CABEÇA) — linha 3, 3º bloco: dente com X e raio em cima
      'id_traducao': 3396,
    },
  ];

  // ABA BRAÇOS / MÃOS
  // ===================================================================
  final List<Map<String, dynamic>> upperLimbSymptoms = [
    {
      'label': 'Dormência na mão',
      'icon': 'assets/icons/dormao.svg',
      'colored': 'true',
      // Dormência na mão (aba BRAÇOS) — linha 1, 1º bloco: mão aberta só em contorno
      'id_traducao': 3366,
    },
    {
      'label': 'Dor no ombro',
      'icon': 'assets/icons/dorombro.svg',
      'colored': 'true',
      // Dor no ombro (aba BRAÇOS) — linha 1, 2º bloco: ombro em contorno com raios
      'id_traducao': 3405,
    },
    {
      'label': 'Dor no cotovelo',
      'icon': 'assets/icons/dorcotovelo.svg',
      'colored': 'true',
      // Dor no cotovelo (aba BRAÇOS) — linha 1, 3º bloco: braço dobrado com raios no cotovelo
      'id_traducao': 3408,
    },
    {
      'label': 'Dor geral',
      'icon': 'assets/icons/dorgeral.svg',
      'colored': 'true',
      // Dor geral (aba BRAÇOS) — linha 2, 1º bloco: braço pequeno laranja clarinho
      'id_traducao': 3397,
    },
    {
      'label': 'Fratura',
      'icon': 'assets/icons/fratura.svg',
      'colored': 'true',
      // Fratura no braço (aba BRAÇOS) — linha 2, 2º bloco: osso quebrado ao meio
      'id_traducao': 3381,
    },
    {
      'label': 'Dor no braço',
      'icon': 'assets/icons/dorbraco.svg',
      'colored': 'true',
      // Dor no braço quebrado (aba BRAÇOS) — linha 2, 3º bloco: pessoa segurando o braço com cara de dor
      'id_traducao': null, //FALTANDO
    },
    {
      'label': 'Ferimento na mão',
      'icon': 'assets/icons/machucadom.svg',
      'colored': 'true',
      // Ferimento na mão (aba BRAÇOS) — linha 3, 1º bloco: mão com gotas de sangue
      'id_traducao': null, // FALTANDO
    },
    {
      'label': 'Hematoma',
      'icon': 'assets/icons/ematoma.svg',
      'colored': 'true',
      // Hematoma no braço (aba BRAÇOS) — linha 3, 2º bloco: estrela/explosão pontiaguda
      'id_traducao': 3374,
    },
    {
      'label': 'Braço inchado',
      'icon': 'assets/icons/bracoinchado.svg',
      'colored': 'true',
      // Braço inchado (aba BRAÇOS) — linha 3, 3º bloco: braço dobrado com mancha rosa no cotovelo
      'id_traducao': 3369,
    },
    {
      'label': 'Queimação',
      'icon': 'assets/icons/queimacao.svg',
      'colored': 'true',
      // Queimação/queimadura no braço (aba BRAÇOS) — linha 4, 1º bloco: braço com fogo
      'id_traducao': 3373,
    },
    {
      'label': 'Formigamento',
      'icon': 'assets/icons/formigamento.svg',
      'colored': 'true',
      // Formigamento no braço (aba BRAÇOS) — linha 4, 2º bloco: braço esticado com tracinhos
      'id_traducao': 3386,
    },
    {
      'label': 'Sensação de peso',
      'icon': 'assets/icons/peso.svg',
      'colored': 'true',
      // Sensação de peso no braço (aba BRAÇOS) — linha 4, 3º bloco: braço com peso "W" em cima
      'id_traducao': 3372,
    },
    {
      'label': 'Rigidez',
      'icon': 'assets/icons/rigidez.svg',
      'colored': 'true',
      // Rigidez no braço (aba BRAÇOS) — linha 5, 1º bloco: mão em garra com risquinhos de tremor
      'id_traducao': 3377,
    },
  ];

  // ABA PERNAS / PÉS
  // ===================================================================
  final List<Map<String, dynamic>> lowerLimbSymptoms = [
    {
      'label': 'Dor no joelho',
      'icon': 'assets/icons/dornojoelho.svg',
      'colored': 'true',
      // Dor no joelho (aba PERNAS) — linha 1, 1º bloco: perna em contorno laranja clarinho
      'id_traducao': 3403,
    },
    {
      'label': 'Dor no calcanhar',
      'icon': 'assets/icons/dorcalcanhar.svg',
      'colored': 'true',
      // Dor no calcanhar (aba PERNAS) — linha 1, 2º bloco: pé em contorno com raios no calcanhar
      'id_traducao': 3409,
    },
    {
      'label': 'Formigamento no pé',
      'icon': 'assets/icons/formigamentope.svg',
      'colored': 'true',
      // Formigamento no pé (aba PERNAS) — linha 1, 3º bloco: sola do pé com dedos e um raio
      'id_traducao': 3366,
    },
    {
      'label': 'Ferimento na perna/pé',
      'icon': 'assets/icons/machucadop.svg',
      'colored': 'true',
      // Ferimento na perna/pé (aba PERNAS) — linha 2, 1º bloco: estrela/explosão pontiaguda
      'id_traducao': 3374,
    },
    {
      'label': 'Pé com gesso',
      'icon': 'assets/icons/pecgesso.svg',
      'colored': 'true',
      // Pé com gesso (aba PERNAS) — linha 2, 2º bloco: círculo azul com pé enfaixado
      'id_traducao': 3381,
    },
    {
      'label': 'Formigamento na perna',
      'icon': 'assets/icons/pernaformigando.svg',
      'colored': 'true',
      //  perna roxa(aba PERNAS) — linha 2, 3º bloco: perna com fundo lilás e raios roxos
      'id_traducao': null,
    },
    {
      'label': 'Perna inchada',
      'icon': 'assets/icons/pernainchada.svg',
      'colored': 'true',
      // Perna inchada (aba PERNAS) — linha 3, 1º bloco: duas pernas em pé, lado a lado
      'id_traducao': 3369,
    },
    {
      'label': 'Sensação de peso na perna',
      'icon': 'assets/icons/pesoperna.svg',
      'colored': 'true',
      // Sensação de peso na perna (aba PERNAS) — linha 3, 2º bloco: pé preso a bola de ferro
      'id_traducao': 3372,
    },
    {
      'label': 'Queimação na perna',
      'icon': 'assets/icons/queimacaoperna.svg',
      'colored': 'true',
      // Queimação/queimadura na perna (aba PERNAS) — linha 3, 3º bloco: perna vermelha com fogo
      'id_traducao': 3373,
    },
    {
      'label': 'Hematoma / Roxo na perna',
      'icon': 'assets/icons/roxoperna.svg',
      'colored': 'true',
      // Hematoma/roxo na perna (aba PERNAS) — linha 4, 1º bloco: perna com mancha roxa no joelho
      'id_traducao': 3374, //REPETIDO
    },
    {
      'label': 'Varizes',
      'icon': 'assets/icons/varizesp.svg',
      'colored': 'true',
      // Varizes (aba PERNAS) — linha 4, 2º bloco: perna com veias e carinha, fundo lilás
      'id_traducao': 3378,
    },
    {
      'label': 'Vermelhidão na perna',
      'icon': 'assets/icons/vermelhidaop.svg',
      'colored': 'true',
      // Vermelhidão na perna/dor na perna (aba PERNAS) — linha 4, 3º bloco: perna dobrada com vermelho no joelho
      'id_traducao': 3395,
    },
  ];

  bool get _isLowerLimb {
    final normalized = widget.bodyPart.trim().toLowerCase();
    if (_lowerLimbParts.contains(normalized)) {
      return true;
    }
    return normalized.contains('inferior') ||
        normalized.contains('coxa') ||
        normalized.contains('joelho') ||
        normalized.contains('canela') ||
        normalized.contains('perna') ||
        normalized.contains('tornozelo') ||
        normalized.contains('calcanhar') ||
        normalized.contains('pe');
  }

  bool get _isUpperLimb {
    final normalized = widget.bodyPart.trim().toLowerCase();
    if (_upperLimbParts.contains(normalized)) {
      return true;
    }
    return normalized.contains('superior') ||
        normalized.contains('braco') ||
        normalized.contains('antebraco') ||
        normalized.contains('mao') ||
        normalized.contains('ombro') ||
        normalized.contains('cotovelo');
  }

  List<Map<String, dynamic>> get symptoms {
    if (_isLowerLimb) {
      return lowerLimbSymptoms;
    }
    if (_isUpperLimb) {
      return upperLimbSymptoms;
    }
    return headSymptoms;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saúde',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppTheme.primary,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Selecione uma sintoma:',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: GridView.builder(
                  itemCount: symptoms.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final isSelected = selectedSymptomIndex == index;
                    final symptom = symptoms[index];
                    final useOriginalColors = symptom['colored'] == 'true';

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSymptomIndex = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.accentBeige
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.primary
                                : Colors.black.withOpacity(0.1),
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: SvgPicture.asset(
                          symptom['icon'] as String,
                          width: 36,
                          height: 36,
                          colorFilter: useOriginalColors
                              ? null
                              : const ColorFilter.mode(
                                  AppTheme.primary,
                                  BlendMode.srcIn,
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: GestureDetector(
                onTap: selectedSymptomIndex != null
                    ? () {
                        final selecionado = symptoms[selectedSymptomIndex!];
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HealthDetailScreen(
                              symptomName:
                                  selecionado['label'] as String? ?? '',
                              // Envia o id_traducao do ícone escolhido (null se não preenchido)
                              idTraducao: selecionado['id_traducao'] as int?,
                            ),
                          ),
                        );
                      }
                    : null,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selectedSymptomIndex != null
                        ? AppTheme.accentBeige
                        : Colors.grey.shade300,
                    border: Border.all(
                      color: selectedSymptomIndex != null
                          ? AppTheme.primary
                          : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: selectedSymptomIndex != null
                        ? Colors.white
                        : Colors.grey.shade500,
                    size: 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- TELA DE DETALHE / RELATO DO SINTOMA (Saúde - 5) ---
class HealthDetailScreen extends StatefulWidget {
  final String symptomName;
  final int? idTraducao;

  const HealthDetailScreen({
    super.key,
    required this.symptomName,
    this.idTraducao,
  });

  @override
  State<HealthDetailScreen> createState() => _HealthDetailScreenState();
}

class _HealthDetailScreenState extends State<HealthDetailScreen> {
  bool _carregando = true;
  Map<String, dynamic>? _palavra;

  // Player de áudio (mesmo pacote do dicionário: audioplayers)
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _carregarTraducao();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _carregarTraducao() async {
    // ID null: não faz consulta nenhuma.
    if (widget.idTraducao == null) {
      setState(() => _carregando = false);
      return;
    }

    try {
      final palavra = await DatabaseHelper().getPalavraPorIdTraducao(
        widget.idTraducao!,
      );
      if (!mounted) return;
      setState(() {
        _palavra = palavra;
        _carregando = false;
      });
    } catch (e) {
      print('Erro ao buscar tradução ${widget.idTraducao}: $e');
      if (!mounted) return;
      setState(() => _carregando = false);
    }
  }

  String? _texto(String campo) {
    final valor = _palavra?[campo]?.toString().trim();
    if (valor == null || valor.isEmpty) return null;
    return valor;
  }

  bool get _temAudio =>
      _texto('local_audio_path') != null || _texto('audio_url') != null;

  // Decide a fonte do áudio: arquivo local se existir, senão audio_url.
  Future<void> _tocarAudio() async {
    if (widget.idTraducao == null || _palavra == null) return;

    String? caminhoLocal = _texto('local_audio_path');
    if (caminhoLocal != null && !await File(caminhoLocal).exists()) {
      caminhoLocal = null;
    }
    final url = _texto('audio_url');

    if (caminhoLocal == null && url == null) {
      _mostrarAviso('Este sintoma ainda não tem áudio em Akwẽ.');
      return;
    }

    try {
      final tocou = await _reproduzir(caminhoLocal: caminhoLocal, url: url);
      if (tocou) {
        // Não bloqueia a tela; o método já trata falta de internet.
        DatabaseHelper().registrarReproducaoAudio(widget.idTraducao!);
      }
    } catch (e) {
      print('Erro ao reproduzir áudio: $e');
      _mostrarAviso('Não foi possível reproduzir o áudio.');
    }
  }

  // ===================================================================
  // >>> PONTO ÚNICO DE REPRODUÇÃO DE ÁUDIO (audioplayers) <<<
  // Toca o arquivo baixado no celular; se não existir, toca pela URL.
  // ===================================================================
  Future<bool> _reproduzir({String? caminhoLocal, String? url}) async {
    await _player.stop();
    if (caminhoLocal != null) {
      await _player.play(DeviceFileSource(caminhoLocal)); // áudio do celular
    } else {
      await _player.play(UrlSource(url!)); // áudio pela internet
    }
    return true;
  }

  void _mostrarAviso(String mensagem) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(mensagem)));
  }

  String get _textoAkwe {
    if (_carregando) return 'Carregando...';
    if (widget.idTraducao == null) {
      return 'Este sintoma ainda não possui uma tradução vinculada.';
    }
    if (_palavra == null) {
      return 'Tradução não encontrada ou ainda não sincronizada.\n'
          'Conecte o celular à internet e sincronize o app.';
    }
    return _texto('akwe') ?? '—';
  }

  String get _textoPortugues {
    if (_carregando) return 'Carregando...';
    if (_palavra == null) return '—';
    return _texto('portugues') ?? '—';
  }

  BoxDecoration get _cardDecoration => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.black.withOpacity(0.08)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.04),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final audioHabilitado = !_carregando && _palavra != null && _temAudio;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saúde',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: AppTheme.primary,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Text(
                'Sintoma:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(height: 30),

              // Card 1: Relato do sintoma em Akwẽ + botão de áudio
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: _cardDecoration,
                child: Column(
                  children: [
                    Text(
                      _textoAkwe,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: audioHabilitado ? _tocarAudio : null,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: audioHabilitado
                              ? AppTheme.primary
                              : Colors.grey.shade400,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.volume_up_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Card 2: Relato do sintoma em português
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: _cardDecoration,
                child: Text(
                  _textoPortugues,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppTheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              // Botões inferiores (Confirmar / Cancelar)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Botão Confirmar (Check)
                  GestureDetector(
                    onTap: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.accentBeige,
                        border: Border.all(color: AppTheme.primary, width: 2),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),

                  // Botão Cancelar (X)
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.accentBeige,
                        border: Border.all(color: AppTheme.primary, width: 2),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

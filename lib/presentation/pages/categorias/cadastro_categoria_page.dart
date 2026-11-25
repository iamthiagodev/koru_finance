import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/presentation/pages/categorias/cadastro_categoria_notifier.dart';
import 'package:koru_finance/presentation/pages/categorias/categorias_constants.dart';
import 'package:koru_finance/presentation/pages/categorias/widgets/icone_seletor_grid.dart';
import 'package:koru_finance/presentation/shared/button_action.dart';
import 'package:koru_finance/presentation/shared/custom_app_bar.dart';
import 'package:koru_finance/presentation/shared/custom_choice_chip.dart';
import 'package:koru_finance/presentation/shared/custom_text_field.dart';
import 'package:koru_finance/presentation/shared/enums/tipo_lancamento.dart';
import 'package:koru_finance/presentation/shared/show_snackbar.dart';

class CadastroCategoria extends ConsumerStatefulWidget {
  final int? id;
  const CadastroCategoria({super.key, this.id});

  @override
  ConsumerState<CadastroCategoria> createState() => _CadastroCategoriaState();
}

class _CadastroCategoriaState extends ConsumerState<CadastroCategoria> {
  TipoLancamento _tipoSelecionado = TipoLancamento.despesa;
  String _iconeKey = '';

  bool _salvando = false;

  bool get _podeSalvar =>
      !_salvando &&
      _nomeCategoriaCtrl.text.trim().isNotEmpty &&
      _iconeKey.trim().isNotEmpty;

  final TextEditingController _nomeCategoriaCtrl = TextEditingController();

  @override
  void initState() {
    _nomeCategoriaCtrl.addListener(_onNomeChanged);
    super.initState();
  }

  Future<void> _salvar() async {
    if (mounted) {
      setState(() {
        _salvando = true;
      });
    }

    final nome = _nomeCategoriaCtrl.text.trim();
    debugPrint('Ícone enviado para salvar: $_iconeKey');

    try {
      await ref
          .read(cadastroCategoriaProvider.notifier)
          .salvarCategoria(
            id: widget.id,
            nome: nome,
            tipo: _tipoSelecionado,
            icone: _iconeKey,
          );

      if (!mounted) return;

      final resultado = ref.read(cadastroCategoriaProvider);

      if (resultado.hasError) {
        showSnackBar('Não foi possível salvar a categoria', context);
        return;
      }

      if (_tipoSelecionado == TipoLancamento.receita) {
        ref.read(tipoLancamentoProvider.notifier).state =
            TipoLancamento.receita;
      }

      context.pop(true);
      showSnackBar('Categoria salva com sucesso.', context);
    } finally {
      setState(() {
        _salvando = false;
      });
    }
  }

  void _onNomeChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _nomeCategoriaCtrl.removeListener(_onNomeChanged);
    _nomeCategoriaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isNovo = widget.id == null;
    final bool isDespesa = _tipoSelecionado == TipoLancamento.despesa;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        title: isNovo ? 'Nova Categoria' : 'Editar Categoria',
        subtitle: 'Organize do seu jeito',
        onBack: () => context.pop(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 22,
            right: 20,
            left: 20,
            bottom: 112,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _textLabel('Tipo'),

              const SizedBox(height: 16),

              _TipoSeletor(
                tipoSelecionado: _tipoSelecionado,
                onChanged: (novoTipo) {
                  setState(() {
                    _tipoSelecionado = novoTipo;
                    _iconeKey = '';
                  });
                },
              ),

              const SizedBox(height: 16),

              _textLabel('Nome da Categoria'),

              const SizedBox(height: 16),

              CustomTextField(
                controller: _nomeCategoriaCtrl,
                hintText: 'Ex.: Pets',
              ),

              const SizedBox(height: 16),

              _textLabel('Escolha um ícone'),

              const SizedBox(height: 16),

              IconeSeletorGrid(
                selectedKey: _iconeKey,
                opcoes:
                    (isDespesa
                            ? opcoesIconeCategoriaDespesa.getRange(0, 8)
                            : opcoesIconeCategoriaReceitas.getRange(0, 3))
                        .toList(),
                onSelected: (valueKey) {
                  debugPrint('Valor recebido: $valueKey');

                  setState(() {
                    _iconeKey = valueKey;
                  });

                  debugPrint('Estado atualizado: $_iconeKey');
                },
                activeColor: isDespesa ? AppColors.red : AppColors.greennDark,
                activeBackgroundColor: isDespesa
                    ? AppColors.redLight
                    : AppColors.greenLight,
                activeBorderColor: isDespesa ? AppColors.red : AppColors.green,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ButtonAction(
              onSalvar: _podeSalvar ? _salvar : null,
              bgColor: isDespesa ? AppColors.red : AppColors.green,
              texto: isNovo ? 'Salvar categoria' : 'Salvar alterações',
            ),
          ),
        ),
      ),
    );
  }

  Widget _textLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _TipoSeletor extends StatelessWidget {
  final TipoLancamento tipoSelecionado;
  final ValueChanged<TipoLancamento> onChanged;

  const _TipoSeletor({required this.tipoSelecionado, required this.onChanged});

  Color _buildBorderColorByType(TipoLancamento tipo) {
    if (tipo == TipoLancamento.despesa) return const Color(0xFFF2B8B8);
    if (tipo == TipoLancamento.receita) return const Color(0xFF9AD8AC);

    return AppColors.border;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 9,
      children: TipoLancamento.values.map((tipo) {
        final isSelected = tipo == tipoSelecionado;
        final isDespesa = tipo == TipoLancamento.despesa;

        return Expanded(
          child: CustomChoiceChip(
            label: tipo.label,
            isSelected: isSelected,
            textColor: isDespesa ? AppColors.red : AppColors.green,
            borderColor: _buildBorderColorByType(tipo),
            icone: isDespesa ? Icons.trending_down : Icons.trending_up,
            selectedColor: isDespesa
                ? AppColors.redLight
                : AppColors.greenLight,
            onSelected: (value) {
              if (value) {
                onChanged(tipo);
              }
            },
          ),
        );
      }).toList(),
    );
  }
}

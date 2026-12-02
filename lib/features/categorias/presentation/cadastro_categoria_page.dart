import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/presentation/controllers/cadastro_categoria_controller.dart';
import 'package:koru_finance/features/categorias/presentation/constants/categorias_constants.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/icone_seletor_grid.dart';
import 'package:koru_finance/shared/button_action.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/custom_choice_chip.dart';
import 'package:koru_finance/shared/custom_text_field.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:koru_finance/shared/show_snackbar.dart';

class CadastroCategoria extends ConsumerStatefulWidget {
  final int? id;
  const CadastroCategoria({super.key, this.id});

  @override
  ConsumerState<CadastroCategoria> createState() => _CadastroCategoriaState();
}

class _CadastroCategoriaState extends ConsumerState<CadastroCategoria> {
  final TextEditingController _nomeCategoriaCtrl = TextEditingController();

  @override
  void initState() {
    _nomeCategoriaCtrl.addListener(_onNomeChanged);
    super.initState();
  }

  void _onNomeChanged() {
    if (mounted) {
      ref
          .read(cadastroCategoriaControllerProvider(id: widget.id).notifier)
          .alterarNome(_nomeCategoriaCtrl.text);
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
    final state = ref.watch(cadastroCategoriaControllerProvider(id: widget.id));

    final bool isNovo = widget.id == null;
    final bool isDespesa = state.tipo == TipoLancamento.despesa;

    ref.listen(cadastroCategoriaControllerProvider(id: widget.id), (
      prev,
      next,
    ) {
      if (!mounted) return;

      if (next.nome.isNotEmpty &&
          _nomeCategoriaCtrl.text.isEmpty &&
          _nomeCategoriaCtrl.text != next.nome) {
        _nomeCategoriaCtrl.value = TextEditingValue(
          text: next.nome,
          selection: TextSelection.collapsed(offset: next.nome.length),
        );
      }

      final erroMsg = next.erroMensagem;
      final deuErro = erroMsg != null;
      final salvando = next.salvando;

      if (deuErro && !salvando && erroMsg != prev?.erroMensagem) {
        showSnackBar(erroMsg, context);
      }

      final sucesso =
          next.salvoComSucesso &&
          !(prev?.salvoComSucesso ?? false) &&
          !deuErro &&
          !salvando;

      if (sucesso) {
        if (next.tipo == TipoLancamento.receita) {
          ref
              .read(tipoLancamentoControllerProvider.notifier)
              .setTipo(TipoLancamento.receita);
        }

        context.pop(true);
      }
    });

    final controller = ref.read(
      cadastroCategoriaControllerProvider(id: widget.id).notifier,
    );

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
                tipoSelecionado: state.tipo,
                onChanged: controller.alterarTipo,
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
                selectedKey: state.iconeKey,
                opcoes:
                    (isDespesa
                            ? opcoesIconeCategoriaDespesa
                            : opcoesIconeCategoriaReceitas)
                        .toList(),
                onSelected: controller.selecionarIcone,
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
              onSalvar: state.podeSalvar ? controller.salvarCategoria : null,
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

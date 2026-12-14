import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/presentation/utils/categoria_utills.dart';
import 'package:koru_finance/features/lancamentos/presentation/controllers/cadastro_lancamento_controller.dart';
import 'package:koru_finance/features/lancamentos/presentation/states/cadastro_lancamento_state.dart';
import 'package:koru_finance/shared/button_action.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/custom_date_picker_field.dart';
import 'package:koru_finance/shared/custom_dropdown_button.dart';
import 'package:koru_finance/shared/custom_text_form_field.dart';
import 'package:koru_finance/shared/formatters/currency_input_formatter.dart';
import 'package:koru_finance/shared/show_snackbar.dart';
import 'package:koru_finance/shared/text_label.dart';
import 'package:koru_finance/shared/tipo_seletor.dart';

class CadastroLancamentoPage extends ConsumerStatefulWidget {
  final int? id;
  const CadastroLancamentoPage({super.key, this.id});

  @override
  ConsumerState<CadastroLancamentoPage> createState() =>
      _CadastroLancamentoPageState();
}

class _CadastroLancamentoPageState
    extends ConsumerState<CadastroLancamentoPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _descCtl = TextEditingController();
  final TextEditingController _valor = TextEditingController();
  final TextEditingController _obsCtl = TextEditingController();

  static const _radius = 11.0;

  void _submit(CadastroLancamentoState state) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ref
        .read(cadastroLancamentoControllerProvider(id: widget.id).notifier)
        .salvarLancamento();
  }

  List<DropdownMenuItem> _buildItensDropdown(
    List<Categoria> categorias,
    int? selecionada,
  ) {
    return categorias.map((c) {
      final isDespesa = c.tipo == 'DESPESA';
      final bool isSelected = c.id == selecionada;

      return DropdownMenuItem<int>(
        value: c.id,
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_radius),
                color: isDespesa ? AppColors.redLight : AppColors.greenLight,
              ),
              child: Icon(
                CategoriaUtills.resolverIconeCategoria(c.icone),
                color: isDespesa ? AppColors.red : AppColors.green,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              c.nome,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: isSelected
                    ? (isDespesa ? AppColors.red : AppColors.green)
                    : AppColors.texto,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isNovo = widget.id == null;
    final state = ref.watch(
      cadastroLancamentoControllerProvider(id: widget.id),
    );
    final controller = ref.read(
      cadastroLancamentoControllerProvider(id: widget.id).notifier,
    );

    final categoriasAsync = ref.watch(
      categoriasFiltradasProvider(tipo: state.form.tipo),
    );

    final categorias = categoriasAsync.maybeWhen(
      data: (lista) => lista,
      orElse: () => <Categoria>[],
    );

    ref.listen(categoriasFiltradasProvider(tipo: state.form.tipo), (
      prev,
      next,
    ) {
      if (next.hasError && !next.isLoading) {
        showSnackBar(
          'Ocorreu um erro ao listar categorias',
          context,
          isError: true,
        );
      }
    });

    ref.listen(cadastroLancamentoControllerProvider(id: widget.id), (
      prev,
      next,
    ) {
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
        context.pop(true);
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(
        title: isNovo ? 'Novo lançamento' : 'Editar lançamento',
        subtitle: 'Registre uma movimentação',
        onBack: () => context.pop(),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            top: 22,
            right: 20,
            left: 20,
            bottom: 96,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextLabel(label: 'Tipo'),
                const SizedBox(height: 16),

                TipoSeletor(
                  tipoSelecionado: state.form.tipo,
                  onChanged: controller.alterarTipo,
                ),
                const SizedBox(height: 16),

                const TextLabel(label: 'Descrição'),
                const SizedBox(height: 16),

                CustomTextFormField(
                  controller: _descCtl,
                  hintText: 'Ex.: Compra no mercado',
                  obrigatorio: true,
                  onChanged: controller.alterarDescricao,
                ),
                const SizedBox(height: 16),

                const TextLabel(label: 'Valor'),
                const SizedBox(height: 16),

                CustomTextFormField(
                  controller: _valor,
                  hintText: '0,00',
                  prefix: const Text('R\$ '),
                  keyBoardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  obrigatorio: true,
                  inputFormatters: [CurrencyInputFormatter()],
                  onChanged: controller.alterarValor,
                ),
                const SizedBox(height: 16),

                const TextLabel(label: 'Categoria'),
                const SizedBox(height: 16),

                CustomDropdownButton(
                  key: ValueKey(state.form.categoriaId),
                  obrigatorio: true,
                  valueInitial: state.form.categoriaId,
                  itens: _buildItensDropdown(
                    categorias,
                    state.form.categoriaId,
                  ),
                  onChanged: (v) => controller.alterarCategoria(v),
                ),
                const SizedBox(height: 16),

                const TextLabel(label: 'Data'),
                const SizedBox(height: 16),
                CustomDatePickerField(
                  value: state.form.data,
                  obrigatorio: true,
                  onChanged: controller.alterarData,
                ),

                const SizedBox(height: 16),

                const TextLabel(label: 'Observaçao (opcional)'),
                const SizedBox(height: 16),
                CustomTextFormField(
                  controller: _obsCtl,
                  hintText: 'Adicione mais detalhes...',
                  maxLines: 3,
                  onChanged: controller.alterarObservacao,
                ),
              ],
            ),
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
              onSalvar: () => state.salvando ? null : _submit(state),
              bgColor: Theme.of(context).colorScheme.primary,
              texto: isNovo ? 'Salvar lancamento' : 'Salvar alterações',
            ),
          ),
        ),
      ),
    );
  }
}

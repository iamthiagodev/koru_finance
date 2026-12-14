import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat _formatador = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: '',
  );

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Mantém somente os números digitados.
    final digitos = newValue.text.replaceAll(RegExp(r'\D'), '');

    if (digitos.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Os dígitos representam centavos.
    final centavos = int.parse(digitos);

    // Converte apenas para apresentação.
    final valorFormatado = _formatador.format(centavos / 100);

    return TextEditingValue(
      text: valorFormatado,
      selection: TextSelection.collapsed(offset: valorFormatado.length),
    );
  }
}

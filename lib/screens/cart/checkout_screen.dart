import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/app_provider.dart';
import '../../utils/formatters.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/sticky_bottom_bar.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardController = TextEditingController(text: '4242 4242 4242 4242');
  final _expiryController = TextEditingController(text: '12/28');
  final _cvvController = TextEditingController(text: '123');
  bool _processing = false;
  bool _usePromo = true;
  bool _showCvv = false;

  @override
  void dispose() {
    _cardController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Future<void> _pay() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _processing = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    final orders = context.read<AppProvider>().checkout();
    setState(() => _processing = false);
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.paymentSuccess,
      (_) => false,
      arguments: orders.map((o) => o.id).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final subtotal = app.cartTotal;
    final discount = _usePromo ? subtotal * 0.1 : 0.0;
    final total = subtotal - discount;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassCard(
              child: Column(
                children: [
                  _row('Subtotal', Formatters.currency(subtotal)),
                  if (_usePromo)
                    _row(
                      'Promo REEAT10',
                      '-${Formatters.currency(discount)}',
                      green: true,
                    ),
                  const Divider(height: 24),
                  _row('Total', Formatters.currency(total), bold: true),
                ],
              ),
            ).animate().fadeIn(),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Apply promo REEAT10'),
              subtitle: Text('Save ${Formatters.currency(subtotal * 0.1)}'),
              value: _usePromo,
              activeThumbColor: AppColors.primary,
              onChanged: (v) => setState(() => _usePromo = v),
            ),
            const SizedBox(height: 8),
            Text(
              'Payment method',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: GlassCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1F2937), Color(0xFF3AAE63)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'RE-EAT Card',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.contactless,
                                    color: Colors.white.withValues(alpha: 0.8),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'VISA',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 26),
                          Text(
                            _previewCardNumber,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _CardMeta(
                                label: 'EXPIRY',
                                value: _expiryController.text.isEmpty
                                    ? 'MM/YY'
                                    : _expiryController.text,
                              ),
                              _CardMeta(
                                label: 'CVV',
                                value: _showCvv
                                    ? _cvvController.text.padRight(3, '0')
                                    : '***',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    TextFormField(
                      controller: _cardController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(16),
                        _CardNumberFormatter(),
                      ],
                      decoration: const InputDecoration(
                        labelText: 'Card number',
                        hintText: '4242 4242 4242 4242',
                        prefixIcon: Icon(Icons.credit_card),
                      ),
                      validator: (value) {
                        final digits = _digitsOnly(value);
                        if (digits.length < 16) return 'Enter 16 card digits';
                        return null;
                      },
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final narrow = constraints.maxWidth < 340;
                        final expiryField = TextFormField(
                          controller: _expiryController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                            _ExpiryDateFormatter(),
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Expiry date',
                            hintText: 'MM/YY',
                            prefixIcon: Icon(Icons.calendar_today_outlined),
                          ),
                          validator: (value) {
                            if ((value ?? '').length != 5) {
                              return 'Use MM/YY';
                            }
                            return null;
                          },
                          onChanged: (_) => setState(() {}),
                        );
                        final cvvField = TextFormField(
                          controller: _cvvController,
                          obscureText: !_showCvv,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          decoration: InputDecoration(
                            labelText: 'CVV',
                            hintText: '123',
                            helperText: '3 or 4 digits',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              tooltip: _showCvv ? 'Hide CVV' : 'Show CVV',
                              icon: Icon(
                                _showCvv
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                              onPressed: () =>
                                  setState(() => _showCvv = !_showCvv),
                            ),
                          ),
                          validator: (value) {
                            final length = (value ?? '').length;
                            if (length < 3) return 'Enter CVV';
                            return null;
                          },
                          onChanged: (_) => setState(() {}),
                        );

                        if (narrow) {
                          return Column(
                            children: [
                              expiryField,
                              const SizedBox(height: 14),
                              cvvField,
                            ],
                          );
                        }

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: expiryField),
                            const SizedBox(width: 12),
                            Expanded(child: cvvField),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: 150.ms).slideY(begin: 0.05, end: 0),
            const SizedBox(height: 16),
            Row(
              children: [
                _payChip(Icons.apple, 'Apple Pay'),
                const SizedBox(width: 10),
                _payChip(Icons.g_mobiledata, 'Google Pay'),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: StickyBottomBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.lock_outline,
                  size: 16,
                  color: AppColors.textMuted,
                ),
                const SizedBox(width: 6),
                Text(
                  'Simulated payment - no real charges',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Pay ${Formatters.currency(total)}',
              icon: Icons.lock_outline,
              isLoading: _processing,
              onPressed: _pay,
            ),
          ],
        ),
      ),
    );
  }

  String get _previewCardNumber {
    final digits = _digitsOnly(_cardController.text);
    if (digits.isEmpty) return '4242 4242 4242 4242';
    final padded = digits.padRight(16, '*');
    return RegExp(
      '.{1,4}',
    ).allMatches(padded).map((match) => match.group(0)!).join(' ');
  }

  String _digitsOnly(String? value) =>
      (value ?? '').replaceAll(RegExp(r'\D'), '');

  Widget _row(
    String label,
    String value, {
    bool bold = false,
    bool green = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
              color: green ? AppColors.primary : null,
              fontSize: bold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _payChip(IconData icon, String label) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: _pay,
        icon: Icon(icon),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _CardMeta extends StatelessWidget {
  const _CardMeta({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final text = digits.length > 2
        ? '${digits.substring(0, 2)}/${digits.substring(2)}'
        : digits;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/booking/presentation/bloc/booking_bloc.dart';
import '../features/booking/presentation/bloc/booking_event.dart';
import '../core/app_strings.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../widgets/checkout_components.dart';

class ConfirmScreen extends StatefulWidget {
  const ConfirmScreen({super.key});
  @override
  State<ConfirmScreen> createState() => _ConfirmState();
}

class _ConfirmState extends State<ConfirmScreen> {
  final phone = TextEditingController(),
      email = TextEditingController(),
      first = TextEditingController(),
      last = TextEditingController();
  bool sms = false;
  String phoneDialCode = AppStrings.phoneDialCode;

  @override
  void dispose() {
    phone.dispose();
    email.dispose();
    first.dispose();
    last.dispose();
    super.dispose();
  }

  Widget _field(
    String label,
    TextEditingController c, {
    bool req = false,
    TextInputType? type,
    String? hint,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        req ? AppStrings.requiredLabel(label) : label,
        style: AppTypography.label,
      ),
      const SizedBox(height: 4),
      TextField(
        controller: c,
        keyboardType: type,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: hint,
          isDense: true,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: AppColors.border),
          ),
        ),
      ),
      const SizedBox(height: 12),
    ],
  );

  Widget _pay(
    BuildContext c,
    String id,
    String label,
    IconData icon,
    String cur,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: CardBox(
      color: cur == id && id == 'card' ? kPink : Colors.white,
      border: cur == id && id == 'card' ? kRed : AppColors.borderMedium,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      onTap: () => c.read<BookingBloc>().add(PaymentMethodSelected(id)),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: cur == id && id == 'card' ? kRed : Colors.black,
          ),
          const SizedBox(width: 12),
          Text(label),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final st = context.watch<BookingBloc>().state;
    final card = st.payment == 'card';
    final valid =
        !card ||
        (phone.text.isNotEmpty &&
            email.text.contains('@') &&
            first.text.isNotEmpty);
    return AppPage(
      title: AppStrings.confirmBooking,
      maxWidth: 640,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PrimaryButton(
            card ? AppStrings.continueLabel : AppStrings.bookAppointment,
            onTap: valid
                ? () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text(AppStrings.bookingConfirmed),
                      content: Text(
                        AppStrings.totalAmount(formatMoney(st.total)),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pushNamedAndRemoveUntil(
                            ctx,
                            '/home',
                            (_) => false,
                          ),
                          child: const Text(AppStrings.done),
                        ),
                      ],
                    ),
                  )
                : null,
          ),
          const SizedBox(height: 6),
          const Text.rich(
            TextSpan(
              style: AppTypography.caption,
              children: [
                TextSpan(text: AppStrings.bookingTermsLead),
                TextSpan(
                  text: AppStrings.termsOfService,
                  style: AppTypography.captionRed,
                ),
                TextSpan(text: AppStrings.termsJoiner),
                TextSpan(
                  text: AppStrings.privacyPolicy,
                  style: AppTypography.captionRed,
                ),
                TextSpan(text: '.'),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      child: ListView(
        padding: EdgeInsets.all(R.pad(context)),
        children: [
          const ShopCard(),
          const SizedBox(height: 12),
          const Text(AppStrings.paymentMethod, style: AppTypography.label),
          const SizedBox(height: 6),
          _pay(
            context,
            'person',
            AppStrings.paymentInPerson,
            Icons.point_of_sale,
            st.payment,
          ),
          _pay(
            context,
            'card',
            AppStrings.cardPayment,
            Icons.credit_card,
            st.payment,
          ),
          if (card) ...[
            const Padding(
              padding: EdgeInsets.only(top: 2, bottom: 18),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 16, color: kGrey),
                  SizedBox(width: 8),
                  Text(AppStrings.cardChargeToday, style: AppTypography.label),
                ],
              ),
            ),
            const Text(
              AppStrings.yourInformation,
              style: AppTypography.sectionLabel,
            ),
            const SizedBox(height: 8),
            _phoneField(),
            _field(
              AppStrings.email,
              email,
              req: true,
              type: TextInputType.emailAddress,
              hint: AppStrings.emailHint,
            ),
            Row(
              children: [
                Expanded(
                  child: _field(
                    AppStrings.firstName,
                    first,
                    req: true,
                    hint: AppStrings.firstNameHint,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _field(
                    AppStrings.lastName,
                    last,
                    hint: AppStrings.lastNameHint,
                  ),
                ),
              ],
            ),
          ],
          Material(
            color: Colors.transparent,
            child: CheckboxListTile(
              value: sms,
              onChanged: (v) => setState(() => sms = v!),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
              activeColor: kRed,
              title: const Text(
                AppStrings.smsConsent,
                style: AppTypography.captionSmall,
              ),
            ),
          ),
          const Text(
            AppStrings.cancellationPolicy,
            style: AppTypography.policyHeading,
          ),
          const Text(
            AppStrings.cancellationDeadline,
            style: AppTypography.bodyMuted,
          ),
          const SizedBox(height: 12),
          if (!card) ...[
            const Text(
              AppStrings.priceBreakdown,
              style: AppTypography.policyHeading,
            ),
            orderRow(AppStrings.services, formatMoney(st.subtotal)),
            orderRow(AppStrings.tip, formatMoney(st.tip)),
            orderRow(AppStrings.tax, formatMoney(st.tax)),
            orderRow(AppStrings.total, formatMoney(st.total), big: true),
          ],
        ],
      ),
    );
  }

  Widget _phoneField() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        AppStrings.requiredLabel(AppStrings.mobileNumber),
        style: AppTypography.label,
      ),
      const SizedBox(height: 4),
      Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.borderMedium),
          borderRadius: BorderRadius.circular(8),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 72,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(color: AppColors.borderMedium),
                ),
              ),
              child: PopupMenuButton<String>(
                tooltip: AppStrings.selectCountryCode,
                padding: EdgeInsets.zero,
                onSelected: (value) => setState(() => phoneDialCode = value),
                itemBuilder: (context) => [
                  for (final code in const [
                    AppStrings.phoneDialCode,
                    '+44',
                    '+91',
                    '+61',
                  ])
                    PopupMenuItem(value: code, child: Text(code)),
                ],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(phoneDialCode, style: AppTypography.body),
                    const SizedBox(width: 3),
                    const Icon(Icons.keyboard_arrow_down, size: 18),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                textAlignVertical: TextAlignVertical.top,
                style: AppTypography.compactInput,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: AppStrings.phoneHint,
                  isDense: true,
                  border: InputBorder.none,
                  constraints: BoxConstraints.tightFor(height: 50),
                  contentPadding: EdgeInsets.only(left: 12, top: 14),
                  hintStyle: AppTypography.compactInput,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
    ],
  );
}

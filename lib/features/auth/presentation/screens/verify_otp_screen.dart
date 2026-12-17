import 'package:flutter/material.dart';
import 'package:ghoroa_mart/app/app_colors.dart';
import 'package:ghoroa_mart/app/extensions/utility_extension.dart';
import 'package:ghoroa_mart/features/auth/presentation/widgets/app_logo.dart';
import 'package:ghoroa_mart/features/auth/presentation/widgets/resend_otp_section.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:ghoroa_mart/features/auth/presentation/providers/resend_otp_provider.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});
  static const String name = '/verify-otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final PinInputController _otpTEController = PinInputController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final ResendOtpProvider _resendOtpProvider = ResendOtpProvider();

  @override
  void initState() {
    _resendOtpProvider.startResendOtpTimer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _resendOtpProvider,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formkey,
                autovalidateMode: .onUserInteraction,
                child: Column(
                  children: [
                    const SizedBox(height: 48),
                    AppLogo(width: 100, height: 100),
                    const SizedBox(height: 16),
                    Text('Verify OTP', style: context.textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      'Enter the OTP sent to your email',
                      style: context.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 24),
                    MaterialPinField(
                      length: 4,
                      pinController: _otpTEController,
                      theme: MaterialPinTheme(
                        shape: MaterialPinShape.outlined,
                        cellSize: Size(48, 48),
                        borderRadius: BorderRadius.circular(12),
                        spacing: 22,
                        fillColor: Colors.transparent,
                        completeFillColor: AppColors.themeColor.withAlpha(40),
                        focusedFillColor: AppColors.themeColor.withAlpha(50),
                        focusedBorderColor: AppColors.themeColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _onTapVerifyButton,
                      child: Text('Verify'),
                    ),
                    const SizedBox(height: 16),
                    ResendOtpSection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapVerifyButton() {}

  @override
  void dispose() {
    _otpTEController.dispose();
    super.dispose();
  }
}

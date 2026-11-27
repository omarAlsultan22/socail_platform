import '../../mixins/auth_mixin.dart';
import 'package:material_ui/material_ui.dart';
import '../../../constants/auth_lables_texts.dart';
import '../../../../../core/constants/app_colors.dart';
import 'package:social_app/core/constants/app_spaces.dart';
import '../../../../../core/data/models/message_result.dart';
import '../../../../../core/presentation/mixins/message_result_mixin.dart';


class ForgetPasswordLayout extends StatefulWidget {
  final void Function({
  required String userEmail,
  }) onSubmit;
  final MessageResult messageResult;
  const ForgetPasswordLayout({
    super.key,
    required this.onSubmit,
    required this.messageResult
  });

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgetPasswordLayout> with AuthMixin<ForgetPasswordLayout>, MessageResultMixin<ForgetPasswordLayout> {
  bool _isLocked = false;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ForgetPasswordLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    handleMessageResult(
      messageResult: widget.messageResult,
      onNavigate: _navigateToBack,
    );
  }

  void _navigateToBack() {
    Navigator.pop(context);
  }

  void _updateLockButton(bool value) {
    setState(() => _isLocked = value);
  }

  Future<void> _sendResetEmail() async {
    if (!validateForm(_formKey)) return;
    _updateLockButton(true);
    hideKeyboard();
    final email = _emailController.text.trim();
    widget.onSubmit(userEmail: email);
    _updateLockButton(false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.grey900,
        appBar: AppBar(
            title: const Text('Forget Password'),
            backgroundColor: AppColors.transparent
        ),
        body: Center(
          child: Column(
            children: [
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: AuthLabelsTexts.emailLabelText,
                  border: const OutlineInputBorder(),
                ),
              ),
              AppSpaces.vertical_20,
              ElevatedButton(
                style: buttonStyle(),
                onPressed: _isLocked ? null : _sendResetEmail,
                child: const Text('Send reset link'),
              ),
            ],
          ),
        )
    );
  }
}
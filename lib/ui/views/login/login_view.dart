import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../../core/enums/user_role.dart';
import 'login_viewmodel.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<LoginViewModel>.reactive(
      viewModelBuilder: LoginViewModel.new,
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.school_outlined,
                    size: 96,
                    color: Color.fromARGB(255, 17, 40, 77),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _RoleButton(
                        label: 'Teacher',
                        selected: viewModel.selectedRole == UserRole.instructor,
                        onPressed: viewModel.isBusy
                            ? null
                            : () => viewModel.selectRole(UserRole.instructor),
                      ),
                      const SizedBox(width: 20),
                      _RoleButton(
                        label: 'Student',
                        selected: viewModel.selectedRole == UserRole.student,
                        onPressed: viewModel.isBusy
                            ? null
                            : () => viewModel.selectRole(UserRole.student),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    enabled: !viewModel.isBusy,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: viewModel.updateEmail,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    enabled: !viewModel.isBusy,
                    obscureText: true,
                    onChanged: viewModel.updatePassword,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  if (viewModel.errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      viewModel.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ],
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: viewModel.isBusy ? null : viewModel.login,
                    child: viewModel.isBusy
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RoleButton extends StatelessWidget {
  const _RoleButton({
    required this.label,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final bool selected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: selected ? Colors.blue : Colors.grey),
      ),
      child: Text(label),
    );
  }
}


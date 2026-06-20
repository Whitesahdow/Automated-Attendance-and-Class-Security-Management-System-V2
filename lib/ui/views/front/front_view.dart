import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'front_viewmodel.dart';

class FrontView extends StatelessWidget {
  const FrontView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<FrontViewModel>.reactive(
      viewModelBuilder: FrontViewModel.new,
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Automated Attendance Management\nand Class Security System',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Icon(
                    Icons.school_outlined,
                    size: 96,
                    color: Color.fromARGB(255, 17, 40, 77),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Version 2 migration shell',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: viewModel.goToLogin,
                    child: const Text('Next'),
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


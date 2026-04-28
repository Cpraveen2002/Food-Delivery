import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Delivery'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Consumer<AppState>(
            builder: (context, appState, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Simple cart state with Provider.',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    appState.cartLabel,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      FilledButton(
                        onPressed: appState.addMeal,
                        child: const Text('Add item'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: appState.removeMeal,
                        child: const Text('Remove item'),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: appState.clearCart,
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

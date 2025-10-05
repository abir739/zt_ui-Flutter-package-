import 'package:flutter/material.dart';
import 'src/zt_ui_button.dart';
import 'src/zt_ui_text_field.dart';
import 'src/zt_ui_user_card.dart';
import 'src/zt_ui_user_tile.dart';

class UiShowcaseScreen extends StatelessWidget {
  const UiShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UI Showcase')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Buttons', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              ZTUIButton(type: ZtButtonType.info, label: 'Info'),
              ZTUIButton(type: ZtButtonType.success, label: 'Success'),
              ZTUIButton(type: ZtButtonType.warning, label: 'Warning'),
              ZTUIButton(type: ZtButtonType.error, label: 'Error'),
              ZTUIButton(
                type: ZtButtonType.info,
                label: 'Loading',
                isLoading: true,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Text Fields', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const ZTUITextField(
            type: ZtTextFieldType.normal,
            label: 'Name',
            prefixIcon: Icons.person_outline,
          ),
          const SizedBox(height: 8),
          const ZTUITextField(
            type: ZtTextFieldType.email,
            label: 'Email',
            prefixIcon: Icons.email_outlined,
          ),
          const SizedBox(height: 8),
          const ZTUITextField(
            type: ZtTextFieldType.password,
            label: 'Password',
            prefixIcon: Icons.lock_outline,
          ),
          const SizedBox(height: 24),
          Text('User Card', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const ZTUIUserCard(name: 'Jane Doe', email: 'jane@example.com'),
          const SizedBox(height: 24),
          Text('User Tile', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const ZTUIUserTile(name: 'John Smith', subtitle: 'Product Manager'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/components/f_a_q_tile.dart';

@NowaGenerated()
class HelpSupport extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const HelpSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0.0,
        title: const Text('Help & Support'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primaryContainer,
                    Theme.of(context).colorScheme.secondaryContainer,
                  ],
                ),
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.support_agent,
                    size: 64.0,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    'Need Help?',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Our support team is here to help you',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16.0),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.email),
                    label: const Text('Contact Support'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24.0),
            Text(
              'Frequently Asked Questions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12.0),
            const FAQTile(
              question: 'How do I create an automation project?',
              answer:
                  'Navigate to the Projects section and click the "+" button to create a new automation project. Follow the step-by-step wizard to set up your automation.',
            ),
            const FAQTile(
              question: 'How do I hire a specialist?',
              answer:
                  'Browse the Experts page, view specialist profiles, and click "Hire" to send them a job request with your project details.',
            ),
            const FAQTile(
              question: 'How do payments work?',
              answer:
                  'Payments are processed securely through our platform. Funds are held in escrow until the job is completed and approved by you.',
            ),
            const FAQTile(
              question: 'How can I change my password?',
              answer:
                  'Go to Settings > Account Security to change your password. You\'ll need to enter your current password first.',
            ),
          ],
        ),
      ),
    );
  }
}

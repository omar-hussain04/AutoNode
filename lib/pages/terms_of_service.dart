import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/pages/privacy_policy.dart';
import 'package:autonode_1/components/legal_section.dart';

@NowaGenerated()
class _LegalSection extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const _LegalSection({required this.title, required this.content});

  final String title;

  final String content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

@NowaGenerated()
class TermsOfService extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const TermsOfService({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0.0,
        title: const Text('Terms of Service'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AutoNode Terms of Service',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Last updated: January 2024',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24.0),
              const LegalSection(
                title: '1. Acceptance of Terms',
                content:
                    'By accessing and using AutoNode, you accept and agree to be bound by the terms and provision of this agreement.',
              ),
              const LegalSection(
                title: '2. Use of Service',
                content:
                    'You agree to use AutoNode only for lawful purposes and in accordance with these Terms of Service. You are responsible for maintaining the confidentiality of your account.',
              ),
              const LegalSection(
                title: '3. User Accounts',
                content:
                    'When you create an account with us, you must provide information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms.',
              ),
              const LegalSection(
                title: '4. Payments and Refunds',
                content:
                    'All payments are processed securely through our platform. Refund policies vary based on the service provided and must be agreed upon between clients and specialists.',
              ),
              const LegalSection(
                title: '5. Intellectual Property',
                content:
                    'The Service and its original content, features, and functionality are owned by AutoNode and are protected by international copyright, trademark, and other intellectual property laws.',
              ),
              const LegalSection(
                title: '6. Termination',
                content:
                    'We may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.',
              ),
              const LegalSection(
                title: '7. Changes to Terms',
                content:
                    'We reserve the right to modify or replace these Terms at any time. We will provide notice of any changes by posting the new Terms on this page.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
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
class PrivacyPolicy extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0.0,
        title: const Text('Privacy Policy'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AutoNode Privacy Policy',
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
                title: '1. Information We Collect',
                content:
                    'We collect information that you provide directly to us, including your name, email address, profile information, and any other information you choose to provide.',
              ),
              const LegalSection(
                title: '2. How We Use Your Information',
                content:
                    'We use the information we collect to provide, maintain, and improve our services, to process transactions, to send you technical notices and support messages, and to communicate with you about products, services, and events.',
              ),
              const LegalSection(
                title: '3. Information Sharing',
                content:
                    'We do not share your personal information with third parties except as described in this Privacy Policy. We may share information with service providers who perform services on our behalf.',
              ),
              const LegalSection(
                title: '4. Data Security',
                content:
                    'We take reasonable measures to help protect your personal information from loss, theft, misuse, unauthorized access, disclosure, alteration, and destruction.',
              ),
              const LegalSection(
                title: '5. Your Rights',
                content:
                    'You have the right to access, update, or delete your personal information. You can do this by logging into your account or contacting us directly.',
              ),
              const LegalSection(
                title: '6. Cookies',
                content:
                    'We use cookies and similar tracking technologies to track activity on our service and hold certain information to improve and analyze our service.',
              ),
              const LegalSection(
                title: '7. Changes to Privacy Policy',
                content:
                    'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

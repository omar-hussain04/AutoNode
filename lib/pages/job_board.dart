import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/pages/job_details.dart';
import 'package:autonode_1/components/main_nav_with_post.dart';

@NowaGenerated()
class JobBoard extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const JobBoard({super.key});

  @override
  State<JobBoard> createState() {
    return _JobBoardState();
  }
}

@NowaGenerated()
class _JobBoardState extends State<JobBoard> {
  String _searchQuery = '';

  double _minClientRating = 0.0;

  double _minBudget = 100.0;

  double _maxBudget = 5000.0;

  List<String> _selectedSpecialties = [];

  String _selectedDeadline = 'All';

  /// Mock data for jobs
  final List<Map<String, dynamic>> _allJobs = [
    {
      'id': '1',
      'title': 'Automate Sales Report Generation',
      'clientName': 'Tech Solutions Inc.',
      'clientRating': 4.8,
      'minBudget': 400,
      'maxBudget': 600,
      'brief':
          'Looking for an RPA specialist to automate our weekly sales report generation process. Must integrate with Salesforce.',
      'deadline': '2024-12-15',
      'specialties': ['RPA', 'Salesforce'],
      'urgent': false,
    },
    {
      'id': '2',
      'title': 'n8n Workflow for Customer Onboarding',
      'clientName': 'StartupHub',
      'clientRating': 4.9,
      'minBudget': 800,
      'maxBudget': 1200,
      'brief':
          'Need to create automated customer onboarding workflows using n8n. Experience with Stripe and email automation required.',
      'deadline': '2024-12-10',
      'specialties': ['n8n', 'API Integration'],
      'urgent': true,
    },
    {
      'id': '3',
      'title': 'Zapier Integration Expert Needed',
      'clientName': 'Marketing Pro Agency',
      'clientRating': 4.7,
      'minBudget': 300,
      'maxBudget': 500,
      'brief':
          'Connect our marketing tools using Zapier. Need to sync data between HubSpot, Mailchimp, and Google Sheets.',
      'deadline': null,
      'specialties': ['Zapier'],
      'urgent': false,
    },
    {
      'id': '4',
      'title': 'Data Migration Automation',
      'clientName': 'Enterprise Corp',
      'clientRating': 4.95,
      'minBudget': 1500,
      'maxBudget': 2500,
      'brief':
          'Automate migration of 10K+ records from legacy system to new cloud platform. Python scripting experience preferred.',
      'deadline': '2024-12-20',
      'specialties': ['RPA', 'API Integration'],
      'urgent': false,
    },
    {
      'id': '5',
      'title': 'Invoice Processing Automation',
      'clientName': 'Finance Solutions',
      'clientRating': 4.6,
      'minBudget': 500,
      'maxBudget': 800,
      'brief':
          'Build an automated system to process and categorize invoices. OCR integration needed.',
      'deadline': '2024-12-08',
      'specialties': ['RPA'],
      'urgent': true,
    },
    {
      'id': '6',
      'title': 'Social Media Posting Automation',
      'clientName': 'Digital Marketing Co',
      'clientRating': 4.5,
      'minBudget': 200,
      'maxBudget': 400,
      'brief':
          'Create automated social media posting workflow across multiple platforms using n8n or Zapier.',
      'deadline': null,
      'specialties': ['n8n', 'Zapier'],
      'urgent': false,
    },
  ];

  List<Map<String, dynamic>> get _filteredJobs {
    return _allJobs.where((job) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          job['title'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          job['brief'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          job['clientName'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
      final matchesRating = job['clientRating'] >= _minClientRating;
      final matchesBudget =
          job['minBudget'] >= _minBudget && job['minBudget'] <= _maxBudget;
      final matchesSpecialty =
          _selectedSpecialties.isEmpty ||
          (job['specialties'] as List).any(
            (s) => _selectedSpecialties.contains(s),
          );
      final matchesDeadline =
          _selectedDeadline == 'All' ||
          (_selectedDeadline == 'Urgent' && job['urgent'] == true) ||
          (_selectedDeadline == 'This Week' && job['deadline'] != null) ||
          (_selectedDeadline == 'This Month' && job['deadline'] != null);
      return matchesSearch &&
          matchesRating &&
          matchesBudget &&
          matchesSpecialty &&
          matchesDeadline;
    }).toList();
  }

  void _showFilterMenu() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterMenu(),
    );
  }

  Widget _buildFilterMenu() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return StatefulBuilder(
      builder: (context, setModalState) => Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter Jobs',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.close,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Minimum Client Rating',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildFilterChip('All Ratings', 0.0, setModalState),
                    _buildFilterChip('3+ Stars', 3.0, setModalState),
                    _buildFilterChip('4+ Stars', 4.0, setModalState),
                    _buildFilterChip('4.5+ Stars', 4.5, setModalState),
                  ],
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Project Budget: \$${_minBudget.toInt()} - \$${_maxBudget.toInt()}',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                RangeSlider(
                  values: RangeValues(_minBudget, _maxBudget),
                  min: 100.0,
                  max: 5000.0,
                  divisions: 49,
                  labels: RangeLabels(
                    '\$${_minBudget.toInt()}',
                    '\$${_maxBudget.toInt()}',
                  ),
                  onChanged: (values) {
                    setModalState(() {
                      _minBudget = values.start;
                      _maxBudget = values.end;
                    });
                  },
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Required Specialty',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildSpecialtyChip('RPA', setModalState),
                    _buildSpecialtyChip('n8n', setModalState),
                    _buildSpecialtyChip('Zapier', setModalState),
                    _buildSpecialtyChip('API Integration', setModalState),
                    _buildSpecialtyChip('Salesforce', setModalState),
                  ],
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Deadline',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildDeadlineChip('All', setModalState),
                    _buildDeadlineChip('Urgent', setModalState),
                    _buildDeadlineChip('This Week', setModalState),
                    _buildDeadlineChip('This Month', setModalState),
                  ],
                ),
                const SizedBox(height: 32.0),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setModalState(() {
                            _minClientRating = 0.0;
                            _minBudget = 100.0;
                            _maxBudget = 5000.0;
                            _selectedSpecialties = [];
                            _selectedDeadline = 'All';
                          });
                          setState(() {});
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text('Clear All'),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          setState(() {});
                          Navigator.pop(context);
                        },
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text('Apply Filters'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildJobCard(Map<String, dynamic> job) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final hasDeadline = job['deadline'] != null;
    final isUrgent = job['urgent'] == true;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const JobDetails()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16.0),
          border: isUrgent
              ? Border.all(
                  color: colorScheme.error.withValues(alpha: 0.5),
                  width: 2.0,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 12.0,
              offset: const Offset(0.0, 4.0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isUrgent)
              Container(
                margin: const EdgeInsets.only(bottom: 12.0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(6.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.alarm,
                      size: 14.0,
                      color: colorScheme.onErrorContainer,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      'URGENT',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onErrorContainer,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              job['title'],
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12.0),
            Row(
              children: [
                Icon(
                  Icons.business_outlined,
                  size: 16.0,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 6.0),
                Expanded(
                  child: Text(
                    job['clientName'],
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(Icons.star, size: 16.0, color: Colors.amber[700]),
                const SizedBox(width: 4.0),
                Text(
                  job['clientRating'].toString(),
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            Row(
              children: [
                Icon(
                  Icons.attach_money,
                  size: 16.0,
                  color: colorScheme.primary,
                ),
                Text(
                  'Budget: \$${job['minBudget']} - \$${job['maxBudget']}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            Text(
              job['brief'],
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12.0),
            Wrap(
              spacing: 6.0,
              runSpacing: 6.0,
              children: (job['specialties'] as List<dynamic>)
                  .map(
                    (specialty) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 4.0,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer.withValues(
                          alpha: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(6.0),
                        border: Border.all(
                          color: colorScheme.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        specialty.toString(),
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            if (hasDeadline) ...[
              const SizedBox(height: 12.0),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 14.0,
                    color: colorScheme.tertiary,
                  ),
                  const SizedBox(width: 6.0),
                  Text(
                    'Deadline: ${job['deadline']}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.tertiary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    double value,
    void Function(void Function()) updateState,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = value == _minClientRating;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          updateState(() {
            _minClientRating = value;
          });
        }
      },
      backgroundColor: colorScheme.surfaceContainerHighest,
      selectedColor: colorScheme.primaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    );
  }

  Widget _buildSpecialtyChip(
    String specialty,
    void Function(void Function()) updateState,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = _selectedSpecialties.contains(specialty);
    return FilterChip(
      label: Text(specialty),
      selected: isSelected,
      onSelected: (selected) {
        updateState(() {
          if (selected) {
            _selectedSpecialties.add(specialty);
          } else {
            _selectedSpecialties.remove(specialty);
          }
        });
      },
      backgroundColor: colorScheme.surfaceContainerHighest,
      selectedColor: colorScheme.secondaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? colorScheme.onSecondaryContainer
            : colorScheme.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    );
  }

  Widget _buildDeadlineChip(
    String deadline,
    void Function(void Function()) updateState,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = deadline == _selectedDeadline;
    return FilterChip(
      label: Text(deadline),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          updateState(() {
            _selectedDeadline = deadline;
          });
        }
      },
      backgroundColor: colorScheme.surfaceContainerHighest,
      selectedColor: colorScheme.tertiaryContainer,
      labelStyle: TextStyle(
        color: isSelected
            ? colorScheme.onTertiaryContainer
            : colorScheme.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filteredList = _filteredJobs;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: Border(
                  bottom: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                    width: 1.0,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Job Board',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                          decoration: InputDecoration(
                            hintText: 'Search for jobs, skills, or titles...',
                            hintStyle: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            filled: true,
                            fillColor: colorScheme.surfaceContainerHighest,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 12.0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12.0),
                      Container(
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: IconButton(
                          onPressed: _showFilterMenu,
                          icon: Icon(
                            Icons.tune,
                            color: colorScheme.onPrimaryContainer,
                          ),
                          tooltip: 'Filters',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: filteredList.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.work_off_outlined,
                            size: 64.0,
                            color: colorScheme.onSurfaceVariant.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            'No jobs found',
                            style: textTheme.titleMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            'Try adjusting your filters',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20.0),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) =>
                          _buildJobCard(filteredList[index]),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const MainNavWithPost(currentIndex: 2),
    );
  }
}

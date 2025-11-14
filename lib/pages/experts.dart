import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/models/specialist.dart';
import 'package:autonode_1/pages/expert_profile.dart';
import 'package:autonode_1/models/review.dart';

@NowaGenerated()
class Experts extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const Experts({super.key});

  @override
  State<Experts> createState() {
    return _ExpertsState();
  }
}

@NowaGenerated()
class _ExpertsState extends State<Experts> {
  String _searchQuery = '';

  double _minRating = 0.0;

  double _minRate = 20.0;

  double _maxRate = 150.0;

  String _selectedSpecialty = 'All';

  int _minProjects = 0;

  /// Mock data for specialists
  final List<Map<String, dynamic>> _allSpecialists = [
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'specialty': 'RPA & Process Automation',
      'rating': 4.9,
      'projects': 32,
      'minRate': 60,
      'maxRate': 85,
      'avatar':
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
    },
    {
      'id': '2',
      'name': 'Michael Chen',
      'specialty': 'n8n Workflow Specialist',
      'rating': 4.8,
      'projects': 28,
      'minRate': 50,
      'maxRate': 75,
      'avatar':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
    },
    {
      'id': '3',
      'name': 'Emily Rodriguez',
      'specialty': 'Zapier Integration Expert',
      'rating': 4.95,
      'projects': 45,
      'minRate': 70,
      'maxRate': 95,
      'avatar':
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200',
    },
    {
      'id': '4',
      'name': 'David Thompson',
      'specialty': 'RPA Developer',
      'rating': 4.7,
      'projects': 19,
      'minRate': 45,
      'maxRate': 65,
      'avatar':
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
    },
    {
      'id': '5',
      'name': 'Lisa Anderson',
      'specialty': 'API Integration Specialist',
      'rating': 4.85,
      'projects': 38,
      'minRate': 65,
      'maxRate': 90,
      'avatar':
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=200',
    },
    {
      'id': '6',
      'name': 'James Wilson',
      'specialty': 'n8n & Zapier Expert',
      'rating': 4.6,
      'projects': 15,
      'minRate': 40,
      'maxRate': 60,
      'avatar':
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
    },
  ];

  List<Map<String, dynamic>> get _filteredSpecialists {
    return _allSpecialists.where((specialist) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          specialist['name'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          specialist['specialty'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
      final matchesRating = specialist['rating'] >= _minRating;
      final matchesRate =
          specialist['minRate'] >= _minRate &&
          specialist['minRate'] <= _maxRate;
      final matchesSpecialty =
          _selectedSpecialty == 'All' ||
          specialist['specialty'].toString().contains(_selectedSpecialty);
      final matchesProjects = specialist['projects'] >= _minProjects;
      return matchesSearch &&
          matchesRating &&
          matchesRate &&
          matchesSpecialty &&
          matchesProjects;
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
                      'Filter Specialists',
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
                  'Minimum Rating',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildFilterChip('All Ratings', 0.0, _minRating, (value) {
                      setModalState(() => _minRating = value);
                    }),
                    _buildFilterChip('3+ Stars', 3.0, _minRating, (value) {
                      setModalState(() => _minRating = value);
                    }),
                    _buildFilterChip('4+ Stars', 4.0, _minRating, (value) {
                      setModalState(() => _minRating = value);
                    }),
                    _buildFilterChip('4.5+ Stars', 4.5, _minRating, (value) {
                      setModalState(() => _minRating = value);
                    }),
                  ],
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Hourly Rate: \$${_minRate.toInt()} - \$${_maxRate.toInt()}',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                RangeSlider(
                  values: RangeValues(_minRate, _maxRate),
                  min: 20.0,
                  max: 150.0,
                  divisions: 26,
                  labels: RangeLabels(
                    '\$${_minRate.toInt()}',
                    '\$${_maxRate.toInt()}',
                  ),
                  onChanged: (values) {
                    setModalState(() {
                      _minRate = values.start;
                      _maxRate = values.end;
                    });
                  },
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Automation Specialty',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildFilterChip('All', 'All', _selectedSpecialty, (value) {
                      setModalState(() => _selectedSpecialty = value);
                    }),
                    _buildFilterChip('RPA', 'RPA', _selectedSpecialty, (value) {
                      setModalState(() => _selectedSpecialty = value);
                    }),
                    _buildFilterChip('n8n', 'n8n', _selectedSpecialty, (value) {
                      setModalState(() => _selectedSpecialty = value);
                    }),
                    _buildFilterChip('Zapier', 'Zapier', _selectedSpecialty, (
                      value,
                    ) {
                      setModalState(() => _selectedSpecialty = value);
                    }),
                  ],
                ),
                const SizedBox(height: 24.0),
                Text(
                  'Minimum Projects',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12.0),
                Wrap(
                  spacing: 8.0,
                  children: [
                    _buildFilterChip('Any', 0, _minProjects, (value) {
                      setModalState(() => _minProjects = value);
                    }),
                    _buildFilterChip('5+ Projects', 5, _minProjects, (value) {
                      setModalState(() => _minProjects = value);
                    }),
                    _buildFilterChip('10+ Projects', 10, _minProjects, (value) {
                      setModalState(() => _minProjects = value);
                    }),
                    _buildFilterChip('20+ Projects', 20, _minProjects, (value) {
                      setModalState(() => _minProjects = value);
                    }),
                  ],
                ),
                const SizedBox(height: 32.0),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setModalState(() {
                            _minRating = 0.0;
                            _minRate = 20.0;
                            _maxRate = 150.0;
                            _selectedSpecialty = 'All';
                            _minProjects = 0;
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

  Widget _buildFilterChip(
    String label,
    dynamic value,
    dynamic currentValue,
    Function(dynamic) onSelected,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = value == currentValue;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          onSelected(value);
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

  Widget _buildSpecialistCard(Map<String, dynamic> specialist) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        final specialistObj = Specialist(
          id: specialist['id'] as String,
          name: specialist['name'] as String,
          specialty: specialist['specialty'] as String,
          rating: (specialist['rating'] as num).toDouble(),
          projects: specialist['projects'] as int,
          minRate: specialist['minRate'] as int,
          maxRate: specialist['maxRate'] as int,
          avatar: specialist['avatar'] as String,
          bio:
              'Experienced automation specialist with ${specialist['projects']}+ successful projects. Passionate about helping businesses streamline their workflows and increase efficiency through smart automation solutions. I specialize in creating custom workflows that save time and reduce manual work.',
          skills: _getSkillsForSpecialty(specialist['specialty'] as String),
          clientsServed: ((specialist['projects'] as int) * 0.8).round(),
          reviews: _getMockReviews(specialist['name'] as String),
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExpertProfile(specialist: specialistObj),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 12.0,
              offset: const Offset(0.0, 4.0),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 36.0,
              backgroundImage: NetworkImage(specialist['avatar']),
              backgroundColor: colorScheme.primaryContainer,
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    specialist['name'],
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    specialist['specialty'],
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Wrap(
                    spacing: 16.0,
                    runSpacing: 8.0,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star,
                            size: 16.0,
                            color: Colors.amber[700],
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            specialist['rating'].toString(),
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.work_outline,
                            size: 16.0,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            '${specialist['projects']}+ Projects',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.payments_outlined,
                            size: 16.0,
                            color: colorScheme.tertiary,
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            '\$${specialist['minRate']} - \$${specialist['maxRate']}/hr',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.0,
              color: colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  List<String> _getSkillsForSpecialty(String specialty) {
    if (specialty.contains('RPA')) {
      return [
        'UiPath',
        'Automation Anywhere',
        'Blue Prism',
        'Python',
        'Process Mining',
      ];
    } else {
      if (specialty.contains('n8n')) {
        return [
          'n8n',
          'API Integration',
          'Workflow Design',
          'JavaScript',
          'Webhooks',
          'Database Integration',
        ];
      } else {
        if (specialty.contains('Zapier')) {
          return [
            'Zapier',
            'Multi-step Zaps',
            'Custom Integrations',
            'Webhooks',
            'Data Mapping',
          ];
        } else {
          if (specialty.contains('API')) {
            return [
              'REST APIs',
              'GraphQL',
              'API Design',
              'Authentication',
              'Node.js',
              'Python',
            ];
          } else {
            return [
              'Automation',
              'Integration',
              'Workflow Design',
              'Problem Solving',
            ];
          }
        }
      }
    }
  }

  List<Review> _getMockReviews(String specialistName) {
    return [
      Review(
        id: '1',
        clientName: 'Robert Martinez',
        clientAvatar:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
        rating: 5.0,
        comment:
            'Excellent work! ${specialistName} delivered exactly what I needed and went above and beyond to ensure everything was working perfectly. Highly recommended!',
        date: DateTime.now().subtract(const Duration(days: 15)),
      ),
      Review(
        id: '2',
        clientName: 'Jennifer Lee',
        clientAvatar:
            'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
        rating: 5.0,
        comment:
            'Great communication and fast delivery. The automation saved us countless hours of manual work. Will definitely work with ${specialistName} again!',
        date: DateTime.now().subtract(const Duration(days: 42)),
      ),
      Review(
        id: '3',
        clientName: 'David Thompson',
        clientAvatar:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
        rating: 4.0,
        comment:
            'Very professional and knowledgeable. The project was completed on time and works as expected. Minor tweaks needed but overall great experience.',
        date: DateTime.now().subtract(const Duration(days: 68)),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final filteredList = _filteredSpecialists;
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
                    'Find Experts',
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
                            hintText: 'Search by name, skill, or specialty...',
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
                            Icons.search_off,
                            size: 64.0,
                            color: colorScheme.onSurfaceVariant.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            'No specialists found',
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
                          _buildSpecialistCard(filteredList[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

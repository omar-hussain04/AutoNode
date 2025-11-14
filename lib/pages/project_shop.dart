import 'package:flutter/material.dart';
import 'package:autonode_1/models/shop_project.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/components/filter_modal.dart';
import 'package:autonode_1/components/project_shop_card.dart';
import 'package:autonode_1/components/main_nav_with_post.dart';

@NowaGenerated()
class ProjectShop extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const ProjectShop({super.key});

  @override
  State<ProjectShop> createState() {
    return _ProjectShopState();
  }
}

@NowaGenerated()
class _ProjectShopState extends State<ProjectShop> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  String? _selectedProgrammer;

  String? _priceRange;

  List<String> _selectedCategories = [];

  /// Mock data for demonstration
  /// Replace this with your actual data source (API or Database)
  final List<ShopProject> _allProjects = [
    ShopProject(
      id: '1',
      title: 'Google Sheets to Email Bot',
      description:
          'Automatically sends a summary email from a Google Sheet every day.',
      category: 'Reporting',
      programmerName: 'John Smith',
      price: 49.99,
      imageUrl:
          'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400',
    ),
    ShopProject(
      id: '2',
      title: 'Sales Lead Automation',
      description:
          'Capture leads from multiple sources and organize them automatically.',
      category: 'Sales Automation',
      programmerName: 'Sarah Johnson',
      price: 79.99,
      imageUrl:
          'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400',
    ),
    ShopProject(
      id: '3',
      title: 'Social Media Post Scheduler',
      description:
          'Schedule and auto-post content across all your social media platforms.',
      category: 'Marketing Bots',
      programmerName: 'Michael Chen',
      price: 99.99,
      imageUrl:
          'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=400',
    ),
    ShopProject(
      id: '4',
      title: 'Data Entry Assistant',
      description:
          'Automatically extract and organize data from PDFs and forms.',
      category: 'Data Entry',
      programmerName: 'Emma Davis',
      price: 59.99,
      imageUrl:
          'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400',
    ),
    ShopProject(
      id: '5',
      title: 'Invoice Generator Pro',
      description:
          'Generate and send professional invoices automatically from your CRM.',
      category: 'Reporting',
      programmerName: 'John Smith',
      price: 89.99,
      imageUrl:
          'https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?w=400',
    ),
  ];

  List<ShopProject> get _filteredProjects {
    return _allProjects.where((project) {
      if (_searchQuery.isNotEmpty) {
        final searchLower = _searchQuery.toLowerCase();
        if (!project.title.toLowerCase().contains(searchLower) &&
            !project.description.toLowerCase().contains(searchLower)) {
          return false;
        }
      }
      if (_selectedProgrammer != null && _selectedProgrammer!.isNotEmpty) {
        if (project.programmerName != _selectedProgrammer) {
          return false;
        }
      }
      if (_priceRange != null) {
        if (_priceRange == 'Free' && project.price > 0) {
          return false;
        }
        if (_priceRange == 'Under \$50' && project.price >= 50) {
          return false;
        }
        if (_priceRange == '\$50 - \$200' &&
            (project.price < 50 || project.price > 200)) {
          return false;
        }
        if (_priceRange == '\$200+' && project.price < 200) {
          return false;
        }
      }
      if (_selectedCategories.isNotEmpty) {
        if (!_selectedCategories.contains(project.category)) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  int currentIndex = 0;

  void _openFilterModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterModal(
        selectedProgrammer: _selectedProgrammer,
        priceRange: _priceRange,
        selectedCategories: _selectedCategories,
        onApply: (programmer, price, categories) {
          setState(() {
            _selectedProgrammer = programmer;
            _priceRange = price;
            _selectedCategories = categories;
          });
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 4.0,
                    offset: const Offset(0.0, 2.0),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Search for pre-built solutions...',
                        prefixIcon: Icon(
                          Icons.search,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        filled: true,
                        fillColor: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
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
                  Material(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12.0),
                    child: InkWell(
                      onTap: _openFilterModal,
                      borderRadius: BorderRadius.circular(12.0),
                      child: Container(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.tune,
                              color: Theme.of(
                                context,
                              ).colorScheme.onPrimaryContainer,
                              size: 20.0,
                            ),
                            const SizedBox(width: 6.0),
                            Text(
                              'Filters',
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_selectedProgrammer != null ||
                _priceRange != null ||
                _selectedCategories.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      if (_selectedProgrammer != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Chip(
                            label: Text(_selectedProgrammer!),
                            deleteIcon: const Icon(Icons.close, size: 18.0),
                            onDeleted: () {
                              setState(() {
                                _selectedProgrammer = null;
                              });
                            },
                          ),
                        ),
                      if (_priceRange != null)
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Chip(
                            label: Text(_priceRange!),
                            deleteIcon: const Icon(Icons.close, size: 18.0),
                            onDeleted: () {
                              setState(() {
                                _priceRange = null;
                              });
                            },
                          ),
                        ),
                      ..._selectedCategories.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Chip(
                            label: Text(category),
                            deleteIcon: const Icon(Icons.close, size: 18.0),
                            onDeleted: () {
                              setState(() {
                                _selectedCategories.remove(category);
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: _filteredProjects.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64.0,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant
                                .withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            'No projects found',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 8.0),
                          Text(
                            'Try adjusting your filters',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: _filteredProjects.length,
                      itemBuilder: (context, index) =>
                          ProjectShopCard(project: _filteredProjects[index]),
                    ),
            ),
            FlexSizedBox(
              width: 393.0,
              height: 58.0,
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.shadow.withValues(alpha: 0.1),
                      blurRadius: 8.0,
                      offset: const Offset(0.0, -2),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  selectedItemColor: Theme.of(context).colorScheme.primary,
                  unselectedItemColor: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant,
                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                  showUnselectedLabels: true,
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.home_outlined),
                      activeIcon: Icon(Icons.home),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.people_outline),
                      activeIcon: Icon(Icons.people),
                      label: 'Experts',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.work_outline),
                      activeIcon: Icon(Icons.work),
                      label: 'Jobs',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.chat_bubble_outline),
                      activeIcon: Icon(Icons.chat_bubble),
                      label: 'Chats',
                    ),
                  ],
                  currentIndex: currentIndex,
                  onTap: (value) {
                    currentIndex = value;
                    setState(() {});
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const Placeholder(
        fallbackHeight: 100.0,
        fallbackWidth: 100.0,
      ),
    );
  }
}

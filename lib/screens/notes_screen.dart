import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vvfgc_student_app/providers/auth_provider.dart';
import 'package:vvfgc_student_app/providers/notes_provider.dart';
import 'package:vvfgc_student_app/utils/constants.dart';
import 'package:vvfgc_student_app/widgets/note_card.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final RefreshController _refreshController = RefreshController();
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'all';
  String _selectedCourse = 'all';
  String _selectedYear = 'all';
  String _selectedSemester = 'all';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadNotes();
    });
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadNotes() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final notesProvider = Provider.of<NotesProvider>(context, listen: false);

    if (authProvider.token != null) {
      await notesProvider.loadNotes(token: authProvider.token, refresh: true);
    }
  }

  Future<void> _onRefresh() async {
    await _loadNotes();
    _refreshController.refreshCompleted();
  }

  Future<void> _onLoading() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final notesProvider = Provider.of<NotesProvider>(context, listen: false);

    if (authProvider.token != null) {
      await notesProvider.loadNotes(token: authProvider.token);
    }
    _refreshController.loadComplete();
  }

  void _onFilterChanged(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
    _applyFilters();
  }

  void _onCourseChanged(String course) {
    setState(() {
      _selectedCourse = course;
    });
    _applyFilters();
  }

  void _onYearChanged(String year) {
    setState(() {
      _selectedYear = year;
    });
    _applyFilters();
  }

  void _onSemesterChanged(String semester) {
    setState(() {
      _selectedSemester = semester;
    });
    _applyFilters();
  }

  void _applyFilters() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final notesProvider = Provider.of<NotesProvider>(context, listen: false);

    if (authProvider.token != null) {
      if (_selectedFilter != 'all') {
        notesProvider.loadNotesByType(
          _selectedFilter,
          token: authProvider.token,
          refresh: true,
        );
      } else if (_selectedCourse != 'all') {
        notesProvider.loadNotesByCourse(
          _selectedCourse,
          token: authProvider.token,
          refresh: true,
        );
      } else {
        notesProvider.loadNotes(token: authProvider.token, refresh: true);
      }
    }
  }

  void _onSearch(String query) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final notesProvider = Provider.of<NotesProvider>(context, listen: false);

    if (authProvider.token != null) {
      notesProvider.searchNotes(query, token: authProvider.token);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingMedium),
              color: Colors.white,
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search notes...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _onSearch('');
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppColors.background,
                ),
                onChanged: _onSearch,
              ),
            ),

            // Filters
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMedium,
                vertical: AppSizes.paddingSmall,
              ),
              child: Column(
                children: [
                  // Type Filter
                  Row(
                    children: [
                      const Text(
                        'Type: ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _FilterChip(
                                label: 'All',
                                selected: _selectedFilter == 'all',
                                onSelected: (selected) {
                                  if (selected) _onFilterChanged('all');
                                },
                              ),
                              const SizedBox(width: 8),
                              _FilterChip(
                                label: 'NEP',
                                selected: _selectedFilter == 'NEP',
                                onSelected: (selected) {
                                  if (selected) _onFilterChanged('NEP');
                                },
                              ),
                              const SizedBox(width: 8),
                              _FilterChip(
                                label: 'SEP',
                                selected: _selectedFilter == 'SEP',
                                onSelected: (selected) {
                                  if (selected) _onFilterChanged('SEP');
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Course, Year, Semester Filters
                  Row(
                    children: [
                      Expanded(
                        child: _FilterDropdown(
                          label: 'Course',
                          value: _selectedCourse,
                          items: const ['all', 'BCA', 'BCOM', 'Electronics'],
                          onChanged: _onCourseChanged,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _FilterDropdown(
                          label: 'Year',
                          value: _selectedYear,
                          items: const [
                            'all',
                            '1st Year',
                            '2nd Year',
                            '3rd Year',
                            '4th Year',
                          ],
                          onChanged: _onYearChanged,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _FilterDropdown(
                          label: 'Semester',
                          value: _selectedSemester,
                          items: const [
                            'all',
                            '1st Sem',
                            '2nd Sem',
                            '3rd Sem',
                            '4th Sem',
                            '5th Sem',
                            '6th Sem',
                            '7th Sem',
                            '8th Sem',
                          ],
                          onChanged: _onSemesterChanged,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Notes List
            Expanded(
              child: Consumer<NotesProvider>(
                builder: (context, notesProvider, child) {
                  if (notesProvider.isLoading && notesProvider.notes.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final notesToShow =
                      _searchController.text.isNotEmpty
                          ? notesProvider.searchResults
                          : notesProvider.notes;

                  if (notesToShow.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.note_outlined,
                            size: 64,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _searchController.text.isNotEmpty
                                ? 'No notes found for "${_searchController.text}"'
                                : AppStrings.noNotesFound,
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return SmartRefresher(
                    controller: _refreshController,
                    enablePullDown: true,
                    enablePullUp: notesProvider.hasMore,
                    onRefresh: _onRefresh,
                    onLoading: _onLoading,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppSizes.paddingMedium),
                      itemCount: notesToShow.length,
                      itemBuilder: (context, index) {
                        final note = notesToShow[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: NoteCard(note: note),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      selectedColor: AppColors.primary.withValues(alpha: 0.2),
      checkmarkColor: AppColors.primary,
      labelStyle: TextStyle(
        color: selected ? AppColors.primary : AppColors.textSecondary,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items:
                  items.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item == 'all' ? 'All' : item,
                        style: const TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  onChanged(newValue);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

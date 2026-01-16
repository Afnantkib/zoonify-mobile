import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../home/providers/business_provider.dart';
import '../../widgets/business_card.dart';
import 'widgets/search_filters.dart';
import '../../utils/constants.dart';

/// Search and discovery screen
class SearchScreen extends ConsumerStatefulWidget {
  final String? initialCategory;

  const SearchScreen({super.key, this.initialCategory});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCategory;
  int _sortOption = 0;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _performSearch();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    ref.read(businessSearchProvider.notifier).searchAndFilter(
          query: _searchController.text,
          category: _selectedCategory,
          sortBy: _sortOption,
        );
  }

  @override
  Widget build(BuildContext context) {
    final searchResults = ref.watch(businessSearchProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Services'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for services...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _performSearch();
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                ),
                filled: true,
              ),
              onChanged: (value) {
                _performSearch();
              },
            ),
          ),

          // Category chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.paddingMedium,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = null;
                      });
                      _performSearch();
                    },
                  ),
                ),
                ...AppConstants.categories.map((cat) {
                  final name = cat['name'] as String;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(name),
                      selected: _selectedCategory == name,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? name : null;
                        });
                        _performSearch();
                      },
                    ),
                  );
                }),
              ],
            ),
          ),

          // Sort filters
          SearchFilters(
            selectedSort: _sortOption,
            onSortChanged: (value) {
              setState(() {
                _sortOption = value;
              });
              _performSearch();
            },
          ),

          const Divider(height: 1),

          // Results count
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${searchResults.length} results found',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),

          // Results list
          Expanded(
            child: searchResults.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No results found',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.paddingMedium,
                    ),
                    itemCount: searchResults.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: BusinessCard(
                          business: searchResults[index],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

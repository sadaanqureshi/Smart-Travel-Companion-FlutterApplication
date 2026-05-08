import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String _selectedSort = 'Recommended';
  final List<String> _categories = ['Mountains', 'Lakes', 'Forests', 'Cities'];
  final List<String> _selectedCategories = [];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Filter', style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedSort = 'Recommended';
                _selectedCategories.clear();
              });
            },
            child: const Text('Clear All', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Sort by', textColor),
            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              children: ['Recommended', 'Most Popular', 'Price: Low to High'].map((sort) {
                final isSelected = _selectedSort == sort;
                return ChoiceChip(
                  label: Text(sort),
                  selected: isSelected,
                  selectedColor: AppColors.primary,
                  onSelected: (val) => setState(() => _selectedSort = sort),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            _buildSectionTitle('Category', textColor),
            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              children: _categories.map((cat) {
                final isSelected = _selectedCategories.contains(cat);
                return FilterChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (val) {
                    setState(() {
                      val ? _selectedCategories.add(cat) : _selectedCategories.remove(cat);
                    });
                  },
                );
              }).toList(),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  // YAHAN FIX KIYA HAI: RoundedRectangleBorder use karna hai
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Show Results', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color));
  }
}
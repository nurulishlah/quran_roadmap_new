import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../core/app_colors.dart';
import '../../data/models/surah.dart';
import '../../data/providers.dart';
import '../widgets/surah_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _searchQuery = "";
  String _filter = "All"; // All, Completed, Remaining

  @override
  Widget build(BuildContext context) {
    final surahsAsyncValue = ref.watch(surahsProvider);
    final userProgress = ref.watch(userProgressProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primary,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.menu_book, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Quran Roadmap",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "TRACK YOUR JOURNEY",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.list, color: Colors.white),
          ),
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Progress",
                      style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                    Text(
                      "${userProgress.length} / 114 Surahs (${(userProgress.length / 114 * 100).toStringAsFixed(0)}%)",
                      style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearPercentIndicator(
                  lineHeight: 8.0,
                  percent: userProgress.length / 114,
                  backgroundColor: Colors.black.withOpacity(0.2),
                  progressColor: AppColors.accent,
                  barRadius: const Radius.circular(4),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
      ),
      body: surahsAsyncValue.when(
        data: (List<Surah> surahs) {
          // Filter Logic
          final filteredSurahs = surahs.where((surah) {
            final matchesSearch = surah.englishName.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                                  surah.englishNameTranslation.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                                  surah.number.toString().contains(_searchQuery);
            
            final isCompleted = userProgress.contains(surah.number);
            
            if (_filter == "Completed" && !isCompleted) return false;
            if (_filter == "Remaining" && isCompleted) return false;
            
            return matchesSearch;
          }).toList();

          return Column(
            children: [
              // Search Bar & Filter
              Container(
                color: AppColors.background,
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: InputDecoration(
                        hintText: "Search by Name, Meaning, or Number...",
                        hintStyle: GoogleFonts.poppins(color: Colors.grey),
                        prefixIcon: const Icon(Icons.search, color: AppColors.accent),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _FilterChip(
                          label: "All",
                          isSelected: _filter == "All",
                          onTap: () => setState(() => _filter = "All"),
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label: "Completed",
                          isSelected: _filter == "Completed",
                          onTap: () => setState(() => _filter = "Completed"),
                        ),
                         const SizedBox(width: 8),
                        _FilterChip(
                          label: "Remaining",
                          isSelected: _filter == "Remaining",
                          onTap: () => setState(() => _filter = "Remaining"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // List
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: ListView.builder(
                    itemCount: filteredSurahs.length,
                    itemBuilder: (context, index) {
                      return SurahCard(surah: filteredSurahs[index]);
                    },
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (err, stack) => Center(child: Text("Error: $err")),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFC8E6C9) : Colors.white, // Light green if selected
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? AppColors.primary : Colors.grey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

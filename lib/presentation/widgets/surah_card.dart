import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../data/models/surah.dart';
import '../../data/providers.dart';

class SurahCard extends ConsumerWidget {
  final Surah surah;

  const SurahCard({super.key, required this.surah});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCompleted = ref.watch(userProgressProvider).contains(surah.number);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background Arabic Text
          Positioned(
            bottom: -10,
            right: 0, // In design it's usually right or left, screenshot shows left actually? 
            // Screenshot: "Al-Fatihah" -> Arabic is faint on left? or right?
            // "Fatihah" arabic text is usually aligned left or right.
            // Screenshot shows faint arabic text "الفاتحة" on the LEFT bottom.
            left: 10,
            child: Text(
              surah.arabicName,
              style: GoogleFonts.amiri(
                fontSize: 40,
                color: AppColors.primary.withOpacity(0.1),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    surah.englishName,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${surah.number}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    surah.englishNameTranslation,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.buttonGreen,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "•",
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "${surah.numberOfAyahs} Verses",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "•",
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    surah.revelationType,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                   if (surah.juz != null) ...[
                     const SizedBox(width: 8),
                      Text(
                        "•",
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          "JUZ ${surah.juz}",
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                   ]
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      ref.read(userProgressProvider.notifier).toggleSurah(surah.number);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isCompleted ? AppColors.buttonGreen : Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          if (isCompleted)
                            const Padding(
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(Icons.check_circle, color: Colors.white, size: 16),
                            ),
                          Text(
                            isCompleted ? "Done" : "Mark Done", // Original screenshot has "Done" or "Mark Done" (radio button style in second card)
                            // The screenshot shows "Mark Done" with radio circle for empty, and "Done" with check for completed.
                            // I'll stick to a button style for now, similar to the first card "Done".
                            // Actually the second card "Al-Baqarah" shows "Mark Done" with a circle outline.
                            // The first one "Al-Fatihah" shows filled green "Done" with check.
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isCompleted ? Colors.white : AppColors.textSecondary,
                            ),
                          ),
                          if (!isCompleted)
                             Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Icon(Icons.radio_button_unchecked, color: AppColors.textSecondary, size: 16),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

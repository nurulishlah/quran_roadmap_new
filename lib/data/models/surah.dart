import 'package:equatable/equatable.dart';

class Surah extends Equatable {
  final int number;
  final String englishName;
  final String englishNameTranslation;
  final int numberOfAyahs;
  final String revelationType;
  final String arabicName;
  final int? juz; // Can be null if not parsed, but we added it

  const Surah({
    required this.number,
    required this.englishName,
    required this.englishNameTranslation,
    required this.numberOfAyahs,
    required this.revelationType,
    required this.arabicName,
    this.juz,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'] as int,
      englishName: json['englishName'] as String,
      englishNameTranslation: json['englishNameTranslation'] as String,
      numberOfAyahs: json['numberOfAyahs'] as int,
      revelationType: json['revelationType'] as String,
      arabicName: json['arabicName'] as String,
      juz: json['juz'] as int?,
    );
  }

  @override
  List<Object?> get props => [number, englishName, englishNameTranslation, numberOfAyahs, revelationType, arabicName, juz];
}

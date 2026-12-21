class ExperienceModel {
  final String role;
  final String company;
  final String period;
  final String description;
  final List<String> highlights;
  final String? companyUrl;

  const ExperienceModel({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
    this.highlights = const <String>[],
    this.companyUrl,
  });
}

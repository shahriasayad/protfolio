class ExperienceModel {
  final String role;
  final String company;
  final String period;
  final String description;
  final List<String> highlights;
  final List<String> stack;
  final String? employmentType;
  final String? location;
  final String? companyUrl;

  const ExperienceModel({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
    this.highlights = const <String>[],
    this.stack = const <String>[],
    this.employmentType,
    this.location,
    this.companyUrl,
  });
}

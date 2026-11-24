class Major {
  final String name;
  final String category;
  final Set<String> eligibleTracks;
  final Set<String> coreSubjects;
  final double minAverage;

  Major({
    required this.name,
    required this.category,
    required this.eligibleTracks,
    required this.coreSubjects,
    required this.minAverage,
  });
}

// Set لمنع تكرار المسارات
final Set<String> bacTracks = {'SV', 'SG', 'LH', 'SE' , 'BT3' , 'TS'};

// List للاختصاصات الجامعية
final List<Major> majorsList = [
  Major(
    name: 'Computer Science',
    category: 'Technology & Computing',
    eligibleTracks: {'SV', 'SG', 'SE'  , 'BT3' , 'TS'},
    coreSubjects: {'Math', 'Physics'},
    minAverage: 12.0,
  ),
  Major(
    name: 'Engineer',
    category: 'Technology & Engineering',
    eligibleTracks: {'SV', 'SG', 'SE'  , 'BT3' , 'TS'},
    coreSubjects: {'Math', 'Physics' , 'chemistry'},
    minAverage: 12.0,
  ),
  Major(
    name: 'Business Administration',
    category: 'Business & Management',
    eligibleTracks: {'SV', 'SG', 'LH', 'SE' , 'BT3' , 'TS'},
    coreSubjects: {'Economics', 'Math'},
    minAverage: 11.0,
  ),
  Major(
    name: 'Biology & Health Sciences',
    category: 'Science & Health',
    eligibleTracks: {'SV', 'SG' , 'BT3' , 'TS'},
    coreSubjects: {'Biology', 'Chemistry'},
    minAverage: 13.0,
  ),
];

// Map لربط اسم الاختصاص بأدنى معدل مطلوب
final Map<String, double> majorMinAverages = {
  for (var m in majorsList) m.name: m.minAverage,
};
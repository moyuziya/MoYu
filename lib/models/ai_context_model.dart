/// AI 协同上下文，帮助龙虾理解项目设计规范
class AiContextModel {
  String projectGoal;
  Map<String, dynamic> designSystem;
  List<Map<String, String>> pageRelations;
  Map<String, dynamic> componentConventions;
  String notes;

  AiContextModel({
    this.projectGoal = '',
    Map<String, dynamic>? designSystem,
    List<Map<String, String>>? pageRelations,
    Map<String, dynamic>? componentConventions,
    this.notes = '',
  })  : designSystem = designSystem ??
            {
              'primaryColor': '#2196F3',
              'secondaryColor': '#FF9800',
              'backgroundColor': '#FFFFFF',
              'textColor': '#333333',
              'borderRadius': 8,
              'spacing': 16,
              'fontFamily': 'System',
            },
        pageRelations = pageRelations ?? [],
        componentConventions = componentConventions ?? {};

  Map<String, dynamic> toJson() => {
        'projectGoal': projectGoal,
        'designSystem': designSystem,
        'pageRelations': pageRelations,
        'componentConventions': componentConventions,
        'notes': notes,
      };

  factory AiContextModel.fromJson(Map<String, dynamic> json) => AiContextModel(
        projectGoal: json['projectGoal'] as String? ?? '',
        designSystem: json['designSystem'] as Map<String, dynamic>? ?? {},
        pageRelations: (json['pageRelations'] as List<dynamic>?)
                ?.map((e) => Map<String, String>.from(e as Map))
                .toList() ??
            [],
        componentConventions:
            json['componentConventions'] as Map<String, dynamic>? ?? {},
        notes: json['notes'] as String? ?? '',
      );
}

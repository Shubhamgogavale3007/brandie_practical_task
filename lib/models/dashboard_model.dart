class DashboardDataModel {
  final String imagePath;
  final String recommendedFrom;
  final String recommendedBy;
  final String description;
  final String tags;
  final String referralCode;
  final String referralLink;
  final bool isExpanded;

  DashboardDataModel({
    required this.imagePath,
    required this.recommendedFrom,
    required this.recommendedBy,
    required this.description,
    required this.tags,
    required this.referralCode,
    required this.referralLink,
    this.isExpanded = false,
  });

  DashboardDataModel copyWith({
    String? imagePath,
    String? recommendedFrom,
    String? recommendedBy,
    String? description,
    String? tags,
    String? referralCode,
    String? referralLink,
    bool? isExpanded,
  }) {
    return DashboardDataModel(
      imagePath: imagePath ?? this.imagePath,
      recommendedFrom: recommendedFrom ?? this.recommendedFrom,
      recommendedBy: recommendedBy ?? this.recommendedBy,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      referralCode: referralCode ?? this.referralCode,
      referralLink: referralLink ?? this.referralLink,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}

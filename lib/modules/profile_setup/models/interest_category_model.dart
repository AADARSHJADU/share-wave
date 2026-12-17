/// Promoter advertising category option.
class InterestCategoryModel {
  const InterestCategoryModel({
    required this.id,
    required this.titleKey,
    required this.emoji,
  });

  final String id;
  final String titleKey;
  final String emoji;

  static const List<InterestCategoryModel> defaultCategories = [
    InterestCategoryModel(id: 'fashion', titleKey: 'cat_fashion', emoji: '🛍️'),
    InterestCategoryModel(id: 'food', titleKey: 'cat_food', emoji: '🍴'),
    InterestCategoryModel(id: 'events', titleKey: 'cat_events', emoji: '🎉'),
    InterestCategoryModel(id: 'property', titleKey: 'cat_property', emoji: '🏠'),
    InterestCategoryModel(id: 'tech', titleKey: 'cat_tech', emoji: '📱'),
    InterestCategoryModel(
      id: 'education',
      titleKey: 'cat_education',
      emoji: '🎓',
    ),
    InterestCategoryModel(id: 'travel', titleKey: 'cat_travel', emoji: '✈️'),
    InterestCategoryModel(id: 'home', titleKey: 'cat_home', emoji: '🛋️'),
  ];
}

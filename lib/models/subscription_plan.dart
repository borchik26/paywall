class SubscriptionPlan {
  final String id;
  final String title;
  final String price;
  final String duration;
  final String? discount;

  const SubscriptionPlan({
    required this.id,
    required this.title,
    required this.price,
    required this.duration,
    this.discount,
  });
}

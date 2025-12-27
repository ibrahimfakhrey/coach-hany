class AppNotification {
  final int id;
  final String? text;
  final String? image;
  final String? imageUrl;
  final String targetType;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    this.text,
    this.image,
    this.imageUrl,
    required this.targetType,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] ?? 0,
      text: json['text'],
      image: json['image'],
      imageUrl: json['image_url'],
      targetType: json['target_type'] ?? 'all',
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }

  // Check if notification has any content to display
  bool get hasContent => text != null || image != null || imageUrl != null;
  
  // Get the image URL (either from image or image_url field)
  String? get displayImageUrl => image ?? imageUrl;
}

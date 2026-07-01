import 'package:equatable/equatable.dart';

class RoadSignCategory extends Equatable {
  const RoadSignCategory({required this.category, required this.items});

  final String category;
  final List<RoadSignItem> items;

  factory RoadSignCategory.fromJson(Map<String, dynamic> json) {
    final items = (json['items'] as List?)
            ?.whereType<Map<String, dynamic>>()
            .map(RoadSignItem.fromJson)
            .toList() ??
        <RoadSignItem>[];

    return RoadSignCategory(category: json['category']?.toString() ?? 'Boshqa', items: items);
  }

  RoadSignCategory copyWith({
    String? category,
    List<RoadSignItem>? items,
  }) {
    return RoadSignCategory(
      category: category ?? this.category,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [category, items];
}

class RoadSignItem extends Equatable {
  const RoadSignItem({required this.name, required this.image, required this.alt, required this.title});

  final String name;
  final String image;
  final String alt;
  final String title;

  String get resolvedAssetPath {
    var path = image.trim().replaceAll('\\', '/');
    while (path.startsWith('../')) {
      path = path.substring(3);
    }
    while (path.startsWith('./')) {
      path = path.substring(2);
    }
    if (path.startsWith('/')) {
      path = path.substring(1);
    }
    if (path.startsWith('uploads/')) {
      path = 'assets/$path';
    }
    if (!path.startsWith('assets/')) {
      path = 'assets/$path';
    }
    return path;
  }

  factory RoadSignItem.fromJson(Map<String, dynamic> json) {
    return RoadSignItem(
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      alt: json['alt']?.toString() ?? '',
      title: json['title']?.toString() ?? json['name']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [name, image, alt, title];
}

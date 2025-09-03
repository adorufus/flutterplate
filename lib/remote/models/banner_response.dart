import 'dart:convert';

class BannerResponse {
  final int status;
  final String message;
  final BannerMeta meta;
  final List<Banner> data;

  BannerResponse({
    required this.status,
    required this.message,
    required this.meta,
    required this.data,
  });

  factory BannerResponse.fromJson(Map<String, dynamic> json) {
    return BannerResponse(
      status: json['status'] as int,
      message: json['message'] as String,
      meta: BannerMeta.fromJson(json['meta'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>)
          .map((item) => Banner.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'meta': meta.toJson(),
      'data': data.map((item) => item.toJson()).toList(),
    };
  }
}

class BannerMeta {
  final int page;
  final int limit;
  final int offset;
  final String order;
  final String sortBy;
  final int count;
  final int totalPage;
  final String search;
  final String status;

  BannerMeta({
    required this.page,
    required this.limit,
    required this.offset,
    required this.order,
    required this.sortBy,
    required this.count,
    required this.totalPage,
    required this.search,
    required this.status,
  });

  factory BannerMeta.fromJson(Map<String, dynamic> json) {
    return BannerMeta(
      page: json['page'] as int,
      limit: json['limit'] as int,
      offset: json['offset'] as int,
      order: json['order'] as String,
      sortBy: json['sort_by'] as String,
      count: json['count'] as int,
      totalPage: json['total_page'] as int,
      search: json['search'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'limit': limit,
      'offset': offset,
      'order': order,
      'sort_by': sortBy,
      'count': count,
      'total_page': totalPage,
      'search': search,
      'status': status,
    };
  }
}

class Banner {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String priority;
  final String type;
  final String redirectUrl;
  final String? audiences;
  final String startTime;
  final String endTime;
  final int displayDuration;
  final String status;
  final String createdAt;
  final String modifiedAt;

  Banner({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.priority,
    required this.type,
    required this.redirectUrl,
    this.audiences,
    required this.startTime,
    required this.endTime,
    required this.displayDuration,
    required this.status,
    required this.createdAt,
    required this.modifiedAt,
  });

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['image_url'] as String,
      priority: json['priority'] as String,
      type: json['type'] as String,
      redirectUrl: json['redirect_url'] as String,
      audiences: json['audiences'] as String?,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      displayDuration: json['display_duration'] as int,
      status: json['status'] as String,
      createdAt: json['created_at'] as String,
      modifiedAt: json['modified_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'priority': priority,
      'type': type,
      'redirect_url': redirectUrl,
      'audiences': audiences,
      'start_time': startTime,
      'end_time': endTime,
      'display_duration': displayDuration,
      'status': status,
      'created_at': createdAt,
      'modified_at': modifiedAt,
    };
  }

  List<BannerAudience>? get parsedAudiences {
    if (audiences == null || audiences!.isEmpty) return null;
    try {
      final List<dynamic> audiencesList = jsonDecode(audiences!);
      return audiencesList
          .map((audience) => BannerAudience.fromJson(audience))
          .toList();
    } catch (e) {
      return null;
    }
  }
}

class BannerAudience {
  final String target;
  final String value;

  BannerAudience({
    required this.target,
    required this.value,
  });

  factory BannerAudience.fromJson(Map<String, dynamic> json) {
    return BannerAudience(
      target: json['target'] as String,
      value: json['value'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'target': target,
      'value': value,
    };
  }
}

class ProjectPhotoQuota {
  const ProjectPhotoQuota({
    required this.used,
    required this.cap,
    required this.canAdd,
  });

  final int used;
  final int? cap;
  final bool canAdd;

  factory ProjectPhotoQuota.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const ProjectPhotoQuota(used: 0, cap: null, canAdd: true);
    }
    int readInt(Object? v) {
      if (v is int) return v;
      if (v is num) return v.round();
      return 0;
    }

    return ProjectPhotoQuota(
      used: readInt(json['photo_library_used']),
      cap: json['photo_library_cap'] is int
          ? json['photo_library_cap'] as int
          : json['photo_library_cap'] is num
          ? (json['photo_library_cap'] as num).round()
          : null,
      canAdd: json['can_add_project_photo'] == true,
    );
  }
}

class ProjectPhotoRow {
  const ProjectPhotoRow({
    required this.id,
    required this.isReceipt,
    required this.itemId,
    required this.itemName,
    required this.stage,
    required this.thumbUrl,
    required this.url,
    required this.capturedAt,
  });

  final String id;
  final bool isReceipt;
  final String? itemId;
  final String? itemName;
  final String? stage;
  final String thumbUrl;
  final String url;
  final DateTime? capturedAt;

  factory ProjectPhotoRow.fromJson(Map<String, dynamic> json) {
    DateTime? captured;
    final raw = json['captured_at'] ?? json['created_at'];
    if (raw is String && raw.isNotEmpty) {
      captured = DateTime.tryParse(raw)?.toLocal();
    }

    return ProjectPhotoRow(
      id: json['id'] as String,
      isReceipt: json['is_receipt'] == true,
      itemId: json['item_id'] as String?,
      itemName: json['item_name'] as String?,
      stage: json['stage'] as String?,
      thumbUrl: json['thumb_url'] as String? ?? json['url'] as String? ?? '',
      url: json['url'] as String? ?? '',
      capturedAt: captured,
    );
  }
}

class ProjectPhotosPage {
  const ProjectPhotosPage({
    required this.photos,
    required this.quota,
    this.nextCursor,
  });

  final List<ProjectPhotoRow> photos;
  final ProjectPhotoQuota quota;
  final String? nextCursor;

  factory ProjectPhotosPage.fromJson(Map<String, dynamic> json) {
    final list = (json['photos'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(ProjectPhotoRow.fromJson)
        .toList();

    return ProjectPhotosPage(
      photos: list,
      quota: ProjectPhotoQuota.fromJson(
        json['quota'] as Map<String, dynamic>?,
      ),
      nextCursor: json['next_cursor'] as String?,
    );
  }
}
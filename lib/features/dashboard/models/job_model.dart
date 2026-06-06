class JobModel {
  final String title;
  final String companyName;
  final String location;
  final String description;
  final String applyUrl;
  final String slug;
  final bool isRemote;
  final List<String> tags;
  final String jobType;
  final int postedAt;

  const JobModel({
    required this.title,
    required this.companyName,
    required this.location,
    required this.description,
    required this.applyUrl,
    required this.slug,
    required this.isRemote,
    required this.tags,
    required this.jobType,
    required this.postedAt,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      title: json['title'] as String? ?? 'Untitled Position',
      companyName: json['company_name'] as String? ?? 'Unknown Company',
      location: json['location'] as String? ?? 'Not specified',
      description: json['description'] as String? ?? '',
      applyUrl: json['url'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      isRemote: json['remote'] as bool? ?? false,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((tag) => tag.toString())
              .toList() ??
          [],
      jobType: json['job_types'] is List
          ? ((json['job_types'] as List).isNotEmpty
              ? (json['job_types'] as List).first.toString()
              : '')
          : '',
      postedAt: json['created_at'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'company_name': companyName,
      'location': location,
      'description': description,
      'url': applyUrl,
      'slug': slug,
      'remote': isRemote,
      'tags': tags,
      'job_types': [jobType],
      'created_at': postedAt,
    };
  }

  String get postedTimeAgo {
    if (postedAt == 0) return 'Recently';
    final now = DateTime.now();
    final posted = DateTime.fromMillisecondsSinceEpoch(postedAt * 1000);
    final diff = now.difference(posted);
    if (diff.inDays > 30) return '${(diff.inDays / 30).floor()}mo ago';
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    return 'Just now';
  }

  String get initials {
    final words = companyName.trim().split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return companyName.isNotEmpty
        ? companyName.substring(0, companyName.length.clamp(0, 2)).toUpperCase()
        : 'JB';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is JobModel && runtimeType == other.runtimeType && slug == other.slug;

  @override
  int get hashCode => slug.hashCode;
}

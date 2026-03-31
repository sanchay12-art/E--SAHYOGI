class DashboardStats {
  const DashboardStats({
    this.total = 0,
    this.pending = 0,
    this.resolved = 0,
  });

  final int total;
  final int pending;
  final int resolved;

  int get resolutionRate {
    if (total == 0) {
      return 0;
    }
    return ((resolved / total) * 100).round();
  }

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      total: asInt(json['total']),
      pending: asInt(json['pending']),
      resolved: asInt(json['resolved']),
    );
  }
}

class ComplaintDraft {
  const ComplaintDraft({
    required this.name,
    required this.email,
    required this.phone,
    required this.state,
    required this.city,
    required this.pincode,
    required this.area,
    required this.location,
    required this.title,
    required this.priority,
    required this.category,
    required this.department,
    required this.description,
  });

  final String name;
  final String email;
  final String phone;
  final String state;
  final String city;
  final String pincode;
  final String area;
  final String location;
  final String title;
  final String priority;
  final String category;
  final String department;
  final String description;

  Map<String, String> toApiFields() {
    return <String, String>{
      'name': name,
      'email': email,
      'phone': phone,
      'state': state,
      'city': city,
      'pincode': pincode,
      'area': area,
      'location': location,
      'title': title,
      'priority': priority,
      'category': category,
      'department': department,
      'description': description,
    };
  }
}

class ComplaintSubmissionResult {
  const ComplaintSubmissionResult({
    required this.code,
    required this.status,
    required this.message,
  });

  final String code;
  final String status;
  final String message;

  factory ComplaintSubmissionResult.fromJson(Map<String, dynamic> json) {
    return ComplaintSubmissionResult(
      code: asString(json['code']),
      status: asString(json['status']),
      message: asString(json['message']),
    );
  }
}

class ComplaintStatus {
  ComplaintStatus({
    required this.code,
    required this.name,
    required this.title,
    required this.department,
    required this.category,
    required this.priority,
    required this.status,
    required this.description,
    required this.state,
    required this.city,
    required this.pincode,
    required this.area,
    required this.location,
    required this.createdAt,
    required this.updatedAt,
    required this.updates,
    required this.attachments,
  });

  final String code;
  final String name;
  final String title;
  final String department;
  final String category;
  final String priority;
  final String status;
  final String description;
  final String state;
  final String city;
  final String pincode;
  final String area;
  final String location;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ComplaintTimelineUpdate> updates;
  final List<ComplaintAttachment> attachments;

  factory ComplaintStatus.fromJson(Map<String, dynamic> json) {
    final updates = (json['updates'] as List<dynamic>? ?? const <dynamic>[])
        .map(
          (item) => ComplaintTimelineUpdate.fromJson(
            Map<String, dynamic>.from(item as Map),
          ),
        )
        .toList();

    final attachments =
        (json['attachments'] as List<dynamic>? ?? const <dynamic>[])
            .map(
              (item) => ComplaintAttachment.fromJson(
                Map<String, dynamic>.from(item as Map),
              ),
            )
            .toList();

    return ComplaintStatus(
      code: asString(json['code']),
      name: asString(json['name']),
      title: asString(json['title']),
      department: asString(json['department']),
      category: asString(json['category']),
      priority: asString(json['priority']),
      status: asString(json['status']),
      description: asString(json['description']),
      state: asString(json['state']),
      city: asString(json['city']),
      pincode: asString(json['pincode']),
      area: asString(json['area']),
      location: asString(json['location']),
      createdAt: parseDate(json['created_at']),
      updatedAt: parseDate(json['updated_at']),
      updates: updates,
      attachments: attachments,
    );
  }
}

class ComplaintTimelineUpdate {
  const ComplaintTimelineUpdate({
    required this.date,
    required this.status,
    required this.description,
  });

  final String date;
  final String status;
  final String description;

  factory ComplaintTimelineUpdate.fromJson(Map<String, dynamic> json) {
    return ComplaintTimelineUpdate(
      date: asString(json['date']),
      status: asString(json['status']),
      description: asString(json['description']),
    );
  }
}

class ComplaintAttachment {
  const ComplaintAttachment({
    required this.name,
    required this.type,
    required this.size,
    required this.url,
  });

  final String name;
  final String type;
  final int size;
  final String url;

  factory ComplaintAttachment.fromJson(Map<String, dynamic> json) {
    return ComplaintAttachment(
      name: asString(json['name']),
      type: asString(json['type']),
      size: asInt(json['size']),
      url: asString(json['url']),
    );
  }
}

int asInt(dynamic value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value) ?? 0;
  }
  return 0;
}

String asString(dynamic value) {
  if (value == null) {
    return '';
  }
  return value.toString().trim();
}

DateTime? parseDate(dynamic value) {
  if (value is String && value.trim().isNotEmpty) {
    return DateTime.tryParse(value);
  }
  return null;
}

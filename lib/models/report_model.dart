enum ReportType {
  attendance,
  engagement,
  environmental,
  performance,
  resource,
  comprehensive,
}

class ReportModel {
  final int? id;
  final String reportName;
  final ReportType type;
  final int generatedBy;
  final DateTime startDate;
  final DateTime endDate;
  final String? filters; // JSON string of filters applied
  final String? data; // JSON string of report data
  final DateTime generatedAt;

  ReportModel({
    this.id,
    required this.reportName,
    required this.type,
    required this.generatedBy,
    required this.startDate,
    required this.endDate,
    this.filters,
    this.data,
    DateTime? generatedAt,
  }) : generatedAt = generatedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'reportName': reportName,
      'type': type.toString().split('.').last,
      'generatedBy': generatedBy,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'filters': filters,
      'data': data,
      'generatedAt': generatedAt.toIso8601String(),
    };
  }

  factory ReportModel.fromMap(Map<String, dynamic> map) {
    return ReportModel(
      id: map['id'],
      reportName: map['reportName'],
      type: ReportType.values.firstWhere(
        (e) => e.toString().split('.').last == map['type'],
      ),
      generatedBy: map['generatedBy'],
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      filters: map['filters'],
      data: map['data'],
      generatedAt: DateTime.parse(map['generatedAt']),
    );
  }
}

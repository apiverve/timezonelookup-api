/// Response models for the Timezone Lookup API.

/// API Response wrapper.
class TimezonelookupResponse {
  final String status;
  final dynamic error;
  final TimezonelookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TimezonelookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TimezonelookupResponse.fromJson(Map<String, dynamic> json) => TimezonelookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TimezonelookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Timezone Lookup API.

class TimezonelookupData {
  String? timezone;
  num? timezoneOffset;
  String? date;
  String? time;
  String? time24;
  String? time12;
  String? day;
  String? month;
  String? year;
  String? unix;
  bool? dst;
  String? dstStart;
  String? dstEnd;
  String? dstName;

  TimezonelookupData({
    this.timezone,
    this.timezoneOffset,
    this.date,
    this.time,
    this.time24,
    this.time12,
    this.day,
    this.month,
    this.year,
    this.unix,
    this.dst,
    this.dstStart,
    this.dstEnd,
    this.dstName,
  });

  factory TimezonelookupData.fromJson(Map<String, dynamic> json) => TimezonelookupData(
      timezone: json['timezone'],
      timezoneOffset: json['timezone_offset'],
      date: json['date'],
      time: json['time'],
      time24: json['time24'],
      time12: json['time12'],
      day: json['day'],
      month: json['month'],
      year: json['year'],
      unix: json['unix'],
      dst: json['dst'],
      dstStart: json['dst_start'],
      dstEnd: json['dst_end'],
      dstName: json['dst_name'],
    );
}

class TimezonelookupRequest {
  String city;

  TimezonelookupRequest({
    required this.city,
  });

  Map<String, dynamic> toJson() => {
      'city': city,
    };
}

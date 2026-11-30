/// Response models for the Commodity Prices API.

/// API Response wrapper.
class CommoditypricesResponse {
  final String status;
  final dynamic error;
  final CommoditypricesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CommoditypricesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CommoditypricesResponse.fromJson(Map<String, dynamic> json) => CommoditypricesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CommoditypricesData.fromJson(json['data']) : null,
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

/// Response data for the Commodity Prices API.

class CommoditypricesData {
  num? count;
  String? month;
  List<CommoditypricesDataPricesItem>? prices;

  CommoditypricesData({
    this.count,
    this.month,
    this.prices,
  });

  factory CommoditypricesData.fromJson(Map<String, dynamic> json) => CommoditypricesData(
      count: json['count'],
      month: json['month'],
      prices: (json['prices'] as List?)?.map((e) => CommoditypricesDataPricesItem.fromJson(e)).toList(),
    );
}

class CommoditypricesDataPricesItem {
  String? commodity;
  String? name;
  String? group;
  String? month;
  num? price;
  String? currency;
  String? unit;
  String? publishedUnit;
  String? previousMonth;
  num? previousPrice;
  num? change;
  num? changePercent;
  String? changeDirection;
  num? yearAgoPrice;
  num? yearOverYearPercent;
  num? high12m;
  String? high12mMonth;
  num? low12m;
  String? low12mMonth;

  CommoditypricesDataPricesItem({
    this.commodity,
    this.name,
    this.group,
    this.month,
    this.price,
    this.currency,
    this.unit,
    this.publishedUnit,
    this.previousMonth,
    this.previousPrice,
    this.change,
    this.changePercent,
    this.changeDirection,
    this.yearAgoPrice,
    this.yearOverYearPercent,
    this.high12m,
    this.high12mMonth,
    this.low12m,
    this.low12mMonth,
  });

  factory CommoditypricesDataPricesItem.fromJson(Map<String, dynamic> json) => CommoditypricesDataPricesItem(
      commodity: json['commodity'],
      name: json['name'],
      group: json['group'],
      month: json['month'],
      price: json['price'],
      currency: json['currency'],
      unit: json['unit'],
      publishedUnit: json['publishedUnit'],
      previousMonth: json['previousMonth'],
      previousPrice: json['previousPrice'],
      change: json['change'],
      changePercent: json['changePercent'],
      changeDirection: json['changeDirection'],
      yearAgoPrice: json['yearAgoPrice'],
      yearOverYearPercent: json['yearOverYearPercent'],
      high12m: json['high12m'],
      high12mMonth: json['high12mMonth'],
      low12m: json['low12m'],
      low12mMonth: json['low12mMonth'],
    );
}

class CommoditypricesRequest {
  String? commodity;
  String? group;
  String? unit;
  String? month;
  int? history;

  CommoditypricesRequest({
    this.commodity,
    this.group,
    this.unit,
    this.month,
    this.history,
  });

  Map<String, dynamic> toJson() => {
      if (commodity != null) 'commodity': commodity,
      if (group != null) 'group': group,
      if (unit != null) 'unit': unit,
      if (month != null) 'month': month,
      if (history != null) 'history': history,
    };
}

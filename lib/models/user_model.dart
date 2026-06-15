class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? avatar;
  final String? metroCardNumber;
  double balance;
  final List<String> favoriteStops;
  final NotificationSettings notifications;
  
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatar,
    this.metroCardNumber,
    this.balance = 0.0,
    this.favoriteStops = const [],
    this.notifications = const NotificationSettings(),
  });
  
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      avatar: json['avatar'],
      metroCardNumber: json['metroCardNumber'],
      balance: json['balance']?.toDouble() ?? 0.0,
      favoriteStops: List<String>.from(json['favoriteStops'] ?? []),
      notifications: NotificationSettings.fromJson(json['notifications'] ?? {}),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'metroCardNumber': metroCardNumber,
      'balance': balance,
      'favoriteStops': favoriteStops,
      'notifications': notifications.toJson(),
    };
  }
  
  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? avatar,
    double? balance,
    List<String>? favoriteStops,
    NotificationSettings? notifications,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      metroCardNumber: metroCardNumber,
      balance: balance ?? this.balance,
      favoriteStops: favoriteStops ?? this.favoriteStops,
      notifications: notifications ?? this.notifications,
    );
  }
}

class NotificationSettings {
  final bool pushEnabled;
  final bool emailEnabled;
  final bool smsEnabled;
  final bool serviceUpdates;
  final bool promotions;
  
  const NotificationSettings({
    this.pushEnabled = true,
    this.emailEnabled = true,
    this.smsEnabled = false,
    this.serviceUpdates = true,
    this.promotions = false,
  });
  
  factory NotificationSettings.fromJson(Map<String, dynamic> json) {
    return NotificationSettings(
      pushEnabled: json['pushEnabled'] ?? true,
      emailEnabled: json['emailEnabled'] ?? true,
      smsEnabled: json['smsEnabled'] ?? false,
      serviceUpdates: json['serviceUpdates'] ?? true,
      promotions: json['promotions'] ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'pushEnabled': pushEnabled,
      'emailEnabled': emailEnabled,
      'smsEnabled': smsEnabled,
      'serviceUpdates': serviceUpdates,
      'promotions': promotions,
    };
  }
}
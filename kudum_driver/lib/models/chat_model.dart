class ChatModel {
  int id;
  String message;
  String sentAt;
  bool delivered;
  // int driverId;
  // int customerId;
  bool fromDriver;
  bool sending = false;

  // Constructor
  ChatModel({
    required this.id,
    required this.message,
    required this.sentAt,
    required this.delivered,
    // required this.driverId,
    // required this.customerId,
    required this.fromDriver,
  });

  // fromJson method
  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'],
      message: json['message'],
      sentAt: json['sent_at'],
      delivered: json['seen'],
      // driverId: json['driverId'],
      // customerId: json['customerId'],
      fromDriver: json['fromDriver'],
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'message': message,
      'sentAt': sentAt,
      'seen': delivered,
      // 'driverId': driverId,
      // 'customerId': customerId,
      'fromDriver': fromDriver,
    };
  }
}

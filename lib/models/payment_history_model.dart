class PaymentHistoryModel {

  final String type;
  final double amount;
  final String method;
  final String currency;
  final String status;
  final String createdAt;

  PaymentHistoryModel({

    required this.type,
    required this.amount,
    required this.method,
    required this.currency,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {

    return {

      "type": type,
      "amount": amount,
      "method": method,
      "currency": currency,
      "status": status,
      "createdAt": createdAt,
    };
  }

  factory PaymentHistoryModel.fromJson(
    Map data,
  ) {

    return PaymentHistoryModel(

      type: data["type"],

      amount:
          data["amount"]
              .toDouble(),

      method:
          data["method"],

      currency:
          data["currency"],

      status:
          data["status"],

      createdAt:
          data["createdAt"],
    );
  }
}
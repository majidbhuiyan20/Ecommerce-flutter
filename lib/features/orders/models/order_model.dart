/// Order model
class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double shipping;
  final double tax;
  final double discount;
  final double total;
  final String status;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final ShippingAddress shippingAddress;
  final PaymentMethod paymentMethod;
  final String? trackingNumber;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.discount,
    required this.total,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
    required this.shippingAddress,
    required this.paymentMethod,
    this.trackingNumber,
  });
}

class OrderItem {
  final String productId;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;
  final String? size;
  final String? color;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    this.size,
    this.color,
  });

  double get total => price * quantity;
}

class ShippingAddress {
  final String id;
  final String fullName;
  final String phoneNumber;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final bool isDefault;

  ShippingAddress({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.addressLine1,
    this.addressLine2 = '',
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    this.isDefault = false,
  });

  String get fullAddress =>
      '$addressLine1${addressLine2.isNotEmpty ? ', $addressLine2' : ''}, $city, $state $zipCode, $country';
}

class PaymentMethod {
  final String id;
  final String type; // 'card', 'paypal', 'apple_pay', 'google_pay'
  final String name;
  final String? cardNumber; // Last 4 digits
  final String? cardType; // Visa, Mastercard, etc.
  final String? expiryDate;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.name,
    this.cardNumber,
    this.cardType,
    this.expiryDate,
    this.isDefault = false,
  });

  String get displayName {
    if (type == 'card' && cardNumber != null) {
      return '$cardType •••• $cardNumber';
    }
    return name;
  }
}

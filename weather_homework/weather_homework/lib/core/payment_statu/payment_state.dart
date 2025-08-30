abstract class PaymentStatu {
  const PaymentStatu();
}

class PaymentProcessing implements PaymentStatu {
  const PaymentProcessing();
}

class PaymentSuccess implements PaymentStatu {
  final String? page3D;
  const PaymentSuccess({this.page3D});
}

class PaymentFailed implements PaymentStatu {
  final String? failMessage;
  const PaymentFailed({required this.failMessage});
}

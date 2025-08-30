import '/domain/auth/i_auth_model.dart';
import '/domain/value_objects/email.dart';
import '/domain/value_objects/string_field.dart';

class LoginAuthModel extends IAuthModel {
  final StringField email;
  final StringField password;

  const LoginAuthModel({required this.email, required this.password});

  bool isValid() => email.isValid() && password.isValid();
}

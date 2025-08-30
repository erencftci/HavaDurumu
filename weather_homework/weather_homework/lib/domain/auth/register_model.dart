import '/domain/auth/i_auth_model.dart';
import '/domain/value_objects/email.dart';
import '/domain/value_objects/password.dart';
import '/domain/value_objects/string_field.dart';

class RegisterAuthModel extends IAuthModel {
  final Email email;
  final Password password;
  final StringField name;

  const RegisterAuthModel(
      {required this.email, required this.password, required this.name});

  bool isValid() => email.isValid() && password.isValid() && name.isValid();
}

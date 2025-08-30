abstract class FormStatu {
  const FormStatu();
}

class FormInitial extends FormStatu {
  const FormInitial();
}

class FormReady extends FormStatu {
  const FormReady();
}

class FormSubmitting extends FormStatu {
  const FormSubmitting();
}

class FormSubmitted extends FormStatu {
  const FormSubmitted();
}

class FormSubmitingFailed extends FormStatu {
  final String? failMessage;
  const FormSubmitingFailed({this.failMessage});
}

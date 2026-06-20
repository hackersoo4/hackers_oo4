import 'package:flutter/widgets.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/core/widgets/display/display.dart';

mixin AllComponentsAction<T extends StatefulWidget> on State<T> {
  late final formKey = GlobalKey<FormState>();
  final isLoading = ValueNotifier<bool>(false);

  void toggleLoading() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 3), () {
      isLoading.value = false;
    });
  }

  void onSubmit() {
    final formState = formKey.currentState;
    if (formState == null) return;

    if (formState.validate()) {
      getIt<Display>().success("Malumotlar muvaffaqiyatli to'ldirildi");
    } else {
      final firstError = _getFirstError();
      if (firstError != null) {
        getIt<Display>().error(firstError);
      }
    }
  }

  String? _getFirstError() {
    final invalidFields = formKey.currentState?.validateGranularly();
    if (invalidFields == null || invalidFields.isEmpty) return null;
    return invalidFields.first.errorText;
  }
}

import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/core/mixins/validation_mixin.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/services/deep_link/deep_link_share_service.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/widgets/common_textfield.dart';
import 'package:infodesk/core/widgets/custom_appbar.dart';
import 'package:infodesk/core/widgets/custom_button.dart';
import 'package:infodesk/core/widgets/display/display.dart';
// import 'package:infodesk/features/all_componenets/sections/section1.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/features/all_componenets/mixin/all_components_action.dart';

@RoutePage()
class AllComponentsPage extends StatefulWidget {
  final String id;
  const AllComponentsPage({super.key, @PathParam('id') required this.id});

  @override
  State<AllComponentsPage> createState() => _AllComponentsPageState();
}

class _AllComponentsPageState extends State<AllComponentsPage> with ValidationMixin, AllComponentsAction {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: "All Components Page"), //
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            children: [
              //.! Flushbar  styles ----------------------------------
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MaterialButton(
                      color: Colors.orange,
                      onPressed: () => getIt<Display>().success("Muvaffaqiyatli"),
                      child: Text("Success", style: AppTextStyle.medium12()), //
                    ),
                    MaterialButton(
                      color: Colors.red,
                      onPressed: () => getIt<Display>().error("Erorr"),
                      child: Text("Error", style: AppTextStyle.medium12()), //
                    ),
                    MaterialButton(
                      color: Colors.orange,
                      onPressed: () => getIt<Display>().warning("Warning"),
                      child: Text("Warning", style: AppTextStyle.medium12()), //
                    ),
                    MaterialButton(
                      color: Colors.blue,
                      onPressed: () => getIt<Display>().info("Information"),
                      child: Text("Info", style: AppTextStyle.medium12()), //
                    ),
                  ],
                ),
              ),

              //.! Custom Button ----------------------------------
              CustomButton(
                type: ButtonType.filled,
                isLoading: false,
                label: "Filled Button", //
                loadingType: ButtonLoadingType.dots,
                onPressed: () => context.router.push(NotInternetRoute(onRetry: () => context.router.pop())),
              ),
              CustomButton(
                type: ButtonType.outlined,
                isLoading: false,
                label: "Outlined Button", //
                loadingType: ButtonLoadingType.dots,
                onPressed: () => context.router.push(ServerErrorRoute()),
              ),
              CustomButton(
                onPressed: onSubmit,
                type: ButtonType.text,
                isLoading: false,
                label: "Text Button", //
                loadingType: ButtonLoadingType.dots,
              ),
              CustomButton(
                type: ButtonType.gradient,
                isLoading: false,
                label: "Gradient Button", //
                loadingType: ButtonLoadingType.dots,
                onPressed: () => DeepLinkShareService.shareDeepLink(
                  context: context,
                  path: 'test/42',
                  title: 'Test sahifa',
                  description: 'Bu sahifani ko\'rish uchun bosing', //
                ),
              ),

              //.!  CustomTextField --------------------------------------
              Form(
                key: formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    CommonTextField(
                      hint: 'Example text field', //
                      validator: validateName,
                    ),
                    CommonTextField(
                      hint: 'Example email field', //
                      validator: validateEmail,
                    ),
                  ],
                ), //
              ),

              //.!  Responsive Ui --------------------------------------
              // SizedBox(
              //   height: 500,
              //   child: Section1(), //
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

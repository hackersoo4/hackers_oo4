import 'package:auto_route/auto_route.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/core/mixins/validation_mixin.dart';
import 'package:infodesk/core/router/app_router.dart';
import 'package:infodesk/core/services/deep_link/deep_link_share_service.dart';
import 'package:infodesk/core/widgets/common_textfield.dart';
import 'package:infodesk/core/widgets/custom_appbar.dart';
import 'package:infodesk/core/widgets/custom_button.dart';
import 'package:infodesk/core/widgets/display/display.dart';
import 'package:flutter/material.dart';
import 'package:infodesk/core/widgets/network_image_chache.dart';
import 'package:infodesk/features/all_componenets/mixin/all_components_action.dart';
import 'package:shimmer/shimmer.dart';

// ─── Const ranglar — har build'da yangi Color yaratilmaydi ───────────────────
const _kGreenShade50 = Color(0xFFF1F8E9);
const _kGreenShade200 = Color(0xFFA5D6A7);

// ─── Const BorderRadius ───────────────────────────────────────────────────────
const _kRadius12 = BorderRadius.all(Radius.circular(12));
const _kRadius8 = BorderRadius.all(Radius.circular(8));

// ─── Const Decoration ─────────────────────────────────────────────────────────
const _kContentDecoration = BoxDecoration(
  color: _kGreenShade50,
  borderRadius: _kRadius12,
  border: Border.fromBorderSide(BorderSide(color: _kGreenShade200)),
);

const _kShimmerBox12 = BoxDecoration(
  color: Colors.white,
  borderRadius: _kRadius12,
);
const _kShimmerBox8 = BoxDecoration(
  color: Colors.white,
  borderRadius: _kRadius8,
);

@RoutePage()
class AllComponentsPage extends StatefulWidget {
  const AllComponentsPage({super.key, @PathParam('id') required this.id});

  final String id;

  @override
  State<AllComponentsPage> createState() => _AllComponentsPageState();
}

class _AllComponentsPageState extends State<AllComponentsPage>
    with ValidationMixin, AllComponentsAction {
  // AppBar bir marta yaratiladi — har build'da yangi obyekt emas
  static const _appBar = CustomAppbar(title: "All Components Page");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.router.push(const ProductsRoute()),
      ),
      appBar: _appBar,
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            children: [
              // Flushbar buttons
              const _FlushbarButtons(),

              // Custom Buttons
              CustomButton(
                type: ButtonType.filled,
                label: "Filled Button",
                loadingType: ButtonLoadingType.dots,
                onPressed: () => context.router.push(
                  NotInternetRoute(onRetry: () => context.router.pop()),
                ),
              ),
              CustomButton(
                type: ButtonType.outlined,
                label: "Outlined Button",
                loadingType: ButtonLoadingType.dots,
                onPressed: () => context.router.push(ServerErrorRoute()),
              ),
              CustomButton(
                onPressed: onSubmit,
                type: ButtonType.text,
                label: "Text Button",
                loadingType: ButtonLoadingType.dots,
              ),
              CustomButton(
                type: ButtonType.gradient,
                label: "Gradient Button",
                loadingType: ButtonLoadingType.dots,
                onPressed: () => DeepLinkShareService.shareDeepLink(
                  context: context,
                  path: 'test/42',
                  title: 'Test sahifa',
                  description: "Bu sahifani ko'rish uchun bosing",
                ),
              ),
              CustomButton(
                type: ButtonType.filled,
                label: "Biletlar testi",
                loadingType: ButtonLoadingType.dots,
                onPressed: () => context.router.push(const BiletlarRoute()),
              ),

              // TextFields
              Form(
                key: formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    CommonTextField(
                      hint: 'Example text field',
                      validator: validateName,
                    ),
                    CommonTextField(
                      hint: 'Example email field',
                      validator: validateEmail,
                    ),
                  ],
                ),
              ),

              MaterialButton(
                color: Colors.purple,
                onPressed: toggleLoading,
                child: const Text(
                  "Shimmer test",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ),

              ValueListenableBuilder<bool>(
                valueListenable: isLoading,
                builder: (context, isLoadingValue, child) {
                  return ImageItem(isLoading: isLoadingValue);
                }, //
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ImageItem extends StatelessWidget {
  const ImageItem({super.key, required this.isLoading});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: isLoading
          ? const _ShimmerCard(key: ValueKey('loading'))
          : const _ContentCard(key: ValueKey('content')),
    );
  }
}

// ─── Flushbar tugmalari alohida const widget ──────────────────────────────────

class _FlushbarButtons extends StatelessWidget {
  const _FlushbarButtons();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          MaterialButton(
            color: Colors.orange,
            onPressed: () => getIt<Display>().success("Muvaffaqiyatli"),
            child: const Text(
              "Success",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          MaterialButton(
            color: Colors.red,
            onPressed: () => getIt<Display>().error("Erorr"),
            child: const Text(
              "Error",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          MaterialButton(
            color: Colors.orange,
            onPressed: () => getIt<Display>().warning("Warning"),
            child: const Text(
              "Warning",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          MaterialButton(
            color: Colors.blue,
            onPressed: () => getIt<Display>().info("Information"),
            child: const Text(
              "Info",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── ShimmerCard ──────────────────────────────────────────────────────────────

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: DecoratedBox(decoration: _kShimmerBox12), // const
          ),
          SizedBox(height: 8),
          SizedBox(
            height: 16,
            width: 200,
            child: DecoratedBox(decoration: _kShimmerBox8), // const
          ),
          SizedBox(height: 6),
          SizedBox(
            height: 14,
            width: 140,
            child: DecoratedBox(decoration: _kShimmerBox8), // const
          ),
        ],
      ),
    );
  }
}
// compute

// ─── ContentCard ──────────────────────────────────────────────────────────────

class _ContentCard extends StatelessWidget {
  const _ContentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _kContentDecoration, // const
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NetworkImageCache(
            imgUrl: 'https://picsum.photos/400/120',
            heightH: 120,
            widthW: double.infinity,
          ),
          const SizedBox(height: 8),
          const Text(
            "Infodesk yangiliklari",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
          const Text(
            "Ma'lumot muvaffaqiyatli yuklandi ✅",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

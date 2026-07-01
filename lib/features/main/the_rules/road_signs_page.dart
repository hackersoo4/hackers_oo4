import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infodesk/core/theme/app_textstyle/app_text_style.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/features/main/the_rules/bloc/road_signs_cubit.dart';
import 'package:infodesk/features/main/the_rules/bloc/road_signs_state.dart';
import 'package:infodesk/features/main/the_rules/data/models/road_sign_models.dart';
import 'package:infodesk/features/main/the_rules/widgets/road_sign_details_dialog.dart';

class RoadSignsPage extends StatelessWidget {
  const RoadSignsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<RoadSignsCubit>()..loadRoadSigns(),
      child: const _RoadSignsView(),
    );
  }
}

class _RoadSignsView extends StatelessWidget {
  const _RoadSignsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: const Color(0xff16181D),
        elevation: 0,
        title: Text(
          'Yo\'l belgilari',
          style: AppTextStyle.semibold18(color: const Color(0xff16181D)),
        ),
        centerTitle: false,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF3F7FA), Color(0xFFE2EAF4)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildSearchBar(context),
              Expanded(
                child: BlocBuilder<RoadSignsCubit, RoadSignsState>(
                  builder: (context, state) {
                    if (state is RoadSignsLoading || state is RoadSignsInitial) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is RoadSignsError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: AppTextStyle.medium14(color: const Color(0xff475467)),
                          ),
                        ),
                      );
                    }

                    if (state is RoadSignsLoaded) {
                      if (state.filteredCategories.isEmpty) {
                        return Center(
                          child: Text(
                            'Belgi topilmadi',
                            style: AppTextStyle.medium16(color: const Color(0xff475467)),
                          ),
                        );
                      }

                      return ListView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                        children: [
                          if (state.searchQuery.isEmpty) _buildHeroCard(),
                          if (state.searchQuery.isEmpty) const SizedBox(height: 16),
                          ...state.filteredCategories.map((category) => _buildCategorySection(category)),
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: TextField(
        onChanged: (value) => context.read<RoadSignsCubit>().search(value),
        style: AppTextStyle.medium14(color: const Color(0xff16181D)),
        decoration: InputDecoration(
          hintText: 'Belgi nomi yoki toifasi bo\'yicha qidiruv...',
          hintStyle: AppTextStyle.medium14(color: const Color(0xff98A2B3)),
          prefixIcon: const Icon(Icons.search, color: Color(0xff98A2B3)),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF2E6FF2), width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E6FF2), Color(0xFF144BBA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E6FF2).withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.traffic_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Yo\'l harakati qoidalari',
                  style: AppTextStyle.semibold16(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  'Belgilarning asosiy turlari va ularning maqsadi bir joyda.',
                  style: AppTextStyle.regular14(color: Colors.white.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection(RoadSignCategory category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
          child: Text(
            category.category,
            style: AppTextStyle.semibold18(color: const Color(0xff16181D)),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: category.items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final item = category.items[index];
            return _RoadSignCard(item: item);
          },
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _RoadSignCard extends StatelessWidget {
  final RoadSignItem item;

  const _RoadSignCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E6FF2).withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          highlightColor: const Color(0xFF2E6FF2).withValues(alpha: 0.05),
          splashColor: const Color(0xFF2E6FF2).withValues(alpha: 0.1),
          onTap: () {
            showDialog(
              context: context,
              builder: (_) => RoadSignDetailsDialog(item: item),
            );
          },
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Hero(
                    tag: item.name,
                    child: Image.asset(
                      item.resolvedAssetPath,
                      fit: BoxFit.contain,
                      cacheWidth: 300, // Memory optimization
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.image_not_supported_rounded, color: Color(0xff98A2B3)),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
                decoration: const BoxDecoration(
                  color: Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                ),
                child: Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.medium12(color: const Color(0xff344054)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

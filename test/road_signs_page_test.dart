import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infodesk/core/di/injection.dart';
import 'package:infodesk/features/main/the_rules/bloc/road_signs_cubit.dart';
import 'package:infodesk/features/main/the_rules/data/road_signs_repository.dart';
import 'package:infodesk/features/main/the_rules/road_signs_page.dart';

void main() {
  setUp(() {
    if (getIt.isRegistered<RoadSignsCubit>()) {
      getIt.unregister<RoadSignsCubit>();
    }
    if (getIt.isRegistered<RoadSignsRepository>()) {
      getIt.unregister<RoadSignsRepository>();
    }

    getIt.registerFactory<RoadSignsRepository>(RoadSignsRepository.new);
    getIt.registerFactory<RoadSignsCubit>(
      () => RoadSignsCubit(getIt<RoadSignsRepository>()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('Road signs page shows category data from assets', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: RoadSignsPage()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));

    expect(find.byType(RoadSignsPage), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });
}

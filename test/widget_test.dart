import 'package:canon_track/main.dart';
import 'package:canon_track/services/local_inventory_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory storageDirectory;

  setUpAll(() async {
    storageDirectory = await Directory.systemTemp.createTemp(
      'canon_track_test',
    );
    await LocalInventoryStorage.init(storagePath: storageDirectory.path);
  });

  tearDownAll(() async {
    await Hive.close();
    await storageDirectory.delete(recursive: true);
  });

  testWidgets('CanonTrack muestra inventario inicial', (tester) async {
    await _setPhoneViewport(tester);
    await tester.pumpWidget(const CanonTrackApp());

    expect(find.text('CanonTrack'), findsOneWidget);
    expect(find.text('Control de inventario'), findsOneWidget);
    expect(find.byIcon(Icons.qr_code_scanner), findsOneWidget);
    expect(find.text('Toner Canon GPR-55 Negro'), findsOneWidget);
  });

  testWidgets('Registrar entrada actualiza stock y movimientos', (
    tester,
  ) async {
    await _setPhoneViewport(tester);
    await tester.pumpWidget(const CanonTrackApp());

    await tester.tap(find.text('Toner Canon GPR-55 Negro'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add).last);
    await tester.tap(find.byIcon(Icons.add).last);
    await tester.pump();

    await tester.tap(find.text('Registrar entrada'));
    await tester.pumpAndSettle();

    expect(find.text('15'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(find.text('+3'), findsOneWidget);
    expect(find.textContaining('Entrada'), findsOneWidget);
  });
}

Future<void> _setPhoneViewport(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 1920);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

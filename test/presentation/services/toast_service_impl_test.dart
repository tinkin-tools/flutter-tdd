import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app/core/core.dart';
import 'package:mobile_app/presentation/services/toast_service_impl.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ToastServiceImpl toastService;
  final List<MethodCall> methodCalls = [];

  group('ToastServiceImpl', () {
    setUp(() {
      toastService = ToastServiceImpl();
      methodCalls.clear();

      // Mock del MethodChannel de Fluttertoast
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('PonnamKarthik/fluttertoast'),
            (MethodCall methodCall) async {
              methodCalls.add(methodCall);
              return true;
            },
          );
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('PonnamKarthik/fluttertoast'),
            null,
          );
    });

    test('should implement ToastService', () {
      // Assert
      expect(toastService, isA<ToastService>());
    });

    group('showError', () {
      test('should call Fluttertoast.showToast with red background', () async {
        // Act
        toastService.showError('Error al procesar la solicitud');

        // Esperamos a que el platform channel se ejecute
        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        expect(methodCalls.first.method, 'showToast');

        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], 'Error al procesar la solicitud');
        expect(args['bgcolor'], 0xffd32f2f); // Colors.red.shade700
        expect(args['textcolor'], 0xffffffff); // Colors.white
        expect(args['fontSize'], 14.0);
      });

      test('should call Fluttertoast.showToast with empty message', () async {
        // Act
        toastService.showError('');

        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], '');
      });
    });

    group('showSuccess', () {
      test(
        'should call Fluttertoast.showToast with green background',
        () async {
          // Act
          toastService.showSuccess('Operación exitosa');

          await Future<void>.delayed(Duration.zero);

          // Assert
          expect(methodCalls.length, 1);
          expect(methodCalls.first.method, 'showToast');

          final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
          expect(args['msg'], 'Operación exitosa');
          expect(args['bgcolor'], 0xff388e3c); // Colors.green.shade700
          expect(args['textcolor'], 0xffffffff); // Colors.white
          expect(args['fontSize'], 14.0);
        },
      );

      test('should call Fluttertoast.showToast with empty message', () async {
        // Act
        toastService.showSuccess('');

        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], '');
      });
    });

    group('showInfo', () {
      test('should call Fluttertoast.showToast with blue background', () async {
        // Act
        toastService.showInfo('Información importante');

        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        expect(methodCalls.first.method, 'showToast');

        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], 'Información importante');
        expect(args['bgcolor'], 0xff1976d2); // Colors.blue.shade700
        expect(args['textcolor'], 0xffffffff); // Colors.white
        expect(args['fontSize'], 14.0);
      });

      test('should call Fluttertoast.showToast with empty message', () async {
        // Act
        toastService.showInfo('');

        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], '');
      });
    });

    group('showWarning', () {
      test(
        'should call Fluttertoast.showToast with orange background',
        () async {
          // Act
          toastService.showWarning('Advertencia');

          await Future<void>.delayed(Duration.zero);

          // Assert
          expect(methodCalls.length, 1);
          expect(methodCalls.first.method, 'showToast');

          final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
          expect(args['msg'], 'Advertencia');
          expect(args['bgcolor'], 0xfff57c00); // Colors.orange.shade700
          expect(args['textcolor'], 0xffffffff); // Colors.white
          expect(args['fontSize'], 14.0);
        },
      );

      test('should call Fluttertoast.showToast with empty message', () async {
        // Act
        toastService.showWarning('');

        await Future<void>.delayed(Duration.zero);

        // Assert
        expect(methodCalls.length, 1);
        final args = methodCalls.first.arguments as Map<dynamic, dynamic>;
        expect(args['msg'], '');
      });
    });
  });
}

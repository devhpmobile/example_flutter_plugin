import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:example_pluggin_devhp/example_pluggin_devhp_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelExamplePlugginDevhp platform = MethodChannelExamplePlugginDevhp();
  const MethodChannel channel = MethodChannel('example_pluggin_devhp');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getPlatformVersion', () async {
    expect(await platform.getPlatformVersion(), '42');
  });
}

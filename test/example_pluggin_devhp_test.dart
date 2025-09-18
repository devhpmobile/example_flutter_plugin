import 'package:flutter_test/flutter_test.dart';
import 'package:example_pluggin_devhp/example_pluggin_devhp.dart';
import 'package:example_pluggin_devhp/example_pluggin_devhp_platform_interface.dart';
import 'package:example_pluggin_devhp/example_pluggin_devhp_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockExamplePlugginDevhpPlatform
    with MockPlatformInterfaceMixin
    implements ExamplePlugginDevhpPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final ExamplePlugginDevhpPlatform initialPlatform = ExamplePlugginDevhpPlatform.instance;

  test('$MethodChannelExamplePlugginDevhp is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelExamplePlugginDevhp>());
  });

  test('getPlatformVersion', () async {
    ExamplePlugginDevhp examplePlugginDevhpPlugin = ExamplePlugginDevhp();
    MockExamplePlugginDevhpPlatform fakePlatform = MockExamplePlugginDevhpPlatform();
    ExamplePlugginDevhpPlatform.instance = fakePlatform;

    expect(await examplePlugginDevhpPlugin.getPlatformVersion(), '42');
  });
}

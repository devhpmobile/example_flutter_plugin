import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'example_pluggin_devhp_method_channel.dart';

abstract class ExamplePlugginDevhpPlatform extends PlatformInterface {
  /// Constructs a ExamplePlugginDevhpPlatform.
  ExamplePlugginDevhpPlatform() : super(token: _token);

  static final Object _token = Object();

  static ExamplePlugginDevhpPlatform _instance = MethodChannelExamplePlugginDevhp();

  /// The default instance of [ExamplePlugginDevhpPlatform] to use.
  ///
  /// Defaults to [MethodChannelExamplePlugginDevhp].
  static ExamplePlugginDevhpPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ExamplePlugginDevhpPlatform] when
  /// they register themselves.
  static set instance(ExamplePlugginDevhpPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}

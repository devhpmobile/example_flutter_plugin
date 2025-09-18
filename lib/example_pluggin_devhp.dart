
import 'example_pluggin_devhp_platform_interface.dart';

class ExamplePlugginDevhp {
  Future<String?> getPlatformVersion() {
    return ExamplePlugginDevhpPlatform.instance.getPlatformVersion();
  }
}

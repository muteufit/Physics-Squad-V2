import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:physics_squad/services/network.dart';

Future needUpdate() async {
  if (await DataConnectionChecker().hasConnection) {
    double version = 1.0;
    final Networking _networking = Networking();
    var versionData =
        await _networking.getData('https://api.npoint.io/96d15f3ae86d246cd4ba');

    double versionFromApi = double.parse(versionData['version']);
    return version < versionFromApi ? versionData['link'] : false;
  }
}

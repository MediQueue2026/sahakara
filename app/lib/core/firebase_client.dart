import 'package:firebase_data_connect/firebase_data_connect.dart'
    show CacheSettings;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../dataconnect_generated/sahakara.dart';

FirebaseAuth get auth => FirebaseAuth.instance;
SahakaraConnector get db {
  final connector = SahakaraConnector.instance;
  connector.dataConnect.cacheSettings ??=
      CacheSettings(maxAge: const Duration(minutes: 5));
  return connector;
}

FirebaseStorage get storage => FirebaseStorage.instance;

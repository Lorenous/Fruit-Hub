import 'dart:convert';

import 'package:fruits_hub/core/services/shared_prefs_service.dart';
import 'package:fruits_hub/features/auth/data/models/user_model.dart';
import 'package:fruits_hub/features/auth/domain/entities/user_entity.dart';

UserEntity getUser() {
  var jsonString = SharedPrefsService.getUserData();
  return UserModel.fromJson(jsonDecode(jsonString));
}

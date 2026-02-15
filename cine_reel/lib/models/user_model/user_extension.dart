import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:get/get.dart';

extension UserExtension on User {
  List<int> getUnlockedIdsList() {
    List<String> arr = (unlockedEpisodeIds ?? '').split(',');

    return arr.map((e) => int.tryParse(e) ?? 0).toList();
  }

  List<int> getSavedEpisodeIdsList() {
    List<String> arr = (savedEpisodeIds ?? '').split(',');

    return arr.map((e) => int.tryParse(e) ?? 0).toList();
  }

  List<int> getSavedDramaIdsList() {
    List<String> arr = (savedDramaIds ?? '').split(',');

    return arr.map((e) => int.tryParse(e) ?? 0).toList();
  }

  LoginType get loginTypeEnum {
    return LoginType.values.firstWhereOrNull((element) => element.value == (loginType ?? '')) ?? LoginType.email;
  }
}

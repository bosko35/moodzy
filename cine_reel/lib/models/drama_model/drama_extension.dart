import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/user_model/user_extension.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:get/get.dart';

extension Extra on Drama {
  bool get isSaved => SessionManager.shared.getUser()?.getSavedDramaIdsList().contains(id ?? 0) ?? false;

  String get categoriesString {
    List<int> ids = (categoryIds?.split(',') ?? []).map((e) => int.tryParse(e) ?? 0).toList();
    List<DramaCategory> categories = SessionManager.shared.getSettings()?.categories ?? [];
    List<DramaCategory> selectedCategories = categories
        .where((c) => ids.contains(c.id))
        .toList()
        .sublist(0, Limits.countOfCategoryTitleShouldBeShownInDramaCard);
    return selectedCategories.map((e) => removeEmojis(e.title?.tr ?? '')).join(' • ');
  }

  void saveToggle() {
    var user = SessionManager.shared.getUser();
    var newIds = (user?.getSavedDramaIdsList() ?? []);
    if (isSaved) {
      newIds.removeWhere((element) => element == id);
    } else {
      newIds.add(id ?? 0);
    }
    user?.savedDramaIds = newIds.join(',');
    SessionManager.shared.setUser(user);
  }

  String removeEmojis(String text) {
    final regex = RegExp(
      r'[\u{1F600}-\u{1F64F}' // Emoticons
      r'\u{1F300}-\u{1F5FF}' // Symbols & pictographs
      r'\u{1F680}-\u{1F6FF}' // Transport & map symbols
      r'\u{1F700}-\u{1F77F}' // Alchemical symbols
      r'\u{1F780}-\u{1F7FF}' // Geometric Shapes Extended
      r'\u{1F800}-\u{1F8FF}' // Supplemental Arrows-C
      r'\u{1F900}-\u{1F9FF}' // Supplemental Symbols and Pictographs
      r'\u{1FA00}-\u{1FA6F}' // Chess symbols, etc.
      r'\u{1FA70}-\u{1FAFF}' // Symbols and Pictographs Extended-A
      r'\u{2600}-\u{26FF}' // Misc symbols
      r'\u{2700}-\u{27BF}' // Dingbats
      r'\u{FE00}-\u{FE0F}' // Variation Selectors
      r'\u{1F1E6}-\u{1F1FF}]', // Flags
      unicode: true,
    );
    return text.replaceAll(regex, '').trim();
  }
}

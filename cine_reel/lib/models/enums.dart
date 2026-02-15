enum LoginType {
  google('GOOGLE'),
  apple("APPLE"),
  email("EMAIL");

  const LoginType(this.value);

  final String value;
}

enum DeviceType {
  iOS('iOS'),
  android("Android");

  const DeviceType(this.value);

  final String value;
}

enum ReelPageType {
  dashboard,
  watchAll,
  saved,
  continueWatching,
  sideListSheet,
  share,
  dramaScreen;

  String withId() {
    switch (this) {
      case ReelPageType.dashboard:
        return 'dashboard';
      case ReelPageType.dramaScreen:
        return 'dramaScreen';
      case ReelPageType.watchAll:
        return 'watchAll';
      case ReelPageType.sideListSheet:
        return 'sideListSheet';
      case ReelPageType.saved:
        return 'saved';
      case ReelPageType.share:
        return 'share';
      case ReelPageType.continueWatching:
        return 'continueWatching';
    }
  }

  bool get shouldShowBackButton {
    if (this case (ReelPageType.dramaScreen)) {
      return false;
    }
    return true;
  }

  bool get shouldShowComment {
    if (this case (ReelPageType.dramaScreen)) {
      return false;
    }
    return true;
  }
}

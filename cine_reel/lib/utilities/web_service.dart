import 'const_res.dart';

class WebService {
  static const String fetchSettings = "${apiURL}fetchSettings";

  static var user = _User();
  static var drama = _Drama();
  static var episode = _Episode();
}

class _User {
  String register = "${apiURL}user/register";
  String edit = "${apiURL}user/edit";
  String logout = "${apiURL}user/logout";
  String deleteAccount = "${apiURL}user/deleteAccount";
  String fetchProfileDetail = "${apiURL}user/fetchProfileDetail";
  String addCoinsToWallet = "${apiURL}user/addCoinsToWallet";
  String buyCoins = "${apiURL}user/buyCoins";
}

class _Drama {
  String fetchHomePageData = "${apiURL}drama/fetchHomePageData";
  String fetchSearchPage = "${apiURL}drama/fetchSearchPage";
  String searchDrama = "${apiURL}drama/searchDrama";
  String fetchDramaDetail = "${apiURL}drama/fetchDramaDetail";
  String fetchDramaByCategoryId = "${apiURL}drama/fetchDramaByCategoryId";
  String fetchSavedDrama = "${apiURL}drama/fetchSavedDrama";
  String fetchDramaByEpisodeId = "${apiURL}drama/fetchDramaByEpisodeId";
}

class _Episode {
  String likeDislikeEpisode = "${apiURL}episode/likeDislikeEpisode";
  String unlockEpisodeWithCoin = "${apiURL}episode/unlockEpisodeWithCoin";
  String fetchUnlockedEpisodes = "${apiURL}episode/fetchUnlockedEpisodes";
  String fetchSavedEpisodes = "${apiURL}episode/fetchSavedEpisodes";
  String fetchEpisodesByIds = "${apiURL}episode/fetchEpisodesByIds";
  String submitEpisodeReport = "${apiURL}episode/submitEpisodeReport";
  String fetchDramaEpisodes = "${apiURL}episode/fetchDramaEpisodes";
  String fetchPreviewEpisodes = "${apiURL}episode/fetchPreviewEpisodes";
}

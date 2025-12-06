import 'package:xtream_code_client/xtream_code_client.dart';
// ignore: implementation_imports
import 'package:xtream_code_client/src/http/http_client_factory.dart'
    if (dart.library.js_interop) 'package:xtream_code_client/src/http/http_client_factory_web.dart'
    as http_factory;

String createBaseUrl(String url, String username, String password) {
  final uri = '$url/player_api.php?username=$username&password=$password';

  return uri;
}

String createStreamUrl(String url, String username, String password) {
  final uri = '$url/$username/$password';

  return uri;
}

String createMovieUrl(String url, String username, String password) {
  final uri = '$url/movie/$username/$password';

  return uri;
}

String createSeriesUrl(String url, String username, String password) {
  final uri = '$url/series/$username/$password';

  return uri;
}

XtreamCodeClient createClient(String url, String username, String password) {
  return XtreamCodeClient(
    createBaseUrl(url, username, password),
    createStreamUrl(url, username, password),
    createMovieUrl(url, username, password),
    createSeriesUrl(url, username, password),
    http_factory.httpClient(),
  );
}

XTremeCodeVodItem mockVod(int id) => XTremeCodeVodItem(
  streamId: id,
  num: 2,
  name: 'name',
  title: 'title',
  year: null,
  streamType: null,
  streamIcon: null,
  rating: null,
  rating5based: null,
  added: null,
  categoryId: null,
  categoryIds: null,
  containerExtension: null,
  customSid: null,
  directSource: null,
);

mockSeries(int id) => XTremeCodeSeriesItem(
  num: null,
  name: null,
  title: null,
  year: null,
  streamType: null,
  seriesId: id,
  cover: null,
  plot: null,
  cast: null,
  director: null,
  genre: null,
  releaseDate: null,
  lastModified: null,
  rating: null,
  rating5based: null,
  backdropPath: null,
  youtubeTrailer: null,
  episodeRunTime: null,
  categoryId: null,
  categoryIds: null,
);

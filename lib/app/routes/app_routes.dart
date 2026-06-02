part of 'app_pages.dart';

/// Uygulamadaki tüm route adlarını barındırır.
abstract class Routes {
  static const home = Paths.home;
  static const providerList = Paths.providerList;
  static const providerFilter = Paths.providerFilter;
  static const providerDetail = Paths.providerDetail;
  static const profile = Paths.profile;
}

abstract class Paths {
  static const home = '/';
  static const providerList = '/providers';
  static const providerFilter = '/providers/filter';
  static const providerDetail = '/providers/detail';
  static const profile = '/profile';
}

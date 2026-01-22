part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const HOME = _Paths.HOME;
  static const NOTE = _Paths.NOTE;
  static const SETTING = _Paths.SETTING;
}

abstract class _Paths {
  _Paths._();

  static const HOME = '/';
  static const NOTE = '/note';
  static const SETTING = '/setting';
}



import 'package:logger/logger.dart';

class AppLogger {

  AppLogger._internal();

  static final Logger _instance = Logger();

  static Logger get instance => _instance;
}

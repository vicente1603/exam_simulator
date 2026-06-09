import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import 'package:exam_simulator/src/core/logging/logger_service.dart';
import 'package:exam_simulator/src/core/logging/logger_service_impl.dart';

final loggerProvider = Provider<LoggerService>((ref) {
  return LoggerServiceImpl(Logger());
});

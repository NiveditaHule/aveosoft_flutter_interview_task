//DONT_GENERATE_TEST_FILE

import 'dart:developer';

import 'package:args/args.dart';
import 'package:mock_server/src/mock_server.dart';

const port = 'port';

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption(port, abbr: 'p', help: 'port to run on', valueHelp: '8082');

  final args = List<String>.from(arguments);
  if (args.isEmpty) {
    args.add('-p 8082');
  }

  final argResults = parser.parse(args);

  try {
    final setPort = int.parse(argResults[port]);
    await MockServer(port: setPort).start();
  } catch (error) {
    log('Error starting mock server: ${error.toString()}');
  }
}

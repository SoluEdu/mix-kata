import 'package:mix_kata/domain/mix_kata_model.dart';

abstract class MixKataRepository {
  Future<List<MixKataModel>> getMixKataRepository();
}

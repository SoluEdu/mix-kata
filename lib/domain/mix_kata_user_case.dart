import 'package:mix_kata/domain/mix_kata_model.dart';
import 'package:mix_kata/domain/mix_kata_repository.dart';

class GetRandomMixKataUseCase {
  final MixKataRepository repository;

  GetRandomMixKataUseCase(this.repository);

  Future<MixKataModel> call() async {
    final MixKata = await repository.getMixKataRepository();
    MixKata.shuffle();
    return MixKata.first;
  }
}

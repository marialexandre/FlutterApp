import 'package:flutter_test/flutter_test.dart';

late Map<String, List<double>> alunos;

void main() {

  setUp(() {
    alunos = {
      'Maria': [8.0, 9.0],
      'Carla': [8.0, 9.0],
      'Elena': [9.0, 8.0],
      'Luiza': [8.0, 9.0],
    };
  });

  test('Adicionar elemento', () {
    alunos.putIfAbsent('Bruna', () => [7.0, 7.0]);
    expect(alunos.containsKey('Bruna'), isTrue);
  });

  test('Adicionar outro dicionário', () {
    alunos.addAll({
      'Bruna': [7.0, 7.0],
    });
    expect(alunos.containsKey('Bruna'), isTrue);
  });

  test('Remover elemento', () {
    alunos.remove('Luiza');
    expect(alunos.containsKey('Luiza'), isFalse);
  });

  test('Atualizar elemento', () {
    alunos.update('Carla', (value) => [9.0, 8.0]);
    expect(alunos['Carla'], [9.0, 8.0]);

    alunos['Carla'] = [8.0, 9.0];
    expect(alunos['Carla'], [8.0, 9.0]);
  });

  test('Testar percorrer dicionário', () {
    expect(alunos.keys, ['Maria', 'Carla', 'Elena', 'Luiza']);
    expect(alunos.values, [
      [8.0, 9.0],
      [8.0, 9.0],
      [9.0, 8.0],
      [8.0, 9.0],
    ]);

    double soma = 0;

    alunos.forEach((key, value) {
      for (double nota in value) {
        soma += nota;
      }
    });

    expect(soma, 68.0);
  });

  test('Calcular médias', () {
    Map<String, double> medias = {};

    alunos.forEach((key, value) {
      double soma = 0;

      for (double nota in value) {
        soma += nota;
      }

      medias[key] = soma / value.length;
    });

    expect(medias, {
      'Maria': 8.5,
      'Carla': 8.5,
      'Elena': 8.5,
      'Luiza': 8.5
    });
  });
}
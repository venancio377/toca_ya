// AYUDA DE PRUEBAS · reloj falso que se mueve a mano
import 'package:toca_ya/dominio/reloj.dart';

class RelojFalso implements Reloj {
  RelojFalso(this._ahora);
  DateTime _ahora;

  @override
  DateTime ahora() => _ahora;

  void avanzar(Duration d) => _ahora = _ahora.add(d);
}

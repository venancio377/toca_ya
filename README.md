# Toca Ya

App de recordatorios de medicinas y hábitos con un semáforo que te dice si todavía falta, ya toca o vas atrasado.

**Autor:** Jonathan Venancio Aguilar Hernandez  
**Materia:** Desarrollo Móvil Integral · UTNG  
**Basado en:** Manual paso a paso con TDD del Prof. Anastacio Rodríguez García

## Descripción

Agregas un recordatorio con su nombre y cada cuántas horas toca. La app muestra un semáforo (🟢 falta tiempo, 🟡 ya toca, 🔴 atrasado), cuánto falta para la siguiente toma, la racha de días completos y avisa si intentas tomarla antes de tiempo o si ya llegaste al límite del día. Para poder probar todo esto sin esperar horas, la app no usa `DateTime.now()` directo: le pregunta la hora a un `Reloj`, y en las pruebas uso un reloj falso que avanza a mano. Los datos viven en memoria mientras la app está abierta.

## Estructura del proyecto

```text
toca_ya/
├── lib/
│   ├── main.dart                         # PUNTO DE ENTRADA (refresca cada minuto)
│   ├── dominio/                          # LÓGICA DE NEGOCIO (sin pantalla)
│   │   ├── reloj.dart                    # Reloj real y la interfaz para el falso
│   │   ├── modelos.dart                  # MODELO: Recordatorio
│   │   ├── horarios.dart                 # Ronda 1: próxima toma
│   │   ├── estado.dart                   # Ronda 2: semáforo
│   │   ├── registro.dart                 # Ronda 3: registrar toma, límite diario
│   │   ├── textos.dart                   # Ronda 4: "Falta 2 h 30 min"
│   │   └── racha.dart                    # Ronda 5: racha de días
│   └── presentacion/
│       ├── toca_ya_viewmodel.dart        # Ronda 6: VIEWMODEL
│       └── pantalla_toca_ya.dart         # Ronda 6: PANTALLA (UI)
├── test/                                 # una prueba por ronda + reloj falso
├── capturas/
└── pubspec.yaml
```

Cada archivo trae un letrero en comentarios (`LÓGICA DE NEGOCIO · RONDA n`, `MODELO`, `VIEWMODEL`, `PANTALLA (UI)`, `PUNTO DE ENTRADA`) para encontrar rápido qué hace cada parte. En esta app no hay un API externo: lo que hace ese papel es la carpeta `lib/dominio`, que tiene toda la lógica sin pantalla.

## Cómo correrlo

Tienes que tener Flutter instalado. Dentro de la carpeta del proyecto:

```bash
flutter create --platforms=android .
flutter pub get
flutter test
flutter run
```

## Capturas de la app funcionando

Capturas tomadas en el celular con la app corriendo:

<img src="capturas/app/app_1.jpg" alt="Recordatorio con el semáforo" width="240">
<img src="capturas/app/app_2.jpg" alt="Pantalla inicial sin recordatorios" width="240">

## Pruebas con TDD, ronda por ronda

En cada ronda primero escribí la prueba y la corrí sin el código (rojo, porque todavía no existe). Después metí el código de la ronda y la volví a correr (verde).

### Ronda 1. Próxima toma

**Código:** `lib/dominio/horarios.dart` (`proximaToma`).

**Pruebas:** sin tomas previas no hay próxima, sumar el intervalo y cruzar la medianoche.

```bash
flutter test test/horarios_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 1 en rojo](capturas/fases/fase_01_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 1 en verde](capturas/fases/fase_01_verde.png)

### Ronda 2. Semáforo de la toma

**Código:** `lib/dominio/estado.dart` (`estadoDe`).

**Pruebas:** falta tiempo, ya toca, la tolerancia de 30 minutos y atrasado.

```bash
flutter test test/estado_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 2 en rojo](capturas/fases/fase_02_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 2 en verde](capturas/fases/fase_02_verde.png)

### Ronda 3. Registrar una toma

**Código:** `lib/dominio/registro.dart` (`evaluarRegistro`).

**Pruebas:** que cuente solo las tomas del día, avise si es muy pronto y bloquee al llegar al límite diario.

```bash
flutter test test/registro_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 3 en rojo](capturas/fases/fase_03_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 3 en verde](capturas/fases/fase_03_verde.png)

### Ronda 4. Textos de cuánto falta

**Código:** `lib/dominio/textos.dart` (`textoRestante`).

**Pruebas:** horas y minutos, solo minutos, "¡Ya toca!", "Atrasado por…" y cruzar la medianoche.

```bash
flutter test test/textos_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 4 en rojo](capturas/fases/fase_04_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 4 en verde](capturas/fases/fase_04_verde.png)

### Ronda 5. Racha de días

**Código:** `lib/dominio/racha.dart` (`racha`).

**Pruebas:** días completos seguidos, que hoy incompleto no rompa la racha y cruzar el cambio de mes.

```bash
flutter test test/racha_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 5 en rojo](capturas/fases/fase_05_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 5 en verde](capturas/fases/fase_05_verde.png)

### Ronda 6. Pantalla y ViewModel

**Código:** `lib/presentacion/toca_ya_viewmodel.dart` y `pantalla_toca_ya.dart`.

**Pruebas:** mensaje vacío, semáforo en amarillo, verde al tomarla, rojo al avanzar el reloj falso, aviso de toma temprana y límite diario.

```bash
flutter test test/pantalla_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 6 en rojo](capturas/fases/fase_06_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 6 en verde](capturas/fases/fase_06_verde.png)

### Suite completa en verde

```bash
flutter test
```

![Suite completa](capturas/flutter_test_final.png)

![Suite completa en verde](capturas/fases/fase_final_verde.png)

## Nota

El reloj falso (`test/ayudas.dart`) es lo que deja probar el paso del tiempo sin esperar. En la app real se usa `RelojReal` y un `Timer` en `main.dart` que refresca la pantalla cada minuto.

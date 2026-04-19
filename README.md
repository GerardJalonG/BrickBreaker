# Brick Breaker

Proyecto de juego arcade tipo rompe-ladrillos desarrollado con **SwiftUI** en **Xcode**.

## 1. Descripcion del proyecto
Brick Breaker es un juego donde el jugador controla una pala para rebotar una pelota y romper ladrillos.

Objetivo principal:
- Destruir todos los ladrillos del nivel.
- Evitar que la pelota caiga por la parte inferior de la pantalla.
- Avanzar niveles y aumentar la puntuacion.

El juego incluye dos dificultades (`Easy` y `Hard`), musica de fondo y efectos de sonido.

## 2. Mecanica del juego

### Interaccion del usuario
- En el menu inicial se elige dificultad (`Easy` o `Hard`).
- Se pulsa `Start Game` para comenzar.
- En partida, la pala se mueve horizontalmente con gesto de arrastre (`DragGesture`).
- Al inicio de cada ronda, se toca la pantalla para lanzar la pelota.

### Progresion de niveles
- Cuando no quedan ladrillos, el nivel aumenta en `+1`.
- Se vuelve a generar una nueva distribucion de ladrillos.
- La velocidad de la pelota aumenta en cada nivel (`speedIncreasePerLevel`).
- La progresion no tiene nivel maximo definido.

### Sistema de puntuacion
- Se suman puntos por cada ladrillo destruido.
- `Easy`: 10 puntos por ladrillo.
- `Hard`: 20 puntos por ladrillo.

### Fin de juego
- Si la pelota cae por abajo, se pierde una vida.
- Si quedan vidas, se reinicia la ronda.
- Si las vidas llegan a `0`, se activa estado `Game Over`.

## 3. Estructura del codigo
El proyecto sigue una organizacion cercana a **MVVM**:

```text
BrickBreak/
  BrickBreakApp.swift
  Info.plist
  Constants/
    GameConstants.swift
  Models/
    Sprite.swift
    Ball.swift
    Paddle.swift
    Brick.swift
    GameState.swift
    GameDifficulty.swift
  ViewModel/
    GameViewModel.swift
  Views/
    ContentView.swift
    WelcomeView.swift
    GameView.swift
    BrickView.swift
  Music/
    MusicViewModel.swift
    SoundEffectViewModel.swift
  Sounds/
    menu_sound.mp3
    game_sound.mp3
    break_brick_sound.wav
    game_over_sound.wav
  Assets.xcassets/
    ... recursos graficos e iconos
```

## 4. Descripcion de componentes principales

### App
- `BrickBreakApp.swift`: punto de entrada. Inyecta `GameViewModel` como `EnvironmentObject`.

### ViewModel
- `GameViewModel.swift`: logica principal del juego.
  - Bucle de juego con `CADisplayLink`.
  - Movimiento de pelota.
  - Colisiones (paredes, pala, ladrillos).
  - Sistema de niveles, vidas y puntuacion.
  - Reinicio de ronda y reinicio de partida.

### Models
- `Sprite.swift`: clase base con geometria y deteccion de colisiones.
- `Ball.swift`: direccion y rebotes de la pelota.
- `Paddle.swift`: control de pala y rebote segun zona de impacto.
- `Brick.swift`: estado del ladrillo (normal / rompiendose).
- `GameState.swift`: estado de partida (`score`, `lives`, `level`, `isGameOver`).
- `GameDifficulty.swift`: parametros por dificultad (vidas, velocidad, puntos).

### Views
- `ContentView.swift`: navegacion entre menu y juego.
- `WelcomeView.swift`: pantalla inicial con selector de dificultad.
- `GameView.swift`: interfaz de partida, HUD, gestos y popup de `Game Over`.
- `BrickView.swift`: representacion visual de ladrillos.

### Sonido
- `MusicViewModel.swift`: musica en bucle para menu y partida.
- `SoundEffectViewModel.swift`: efectos de sonido (`break_brick_sound`, `game_over_sound`).

### Constantes
- `GameConstants.swift`: valores de diseno y gameplay (dimensiones, espaciados, opacidades, etc.).

## 5. Flujo de ejecucion
1. El usuario entra en `WelcomeView`.
2. Selecciona dificultad y pulsa `Start Game`.
3. Se reinicia estado de partida segun dificultad.
4. Comienza el bucle de juego y, tras tocar pantalla, se lanza la pelota.
5. Se actualiza continuamente:
   - posicion de pelota
   - colisiones
   - puntuacion
   - vidas
   - cambio de nivel
6. Si vidas = 0, aparece `Game Over` con opciones de reinicio o volver al menu.

## 6. Requisitos tecnicos
- Xcode (version reciente compatible con SwiftUI).
- iOS Simulator o dispositivo iOS.
- Swift + SwiftUI.

## 7. Videotour
Enlace al videotour del proyecto:

- [Videotour Brick Breaker](https://youtu.be/KUqvJRTJM0k)

## 8. Autor
- Dean Martin Garcia
- Gerard Jalón Garcia


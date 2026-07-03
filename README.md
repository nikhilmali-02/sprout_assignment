# PlayLab

A mini learning app for children ages 3–5, built with Flutter. Two short, self-contained activities designed around fast feedback loops and simple, single-action interactions suited to preschool attention spans.

## Activities

### Pop the Color Bubbles
The child hears/sees a target color and taps the matching bubble among several floating on screen. Every 5 correct taps earns a small reward. Wrong taps give gentle feedback and don't interrupt the flow.

### Find 3 Flowers
A camera-based challenge where the child photographs real objects. Each photo is analyzed with Google ML Kit's image labeling — if the detected label matches an accepted set (flower, plant, petal, flora) above a confidence threshold, it counts toward a target of 3.

## Tech Stack

- Flutter
- Cubit (flutter_bloc) for state management
- `camera` package for live camera preview and capture
- `google_mlkit_image_labeling` for on-device object recognition
- `audioplayers` for sound feedback

## Architecture Notes

Each activity is a self-contained feature module (`features/bubble`, `features/camera`) with its own Cubit, state, and screen — no shared state between activities. State transitions follow a strict emit-only pattern: UI never mutates state directly, only dispatches actions to the Cubit.

## Known Limitations

- Camera controller is currently exposed as a public property on `CameraChallengeCubit` rather than fully encapsulated — a cleaner approach would inject the controller or expose it through state.
- No persistence — scores and progress reset on app restart.
- Built and tested on Android; iOS camera permissions not yet verified.

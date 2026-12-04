# Demo-iOS-SwiftUI
SwiftUI demos

## Other demos/snippets

**SwiftUI doesn't run a single loop that repeatedly builds the entire UI.** It uses a dependency-tracking and invalidation system to determine which parts of the view hierarchy need updating. There isn't a built-in visual animation of the complete rendering cycle.

## **1. Log whenever a View's body is evaluated**

SwiftUI has a debugging facility called `Self._printChanges()`.

For example:

```
struct CounterView: View {
    @State private var count = 0

    var body: some View {
        let _ = Self._printChanges()

        VStack {
            Text("Count: \(count)")

            Button("Increment") {
                count += 1
            }
        }
    }
}
```

Run this and watch Xcode's console.

You'll see messages indicating that SwiftUI evaluated `CounterView.body`, along with information about why it was reevaluated.

You can also use:

```
let _ = Self._logChanges()
```

These are debugging-oriented APIs (underscored, so don't use them in production code).

This is probably the closest thing to putting a logging statement inside SwiftUI's UI-building process.

## **2. Use Xcode Instruments for a visual representation**

Best visual tool

Apple provides a dedicated **SwiftUI instrument** in Instruments.

To use it:

1. In Xcode, choose **Product → Profile** (or press Command-I).
2. Select the SwiftUI profiling template.
3. Start recording.
4. Interact with your application: tap buttons, change state, navigate, etc.
5. Stop recording and inspect the SwiftUI timeline.

[Xcode - Apple Developer](https://images.openai.com/static-rsc-4/7BHf0FB-gF1oyoskp2zF4ds5o_7vnF98Mz7d0fEI4PtV-REhGT3PMgYtSkUldzEUiDroFQXoZdoPnOTB30qfisjyERyHOS_tu1XR_C4GV1sKsMdj0NWkPttWoYVLCaGkK9_BWMceE--9tcxxPA0o8pRwITDXaGjtRFhiVRZSfGU?purpose=inline)

The timeline includes:

- **Update Groups:** Shows periods when SwiftUI is processing UI updates.
- **View Body Updates:** Shows evaluations of individual view bodies.
- **Platform View Updates:** Shows updates involving UIKit or AppKit views.
- **Other Updates:** Shows other SwiftUI rendering-related work.

You can also inspect a cause-and-effect graph showing which state changes or observable properties caused particular views to update.

This is especially useful for demonstrating that changing one piece of state doesn't necessarily cause the entire view hierarchy to be rebuilt.&#x20;

## **3. Add logging to individual views**

For teaching purposes, I'd actually add a simple logging helper:

```
extension View {
    func trace(_ name: String) -> some View {
        print("Evaluating: \(name)")
        return self
    }
}
```

Then use it like this:

```
struct ContentView: View {
    @State private var counter = 0

    var body: some View {
        VStack {
            Text("Hello")
                .trace("Hello Text")

            Text("Counter: \(counter)")
                .trace("Counter Text")

            Button("Increment") {
                counter += 1
            }
            .trace("Increment Button")
        }
        .trace("VStack")
    }
}
```

This gives you a rough trace of when SwiftUI constructs the view descriptions.

One caveat: this logs when the modifier is evaluated, not when SwiftUI actually renders the corresponding pixels. Those are different operations.

## **4. What I'd demonstrate in your course**

I'd combine all three techniques in a short experiment:

1. Create a parent view with two child views.
2. Give each child its own `@State`.
3. Add `_printChanges()` to all three views.
4. Add a button that changes only one child's state.
5. Observe which views get reevaluated.
6. Repeat using Instruments to see the update relationships graphically.

For example, the expected conceptual behavior:

```
**Initial view hierarchy**

  |             **ParentView**       |
  |                                  |
  |  | **Child A** |   | **Child B** |
  |  |   State A   |   |   State B   |

**Change State A**

  |             **ParentView**       |
  |                                  |
  |  | **Child A** |   | **Child B** |
  |  | Reevaluated |   |   State B   | <-- B is unaffected
```

Conceptual illustration; actual invalidation behavior depends on dependencies and view structure.

**One important distinction to leave students with:** SwiftUI reevaluating `body`, SwiftUI updating its internal view representation, and the operating system rendering pixels are three different things.

Apple's [WWDC23 talk, Demystify SwiftUI performance](https://developer.apple.com/videos/play/wwdc2023/10160/), is particularly good background for this demonstration.

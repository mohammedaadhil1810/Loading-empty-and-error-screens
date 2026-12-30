# Lesson 19: Loading, empty and error screens

## What I built
- Three reusable widgets: `LoadingView`, `EmptyView` and `ErrorView`, in `lib/widgets/state_widgets.dart`.
- `AsyncBody<T>`, a wrapper that picks the right state (loading, error, empty or data) from a Future, and has a working Retry button.
- Two screens that use it: Notes (fails on the first try, so Retry can be tested) and Contacts (returns an empty list, so the empty state shows).
- The fake repository returns made-up data only.

## What I learned
(Rewrite this section in your own words before submitting.)
- Keeping loading, error and empty as separate widgets makes each screen easier to read.
- Disabling the Retry button while retrying stops repeated taps.
- Long titles and Tamil text need to wrap, not overflow.

## How to run
flutter pub get
flutter run

## Proof
See the `screenshots/` folder and `SCREENSHOTS_TO_TAKE.md`.

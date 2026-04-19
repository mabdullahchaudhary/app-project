# Performance & Architecture Audit Report

## 1. Executive Summary

The app is functionally complete for a prototype, but the current implementation is not optimized for 120 FPS mobile performance in 2026. The biggest issues are heavy UI effects, wide-scoped `setState` rebuilds, modal-local controller leaks, and repeated animated list entries.

Key risk areas:

- Glassmorphism and blurred overlays used per screen (`BackdropFilter`, `ClipRRect`, `Opacity`) without repaint isolation.
- Full-screen state updates in chat, feed, and search screens causing large rebuild scopes.
- Local `TextEditingController` instances created inside dialog builders are never disposed.
- Nested scrolling and multiple `ListView.builder` use without `itemExtent` or `prototypeItem`.
- High animation density from `flutter_animate` on list items and decorative UI elements.

## 2. Critical Bottlenecks (High Priority)

### `lib/features/chat/presentation/screens/chat_arena_screen.dart`

- `line 25-26`: `ScrollController` and `_msgController` are created but not disposed. This is a memory leak on every open/close of the chat screen.
- `line 57`, `line 67`, `line 152`, `line 542`, `line 724`, `line 742`: `setState` is used for message toggles, ghost mode, reply state, and list updates. The entire chat tree rebuilds on each message send / toggle, which is very expensive with `ListView.builder` and rich item rendering.
- `line 94`: `TextEditingController codeController` is instantiated inside `_showCodeEditorDialog()` and never disposed.
- `line 190`: `BackdropFilter` inside `showModalBottomSheet` is heavy and can trigger repeated layer repaint during sheet animation.
- `line 295`: `ListView.builder` has no `itemExtent` / `prototypeItem`, causing full layout work for every chat item on scroll.
- `line 717-780`: `AnimatedContainer`+`flutter_animate` and repeated shadows in the bottom bar are likely overdraw heavy.

### `lib/features/chat/presentation/screens/home_channels_screen.dart`

- `line 51-62`: `TextEditingController` and listener update `filteredChannels` with `setState` for every keystroke. The full page rebuilds, impacting performance for a search field inside a list screen.
- `line 236` and `line 340`: `ListView.builder` in a `SingleChildScrollView` and nested builder layout is a bad scroll hierarchy for high frame budgets. Neither list uses `itemExtent`.
- `line 117-118`, `line 193-194`: repeated `BoxShadow` constructors in card decorations increase paint cost.

### `lib/features/chat/presentation/screens/dms_screen.dart`

- `line 65-76`: search filtering uses `setState` for each character and rebuilds the entire DMs screen.
- `line 85`: `_searchController.dispose()` is good, but the screen still rebuilds on every keystroke.
- `line 94`: `BackdropFilter` in profile modal sheet has the same repaint risk as chat arena.
- `line 357`: `ListView.builder` lacks efficient fixed-height optimization.

### `lib/features/chat/presentation/screens/dev_feed_screen.dart`

- `line 112`: `setState` toggling likes mutates the whole feed screen and any open comment sheet.
- `line 120`: `commentCtrl` is created inside `_showCommentsSheet()` and never disposed.
- `line 132`: `BackdropFilter` on the comments modal is heavy.
- `line 284`: `textCtrl` and `codeCtrl` in `_showPostSheet()` are created in a modal builder and are not disposed.
- `line 467`: `ListView.builder` for posts has no `itemExtent` or `prototypeItem`.
- `line 499-500` and `line 566`: repeated heavy `BoxShadow` and deletion state mutations inside list item builders.

### `lib/features/chat/presentation/widgets/new_chat_bottom_sheet.dart`

- `line 49`: bottom sheet uses `BackdropFilter` over a large area.
- `line 123`: `ListView.builder` in the sheet has no `itemExtent`.
- `line 136`: `withOpacity(0.1)` paint on circles is minor but repeated in list items.
- `line 228-238`: `setState` + `AnimatedContainer` for mode switch triggers repaint and layout animation over the sheet.

### `lib/features/chat/presentation/screens/team_report_screen.dart`

- `line 58-60`: `TextEditingController` instances are built inside `_showUpdateSheet()` and never disposed.
- `line 68`: `BackdropFilter` inside the modal is heavy.
- `line 194`: `ListView.builder` for report cards has no list-item height hint.

### `lib/features/chat/presentation/screens/call_screen.dart`

- `line 44`: `Opacity` on a full call card stack is expensive when used in animated overlays.
- `line 120-138`: `flutter_animate` with `controller.repeat()` on circle animations can keep GPU work active continuously.
- `line 171-173`: `ClipRRect` + `BackdropFilter` around bottom controls is a repaint hotspot.
- `line 138` and `line 214`: heavy `BoxShadow` layers on large circles and call action buttons.

### `lib/features/chat/presentation/screens/main_layout.dart`

- `line 53-65`: global bottom nav uses `BackdropFilter` and `BoxShadow` on every frame with `Animated` entry.
- `line 89`: `_currentIndex` state changes rebuild the whole `IndexedStack` and every retained child.

## 3. Deprecated/Legacy Implementations

### 2026 modern standards versus current code

- The codebase still uses wide `flutter_animate` decoration-style animation for repeated list items. In 2026, use platform-native implicit animations or `AnimatedList`/`AnimatedSwitcher` only on entry/exit.
- `setState` remains the dominant state pattern in many screens. 2026 best practice is localized reactive state: `ValueNotifier`, `Signals`, `Riverpod Provider`/`StateNotifier` with granular consumers.
- `withOpacity()` is used in many places (e.g. `line 136` in `new_chat_bottom_sheet.dart`). Prefer `withAlpha()` for fixed alpha values in 2026 when the alpha is constant and to avoid repeated double-to-int conversions during paint.
- `MaterialPageRoute` navigation is used everywhere instead of modern declarative or nested navigation routers, which reduces performance for large navigation stacks.
- The app still relies on raw `TextField` and `Container` scaffolding for UI state instead of reusable config-driven components.

## 4. Reusability & Architecture Debt

### Fat widgets and UI duplication

- `chat_arena_screen.dart` is monolithic and mixes data, presentation, and modal dialogs in one stateful widget.
- `home_channels_screen.dart`, `dms_screen.dart`, and `dev_feed_screen.dart` each contain inline dummy data and rendering logic for cards, list items, and modals.
- Repeated patterns across screens:
  - glass modal sheet layout
  - search bar and filter handling
  - channel / DM list tile
  - post card UI and comment tile
  - chat bubble rendering

### Hardcoded UI data

- `HomeChannelsScreen`: `allChannels` array is hardcoded in the widget.
- `DmsScreen`: `allDms` array is hardcoded.
- `DevFeedScreen`: `posts` list and comments are hardcoded in the screen state.
- `TeamReportScreen`: `reports` list is hardcoded.

These should be moved to a repository or fixture layer and converted to typed models.

### Architecture suggestions

- Extract reusable widgets:
  - `ChatBubbleWidget`
  - `ChannelListTile`
  - `DMListTile`
  - `PostCardWidget`
  - `ReportCardWidget`
  - `GlassModalSheet`
- Use immutable data models and typed collections instead of dynamic `Map<String, dynamic>`.
- Centralize palette/theme tokens in `AppTheme` / `ThemeProvider` instead of repeating color constants on each screen.
- Encapsulate modal controller lifecycle in dedicated stateful dialog widgets or providers rather than ephemeral builders.

## 5. Action Plan

### Immediate 120 FPS fixes

1. Replace `BackdropFilter` on global screens with static translucent panels unless the blur is essential.
2. Add `itemExtent` or `prototypeItem` to all `ListView.builder` calls in:
   - `chat_arena_screen.dart`
   - `home_channels_screen.dart`
   - `dms_screen.dart`
   - `dev_feed_screen.dart`
   - `team_report_screen.dart`
3. Move repeated `BoxShadow`/`Opacity` decorations into reusable theme styles and reduce their blur/spread values.
4. Remove `flutter_animate` from list item builders; keep animation only for entry once or use implicit animations on stable widgets.

### State & memory fixes

5. Dispose all controllers and focus nodes:
   - `chat_arena_screen.dart` `ScrollController` and `_msgController`
   - dialog-local `TextEditingController` instances in `dev_feed_screen.dart` and `team_report_screen.dart`
   - confirm any local controllers in other modal builders are disposed.
6. Replace broad `setState` with localized state management for high-frequency UI updates:
   - search filters in `home_channels_screen.dart` and `dms_screen.dart`
   - chat input and message list changes in `chat_arena_screen.dart`
   - like/comment toggles in `dev_feed_screen.dart`
7. Use `ValueListenableBuilder`, `StateNotifier`, or Riverpod providers for keyboard/search/chat state instead of screen-wide rebuilds.

### Architecture & reusability

8. Extract and compose smaller stateless widgets for repeatable UI blocks.
9. Move dummy data from screens into typed domain models and data providers.
10. Centralize font and color tokens in `AppTheme` and avoid repeated `GoogleFonts` calls inside `build()`.

### Quality and long-term readiness

11. Add a dedicated `Performance` screen or audit guard using `ProfileMode` in debug builds.
12. Replace floating `MaterialPageRoute` navigation with declarative routing if the app will scale beyond 4 tabs.
13. Validate 120 FPS readiness with frame metrics profiling on low-end Android and iOS devices.

---

### 120 FPS readiness checklist

- [ ] Remove heavy blur on screens used during scroll.
- [ ] Isolate repaint boundaries around animated cards and modals.
- [ ] Convert high-frequency input state to `ValueNotifier` or Riverpod slices.
- [ ] Add disposal for every controller created.
- [ ] Replace dynamic `Map<String, dynamic>` models with typed classes.
- [ ] Stop animating every list item on build.
- [ ] Use `itemExtent` / `prototypeItem` for fixed-height list items.
- [ ] Centralize repeated visual tokens in theme classes.
- [ ] Audit `flutter_animate` usage for infinite loops and continuous GPU load.

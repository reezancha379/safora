# SAFORA Phase 1: Flutter Design System & Reusable Components

## Overview
Implement the foundational design system and reusable components for the SAFORA Flutter app based on the design specifications in `design.md` and architecture requirements.

## Design System Specifications (from design.md)

### Color Palette
- **Deep Navy/Charcoal** - Stable surfaces (primary background)
- **Warm Off-White** - Content backgrounds
- **Red** - Immediate emergency actions (SOS, critical buttons)
- **Amber** - Warnings and stale information
- **Green/Teal** - Confirmed safe/available states only

### Typography
- System sans-serif
- Strong hierarchy
- Body text: 16sp minimum
- Large touch targets

### Accessibility
- Scalable text support
- Semantic labels for screen readers
- High contrast
- RTL layout support

## Files to Create/Modify

### 1. Theme System
- `lib/shared/theme/app_colors.dart` - Emergency-ready color palette
- `lib/shared/theme/app_typography.dart` - Typography system
- `lib/shared/theme/app_theme.dart` - Complete ThemeData with light/dark modes

### 2. Reusable Components
- `lib/shared/widgets/buttons/emergency_button.dart` - Red SOS button, large touch target
- `lib/shared/widgets/buttons/primary_button.dart` - Standard primary action
- `lib/shared/widgets/buttons/secondary_button.dart` - Secondary actions
- `lib/shared/widgets/cards/alert_card.dart` - Alert display with source/timestamp
- `lib/shared/widgets/cards/guide_card.dart` - Guide list items
- `lib/shared/widgets/cards/status_card.dart` - Connectivity, sync status
- `lib/shared/widgets/connectivity_badge.dart` - Online/Offline/Sync pending indicator
- `lib/shared/widgets/empty_state.dart` - Consistent empty states
- `lib/shared/widgets/loading_state.dart` - Loading indicators
- `lib/shared/widgets/error_state.dart` - Error display with retry

### 3. Core App Setup
- `lib/config/app_config.dart` - App configuration constants
- `lib/core/app.dart` - Main app widget with theme, routing
- `lib/routing/app_router.dart` - Navigation routes (Home, Guides, Ask, Map, Profile, SOS)

### 4. Localization Foundation
- `lib/l10n/app_localizations.dart` - Localization delegate setup
- `lib/l10n/app_en.arb` - English strings (base)

## Implementation Order

1. **Colors & Typography** (foundational)
2. **ThemeData** (combines colors + typography)
3. **Core Buttons** (emergency, primary, secondary)
4. **Status/Connectivity widgets**
5. **Card components**
6. **State widgets** (empty, loading, error)
7. **App config & routing**
8. **Localization setup**

## Dependencies to Add
- `flutter_localizations` (SDK)
- `intl` for localization
- `go_router` for navigation (or use Flutter's built-in Navigator 2.0)

## Acceptance Criteria
- [ ] App launches with custom SAFORA theme (not default purple)
- [ ] Emergency red button is visually distinct and accessible
- [ ] Connectivity badge shows Online/Offline states
- [ ] All text scales with system font size
- [ ] Dark mode works correctly
- [ ] RTL layout support is configured
- [ ] Navigation structure matches design.md bottom nav
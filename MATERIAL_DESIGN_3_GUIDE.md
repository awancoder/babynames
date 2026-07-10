# Material Design 3 Implementation Guide untuk Nama Bayi Ku App

Panduan lengkap menerapkan Material Design 3 dari Google ke aplikasi Flutter.

## 📋 Referensi Resmi
- [Material Design 3 for Flutter](https://m3.material.io/develop/flutter)
- [Flutter Material Documentation](https://docs.flutter.dev/ui/design/material)
- [ColorScheme - Dart API](https://api.flutter.dev/flutter/material/ColorScheme-class.html)

---

## 🎨 1. Color System (Tonal Colors)

### Best Practice dari Material Design 3:
```dart
// ✅ BENAR - Menggunakan ColorScheme.fromSeed()
ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Color(0xFF5B9FD8),
    brightness: Brightness.light,
  ),
  useMaterial3: true,
)

// ❌ SALAH - Hardcoded colors
Color blueColor = Color(0xFF6DB3E0);
Text('Hello', style: TextStyle(color: blueColor));
```

### Semantic Color Usage:
```dart
// ✅ Menggunakan semantic colors dari ColorScheme
Text('Main action', 
  style: TextStyle(color: colorScheme.primary),
)

Container(
  color: colorScheme.primaryContainer,
  child: Text('Secondary action',
    style: TextStyle(color: colorScheme.onPrimaryContainer),
  ),
)

// Surface containers untuk elevation
Card(
  color: colorScheme.surfaceContainer,
  child: Text('Content area'),
)
```

### Color Roles dalam Material 3:
- `primary` - Main interactive elements, buttons, active states
- `secondary` - Supporting interactive elements, filter chips
- `tertiary` - Accent color untuk highlights
- `surface` - Background color
- `surfaceContainer` - Elevated surfaces
- `error` - Destructive actions
- `onPrimary` - Text on primary color
- `onSurface` - Default text color

---

## 📝 2. Typography Hierarchy

### Material 3 Text Styles (dari Flutter):
```dart
// Display styles - Large headings
Text('Large Title', style: Theme.of(context).textTheme.displayLarge)
// fontSize: 57, weight: 400

// Headline styles - Page titles  
Text('Page Title', style: Theme.of(context).textTheme.headlineLarge)
// fontSize: 32, weight: 700

// Title styles - Section headings
Text('Section', style: Theme.of(context).textTheme.titleMedium)
// fontSize: 16, weight: 700

// Body styles - Main content
Text('Content', style: Theme.of(context).textTheme.bodyMedium)
// fontSize: 14, weight: 400, height: 1.5

// Label styles - Buttons, chips
Text('Action', style: Theme.of(context).textTheme.labelLarge)
// fontSize: 14, weight: 700, letterSpacing: 0.1
```

### Best Practice - JANGAN buat custom TextStyle:
```dart
// ❌ JANGAN - Custom TextStyle
Text('Title', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))

// ✅ BENAR - Gunakan theme styles
Text('Title', style: Theme.of(context).textTheme.headlineSmall)
```

---

## 📐 3. Spacing & Layout

### Material 3 Spacing Rules:
```dart
// ✅ Use consistent spacing values
const double padding8 = 8.0;   // Small gaps
const double padding12 = 12.0; // Chip, small element spacing
const double padding16 = 16.0; // Standard padding
const double padding20 = 20.0; // Large spacing
const double padding24 = 24.0; // Section spacing

// ✅ Symmetric padding - clean & consistent
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 12,
  ),
  child: child,
)

// ✅ Consistent SizedBox gaps
const SizedBox(height: 8),   // Small gap
const SizedBox(height: 16),  // Medium gap
const SizedBox(height: 24),  // Large gap
```

### Border Radius - Material 3:
```dart
// Material 3 emphasizes rounded shapes
const double radiusSmall = 8.0;   // Small components
const double radiusMedium = 12.0; // Cards, dialogs
const double radiusLarge = 16.0;  // Large components, bottom sheets
const double radiusXL = 20.0;     // Search bars, FAB

// ✅ BENAR - Proper border radius
Card(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12), // Material 3
  ),
)

TextField(
  decoration: InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
)
```

---

## 🔘 4. Components - Material 3 Update

### Buttons - Use Material 3 Variants:
```dart
// 1. Filled Button - Primary action
ElevatedButton(
  onPressed: () {},
  child: Text('Save'),
)

// 2. Outlined Button - Secondary action
OutlinedButton(
  onPressed: () {},
  child: Text('Cancel'),
)

// 3. Text Button - Tertiary action
TextButton(
  onPressed: () {},
  child: Text('Learn More'),
)

// 4. Filled Tonal Button - Medium prominence
FilledButton.tonal(
  onPressed: () {},
  child: Text('Secondary'),
)

// ❌ JANGAN - Material 2 FlatButton
FlatButton(onPressed: () {}, child: Text('Old style'))

// ❌ JANGAN - Material 2 RaisedButton
RaisedButton(onPressed: () {}, child: Text('Old style'))
```

### Navigation - NavigationBar (Material 3):
```dart
// ✅ BENAR - NavigationBar (Material 3)
NavigationBar(
  onDestinationSelected: (int index) {},
  selectedIndex: 0,
  destinations: [
    NavigationDestination(
      selectedIcon: Icon(Icons.home),
      icon: Icon(Icons.home_outlined),
      label: 'Home',
    ),
    NavigationDestination(
      selectedIcon: Icon(Icons.favorite),
      icon: Icon(Icons.favorite_border),
      label: 'Favorite',
    ),
    NavigationDestination(
      selectedIcon: Icon(Icons.settings),
      icon: Icon(Icons.settings_outlined),
      label: 'Settings',
    ),
  ],
)

// ❌ JANGAN - BottomNavigationBar (lebih Material 2)
BottomNavigationBar(
  items: [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
  ],
)
```

### Cards - Material 3 Style:
```dart
// ✅ BENAR - Material 3 Card dengan border subtle
Card(
  elevation: 1, // Material 3: low elevation
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: colorScheme.outlineVariant,
        width: 1,
      ),
    ),
    child: child,
  ),
)

// ✅ Alternative - Surface Container
Container(
  decoration: BoxDecoration(
    color: colorScheme.surfaceContainer,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: colorScheme.outlineVariant),
  ),
  child: child,
)
```

### TextFields - Material 3:
```dart
// ✅ BENAR - Material 3 TextField
TextField(
  decoration: InputDecoration(
    labelText: 'Name',
    hintText: 'Enter name',
    filled: true,
    fillColor: colorScheme.surfaceContainerHighest,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: colorScheme.outlineVariant),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: colorScheme.outlineVariant,
        width: 1,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: colorScheme.primary,
        width: 2,
      ),
    ),
  ),
)
```

---

## 🎯 5. Elevation & Shadows

### Material 3 Elevation Strategy:
```dart
// Material 3 uses subtle elevation dengan surface containers
// Level 0: Surface (no elevation)
// Level 1: surfaceContainer (subtle separation)
// Level 2-3: Dialogs, bottom sheets
// Level 5+: Floating buttons

// ✅ Low elevation untuk card
Card(
  elevation: 1, // Material 3 standard
  child: child,
)

// ✅ FAB dengan moderate elevation
FloatingActionButton.extended(
  elevation: 6,
  backgroundColor: colorScheme.primaryContainer,
  onPressed: () {},
  label: Text('Add'),
  icon: Icon(Icons.add),
)
```

---

## 💡 6. Principles - Clarity Over Flashiness

### Material 3 Philosophy:
```
"Material 3 is not about flashy UI. 
It's about clarity, adaptability, and consistency."
```

### Best Practices:
1. **Consistency** - Gunakan spacing rules yang sama
2. **Clarity** - Typography hierarchy yang jelas
3. **Adaptability** - Responsive ke berbagai ukuran
4. **Accessibility** - Proper contrast ratios & semantic colors
5. **Simplicity** - Jangan over-design

### DO ✅:
- Gunakan ColorScheme dari theme
- Follow typography scale
- Consistent spacing (8, 12, 16, 24)
- Material 3 components
- Subtle elevation & borders
- Dark/light mode support via theme

### DON'T ❌:
- Hardcode colors
- Custom TextStyle sizes
- Inconsistent padding
- Mix Material 2 & 3
- Over-use shadows/elevation
- Too many colors (stick to primary/secondary)

---

## 📚 7. Implementation Checklist untuk Nama Bayi Ku

- [ ] Semua colors menggunakan `colorScheme.*`
- [ ] Semua TextStyle menggunakan `Theme.of(context).textTheme.*`
- [ ] Spacing konsisten: 8, 12, 16, 24 pixels
- [ ] Border radius: 8, 12, 16 pixels
- [ ] NavigationBar di bottom (Material 3)
- [ ] Buttons: ElevatedButton, OutlinedButton, TextButton
- [ ] Card elevation: 1 (Material 3)
- [ ] TextField dengan rounded border
- [ ] Subtle borders menggunakan `outlineVariant`
- [ ] Proper contrast untuk accessibility

---

## 📖 Referensi Lengkap

| Aspek | Best Practice | Implementasi |
|-------|---------------|--------------|
| **Colors** | ColorScheme.fromSeed() | ✅ Sudah implemented |
| **Typography** | Theme text styles | ⏳ Perlu diupdate semua screens |
| **Spacing** | 8pt grid system | ✅ Sudah ada design_tokens |
| **Components** | Material 3 variants | ⏳ Buttons & nav perlu update |
| **Border Radius** | 12-16px standard | ✅ Sudah diterapkan |
| **Elevation** | Subtle (1-2) | ✅ Cards sudah proper |
| **Dark Mode** | Auto via ColorScheme | ✅ Terintegrasi theme |

---

## 🚀 Next Steps untuk Improvement:

1. **Update all screens** ke use Material3TextStyles
2. **Replace buttons** dengan Material 3 variants (FilledButton, OutlinedButton)
3. **Update NavigationBar** di main.dart (mengganti BottomNavigationBar)
4. **Ensure all colors** dari ColorScheme
5. **Consistent spacing** di seluruh app

---

**Created:** 2026-05-20  
**Based on:** Material Design 3 Guidelines + Flutter best practices  
**Status:** Implementation guide untuk mencapai pixel-perfect Material 3 UI

# Bottom Navigation Bar · 4 แบบ (Flutter)

โค้ด Flutter ของ Bottom Navigation Bar แบบที่ 1–4 จากหน้า design ใช้สีของ Voyara และไม่ต้องลง package เพิ่ม
ต้องใช้ **Flutter 3.27 ขึ้นไป** (ใช้ `Color.withValues`)

## วิธีรัน

```bash
flutter create navbar_demo
# คัดลอกโฟลเดอร์ lib/ และ pubspec.yaml จาก zip นี้ไปทับใน navbar_demo/
cd navbar_demo
flutter pub get
flutter run
```

หน้าแรกเป็นรายการ 4 แบบ แตะแบบไหนก็จะเปิดหน้าจอตัวอย่างที่ใช้ nav bar แบบนั้น

## ไฟล์

| ไฟล์ | หน้าที่ |
|---|---|
| `lib/theme/app_colors.dart` | สี Voyara, คลาส `NavItem` และรายการแท็บ `voyaraTabs` |
| `lib/nav/floating_pill_nav.dart` | แบบที่ 1 · Floating pill (`AnimatedContainer` + `AnimatedSize`) |
| `lib/nav/center_action_nav.dart` | แบบที่ 2 · Center action (`BottomAppBar` + `AutomaticNotchedShape` + FAB) |
| `lib/nav/glass_nav.dart` | แบบที่ 3 · Frosted glass (`BackdropFilter` + `AnimatedPositioned`) |
| `lib/nav/material3_nav.dart` | แบบที่ 4 · Material 3 (`NavigationBar` + `NavigationBarThemeData`) |
| `lib/screens/demo_shell.dart` | Scaffold ที่สลับใช้ nav ทั้ง 4 แบบ |
| `lib/screens/mock_page.dart` | หน้าเนื้อหาตัวอย่าง |
| `lib/main.dart` | หน้าเลือกแบบ |

## นำไปใช้ในแอปของตัวเอง

ทุกแบบรับพารามิเตอร์เหมือนกัน คือ `items`, `currentIndex`, `onTap`

```dart
// แบบที่ 1 และ 3 เป็นแถบลอย ต้องใส่ extendBody: true ให้เนื้อหาเลื่อนผ่านใต้แถบได้
Scaffold(
  extendBody: true,
  body: pages[_index],
  bottomNavigationBar: FloatingPillNav(        // หรือ GlassNav(...)
    items: voyaraTabs,
    currentIndex: _index,
    onTap: (i) => setState(() => _index = i),
  ),
);

// แบบที่ 2 ใช้ 4 แท็บ คู่กับปุ่มกลาง
Scaffold(
  body: pages[_index],
  bottomNavigationBar: CenterActionNav(items: fourTabs, currentIndex: _index, onTap: _select),
  floatingActionButton: CenterActionButton(onPressed: _book),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
);

// แบบที่ 4 ใช้ได้ทันที
Scaffold(
  body: pages[_index],
  bottomNavigationBar: Material3Nav(items: voyaraTabs, currentIndex: _index, onTap: _select),
);
```

## หมายเหตุ

- ใช้ไอคอน Material ในตัว (`Icons.home_rounded` ฯลฯ) จึงหน้าตาต่างจาก mockup เล็กน้อย
- ตัวอย่างใช้ฟอนต์เริ่มต้นของระบบ ถ้าต้องการฟอนต์ Plus Jakarta Sans ให้ใส่ `fontFamily` ใน `ThemeData` แบบเดียวกับโปรเจกต์ Voyara
- เอฟเฟกต์เบลอของแบบที่ 3 ต้องมีเนื้อหาอยู่ใต้แถบจึงจะเห็นผล

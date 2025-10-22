# Cara Menjalankan Game Snake

## Langkah-langkah:

### 1. Buka Godot 4.5.1
- Pastikan Anda menggunakan Godot versi 4.5.1
- Jika belum punya, download dari: https://godotengine.org/download

### 2. Buka Project
- Buka Godot 4.5.1
- Klik "Import" atau "Import & Edit"
- Pilih folder project snake Anda
- Klik "Import & Edit"

### 3. Jalankan Game
- Tekan **F5** atau klik tombol play (▶️) di toolbar
- Atau klik **Project > Run Project**

### 4. Kontrol Game
- **Arrow Keys** atau **WASD**: Gerakkan ular
- **R**: Restart game
- **Enter**: Restart game (saat game over)

## Jika Ada Error:

### Error 1: "Scene not found"
- Pastikan file `Main.tscn` ada di folder project
- Pastikan `project.godot` sudah benar

### Error 2: "Script not found"
- Pastikan semua file `.gd` ada:
  - `Main.gd`
  - `Snake.gd` 
  - `Food.gd`

### Error 3: "Input map not found"
- Buka **Project > Project Settings > Input Map**
- Pastikan ada input mapping:
  - `move_up` (W + Up Arrow)
  - `move_down` (S + Down Arrow) 
  - `move_left` (A + Left Arrow)
  - `move_right` (D + Right Arrow)
  - `restart` (R)

### Error 4: Snake tidak bergerak
- Pastikan input mapping sudah benar di Project Settings
- Cek **Output** panel untuk melihat error
- Coba jalankan `TestInput.tscn` untuk test input

### Error 5: Game tidak berjalan
- Cek **Output** panel di Godot untuk melihat error
- Pastikan main scene sudah diset ke `Main.tscn`

## Troubleshooting:

1. **Game tidak muncul**: Pastikan window size sudah diset 800x600
2. **Ular tidak bergerak**: Cek input mapping di Project Settings
3. **Food tidak muncul**: Pastikan script Food.gd sudah benar
4. **Score tidak update**: Cek collision detection di Main.gd

## File yang Harus Ada:
```
snake/
├── project.godot
├── Main.tscn
├── Main.gd
├── Snake.gd
├── Food.gd
├── icon.svg
└── icon.svg.import
```

Jika masih ada masalah, coba buat project baru dan copy file-file ini ke dalamnya.

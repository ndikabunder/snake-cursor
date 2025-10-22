# Troubleshooting Snake Game

## Masalah: Snake Tidak Bergerak

### Langkah 1: Cek Input Mapping
1. Buka **Project > Project Settings**
2. Klik tab **Input Map**
3. Pastikan ada input actions berikut:
   - `move_up` (W + Up Arrow)
   - `move_down` (S + Down Arrow)
   - `move_left` (A + Left Arrow)
   - `move_right` (D + Right Arrow)
   - `restart` (R)

### Langkah 2: Test Input
1. Jalankan `TestInput.tscn` sebagai main scene
2. Tekan tombol W, A, S, D atau Arrow Keys
3. Lihat di **Output** panel apakah ada pesan "UP pressed!", dll
4. Jika tidak ada pesan, input mapping belum benar

### Langkah 3: Cek Output Panel
1. Jalankan game `Main.tscn`
2. Buka **Output** panel di Godot
3. Tekan tombol gerak
4. Lihat apakah ada pesan "UP key detected!", dll

### Langkah 4: Reset Input Mapping
Jika input mapping hilang, tambahkan manual:
1. **Project > Project Settings > Input Map**
2. Klik "+" untuk menambah action baru
3. Tambahkan:
   - `move_up` → W + Up Arrow
   - `move_down` → S + Down Arrow  
   - `move_left` → A + Left Arrow
   - `move_right` → D + Right Arrow
   - `restart` → R

## Masalah Lain:

### Game Tidak Muncul
- Pastikan window size 800x600 di project.godot
- Cek main scene sudah diset ke Main.tscn

### Snake Tidak Tampil
- Cek apakah ada error di Output panel
- Pastikan Snake.gd tidak ada error

### Food Tidak Muncul
- Cek Food.gd script
- Pastikan spawn_food() dipanggil di Main.gd

### Score Tidak Update
- Cek collision detection di Main.gd
- Pastikan _on_food_eaten() dipanggil

## Debug Mode:
Untuk debug lebih detail, tambahkan di Snake.gd:

```gdscript
func _ready():
    print("Snake initialized at: ", body_segments[0])
    print("Direction: ", direction)
```

## File yang Harus Ada:
```
snake/
├── project.godot ✅
├── Main.tscn ✅
├── Main.gd ✅
├── Snake.gd ✅
├── Food.gd ✅
├── TestInput.tscn ✅
├── test_input.gd ✅
└── icon.svg ✅
```

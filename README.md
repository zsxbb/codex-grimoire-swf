# Grimoire Loader - Codex Mod

Repositon ini berisi source code ActionScript dan file kompilasi `grimoire.swf` yang telah dimodifikasi (Codex Mod) untuk client trainer **Grimoire AQW**.

This repository contains the ActionScript source code and the compiled `grimoire.swf` file modified (Codex Mod) for the **Grimoire AQW** trainer client.

---

## 🌟 Fitur Utama / Key Features

### 1. MultiSelect Tool (Codex Mode)
* **ID:** Memungkinkan Anda memilih beberapa item sekaligus di dalam Inventory atau Bank untuk melakukan aksi massal (transfer, jual, atau buang).
* **EN:** Allows you to select multiple items at once in the Inventory or Bank to perform batch actions (transfer, sell, or discard).
* **Cara Penggunaan / How to Use:**
  * Buka Inventory atau Bank di dalam game.
  * Aktifkan tombol **Codex Mode** yang berada di kanan bawah interface.
  * Tombol aksi massal (**Transfer**, **Sell**, **Discard**, **Select All**, **Clear**, dll.) beserta slider kuantitas akan muncul.
  * Klik item-item yang ingin dipilih untuk menandainya, lalu klik tombol aksi massal yang diinginkan.

### 2. Favorite Item Kosmetik (Shown Items Sorting Priority)
* **ID:** Item yang sedang dipakai secara visual/kosmetik (status "shown" yang dilacak dari paket `wearItem`) akan secara otomatis diurutkan di bagian paling atas inventaris, tepat di bawah item yang di-equip (`bEquip`).
* **EN:** Items that are cosmetically worn (status "shown" tracked from `wearItem` packets) will automatically be sorted at the top of the inventory, right below equipped items (`bEquip`).

### 3. Optimasi Performa Bank (Bank Performance Optimization)
* **ID:** Menghilangkan lag berat saat membuka atau memanipulasi Bank dengan menerapkan sistem caching pada visual sorting. Sorting frame-by-frame yang membebani CPU telah dihapus, dan rendering layout hanya diperbarui jika terjadi perubahan jumlah atau status item.
* **EN:** Eliminates heavy client lag when opening or manipulating the Bank by implementing a visual sorting cache. Redundant frame-by-frame sorting loops that waste CPU have been removed; rendering layouts now only update when the item count or state changes.

### 4. Kustomisasi Ikon Aura Focus (Custom Focus Aura Icon)
* **ID:** Secara otomatis mengganti ikon default aura "focus" dengan ikon kustom `iwarmor` agar lebih mudah diidentifikasi secara visual.
* **EN:** Automatically replaces the default "focus" aura icon with a custom `iwarmor` icon for easier visual identification.

### 5. Memuat SWF Lokal (Equip Local SWF)
* **ID:** Menambahkan fungsi `EquipLocalSWF` untuk memuat visual equipment (senjata, armor, helm, jubah) dari file `.swf` lokal di komputer Anda untuk mem-bypass batasan server game.
* **EN:** Adds the `EquipLocalSWF` function to load visual equipment (weapon, armor, helm, cape) from local `.swf` files on your computer, bypassing game server restrictions.

---

## 🚀 Cara Penggunaan / How to Use

1. **Salin File / Copy File:**
   * Ambil file **`grimoire.swf`** yang ada di folder ini.
   * Tempel (paste/overwrite) file tersebut ke folder Loader Grimoire Anda di:
     `C:\FILE\GAME\AQW\Grimoire\Loader\grimoire.swf`
2. **Jalankan Trainer / Run Trainer:**
   * Jalankan **`Grimoire.exe`**.
   * Modifikasi di atas akan langsung aktif secara otomatis saat game dimuat.

---

## 🛠️ Cara Modifikasi & Compile Ulang / How to Modify & Rebuild

Jika Anda ingin melakukan modifikasi pada kode sumber:
1. **Edit ActionScript:**
   * Edit file `.as` yang berada di dalam folder `scripts/grimoire/`.
2. **Compile menggunakan JPEXS (FFDec):**
   * Buka **JPEXS Free Flash Decompiler (FFDec)**.
   * Buka file original `grimoire.swf` atau folder decompiled ini.
   * Ganti/edit script ActionScript yang sesuai dengan source code di repositori ini.
   * Simpan (Save) proyek untuk meng-compile ulang menjadi `grimoire.swf` yang baru.

# codex-grimoire-swf

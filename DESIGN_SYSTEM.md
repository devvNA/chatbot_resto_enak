# Resto Enak — Design System

Dokumen ini merinci spesifikasi **Desain Sistem & Token Visual** untuk aplikasi **Resto Enak AI Chatbot** berdasarkan referensi mockups pada [design-ui.png](file:///d:/DATA/Projects/PORTO/chatbot_resto_enak/design-ui.png) dan spesifikasi ikon pada [icon-pack.png](file:///d:/DATA/Projects/PORTO/chatbot_resto_enak/icon-pack.png).

---

## 1. Konsep Brand & Filosofi Visual

*   **Identitas:** Resto Enak adalah chatbot asisten AI untuk bisnis makanan yang ramah, modern, dan andal.
*   **Karakter Visual:** Hangat (*warm*), ramah (*friendly*), bersih (*clean*), dan konsisten.
*   **Pendekatan Gaya:** Kombinasi warna makanan hangat dengan estetika modern seperti sudut membulat lebar (*rounded corners*), bayangan tipis (*subtle shadows*), dan ikon bergaya garis (*outline style*).

---

## 2. Palet Warna (Color Palette)

Palet warna dikurasi untuk memberikan kesan lezat dan hangat seperti cokelat, kopi, krim, dan rempah-rempah.

### A. Warna Utama (Primary Colors)

| Token Warna | Representasi Hex | Penggunaan Utama |
|---|---|---|
| `Primary Dark Brown` | `#3E2723` | Teks utama, judul, header, tombol aktif, ikon navigasi aktif |
| `Primary Medium Brown` | `#5D4037` | Bubble chat User, tombol Kirim, elemen brand utama |
| `Primary Soft Cream` | `#F5EBE6` | Latar belakang input text, warna sekunder dari navigasi aktif |
| `Background Warm Off-White` | `#FFFBF8` | Latar belakang halaman aplikasi utama |

### B. Warna Pendukung & Netral (Supporting & Neutral Colors)

| Token Warna | Representasi Hex | Penggunaan Utama |
|---|---|---|
| `AI Bubble Gray` | `#F3ECE6` | Latar belakang bubble chat AI |
| `Border Soft Gray` | `#EFEBE9` | Garis tepi chip pintasan, pembatas (*divider*), border kartu |
| `Text Secondary` | `#7D6E65` | Teks sekunder, waktu/timestamp chat, deskripsi non-prioritas |
| `Card White` | `#FFFFFF` | Latar belakang kartu penawaran, chip pintasan, bubble input dasar |

### C. Warna Aksen & Status (Accent & Status Colors)

| Token Warna | Representasi Hex | Penggunaan Utama |
|---|---|---|
| `Accent Spicy Red` | `#D84315` | Ikon makanan pedas (🌶️), indikator diskon/terlaris |
| `Accent Golden Yellow` | `#FFB300` | Ikon rekomendasi/bintang (⭐), penunjuk rating |
| `Status Active Green` | `#4CAF50` | Titik status online AI, indikator sukses, icon typing |
| `Status Warning Orange` | `#FF9800` | Indikator peringatan |
| `Status Error Red` | `#E53935` | Indikator eror |

---

## 3. Tipografi (Typography)

Menggunakan font modern sans-serif dengan sudut membulat (seperti **Outfit**, **Quicksand**, atau **Nunito**) untuk menyampaikan kesan ramah.

| Style Name | Font Size | Font Weight | Line Height | Penggunaan |
|---|---|---|---|---|
| `Heading 1 / Title` | `22 sp` | `Bold (700)` | `1.3` | Judul utama Empty State (*Hai! Selamat datang...*) |
| `Heading 2 / AppBar` | `18 sp` | `SemiBold (600)` | `1.2` | Nama restoran di AppBar (*Resto Enak*) |
| `Body Text / Bubble` | `14 sp` | `Medium (500)` | `1.4` | Teks isi chat (User & AI), penjelasan deskripsi |
| `Subtext / Timestamp` | `11 sp` | `Regular (400)` | `1.1` | Penunjuk waktu (*10:30*), teks status kecil (*AI Assistant*) |
| `Chip Text` | `13 sp` | `SemiBold (600)` | `1.2` | Teks di dalam Quick Action Chips |

---

## 4. Layout & Spacing (Tata Letak & Jarak)

Desain menerapkan sistem kelipatan **4dp** dan **8dp** untuk konsistensi jarak vertikal dan horizontal.

### A. Padding & Margin

*   `Screen Padding:` **16dp** (jarak kiri-kanan konten dari tepi layar)
*   `Bubble Padding:` **12dp** vertikal, **16dp** horizontal
*   `Input Field Padding:` **12dp** vertikal, **20dp** horizontal
*   `Card/Chip Inner Padding:` **10dp** vertikal, **16dp** horizontal
*   `Avatar Space:` **8dp** (jarak avatar ke bubble chat AI)

### B. Sudut Membulat (Border Radius)

*   `Chat Bubble User (Kanan):` **18dp** pada semua sudut, **kiri bawah** melancip (`18, 18, 0, 18`)
*   `Chat Bubble AI (Kiri):` **18dp** pada semua sudut, **kanan bawah** melancip (`18, 18, 18, 0`)
*   `Quick Action Chips:` **20dp** (berbentuk pill sempurna)
*   `Input Field Column:` **24dp** (membulat elips penuh)
*   `Bottom Navigation Bar Capsule:` **24dp** (untuk latar aktif penunjuk tab aktif)

---

## 5. Spesifikasi Komponen Chat (Component Specifications)

### A. Welcome Screen & Empty State
*   **Mascot Illustration:** Gambar maskot koki mangkuk besar di tengah secara vertikal.
*   **Greeting Title:** `Heading 1` warna `#3E2723`, perataan tengah (*center*).
*   **Sub-caption:** Teks abu-abu `#7D6E65`, ukuran `14 sp`, jarak vertikal **8dp** di bawah judul.
*   **Quick Action Chips Grid:** 
    *   Tinggi chip: **44dp**.
    *   Latar belakang: Putih bersih `#FFFFFF`.
    *   Border: Tebal **1px** dengan warna `#EFEBE9`.
    *   Aksen: Ikon kecil di sebelah kiri teks (misal: Cabai 🌶️, Jam ⏰, Kado 🎁, Bintang ⭐).
    *   Jarak antar chip (*gap*): **8dp** vertikal.

### B. Bubble Chat (Percakapan)
*   **User Bubble (Kanan):**
    *   Latar belakang: `#4D382B` (atau `#5D4037`).
    *   Warna Teks: `#FFFFFF`.
    *   Timestamp & Centang: Warna `#EFEBE9` (ukuran `11 sp`), diposisikan di kanan bawah bubble.
*   **AI Bubble (Kiri):**
    *   Latar belakang: `#F3ECE6`.
    *   Warna Teks: `#3E2723`.
    *   Timestamp: Warna `#7D6E65` (ukuran `11 sp`), diposisikan di kanan bawah bubble.
    *   Avatar: Lingkaran kustom berdiameter **32dp** dengan ilustrasi maskot koki mangkuk.

### C. Typing State (Sedang Mengetik)
*   Bubble chat bergaya AI dengan teks kosong.
*   Digantikan dengan animasi tiga buah titik berwarna hijau muda/status `#4CAF50` yang berdenyut bergantian secara dinamis (*pulsing dots*).

### D. Input Bar & Send Button
*   **Container Input:** Latar belakang krem sangat lembut `#F5EBE6`, sudut melingkar **24dp**.
*   **Paperclip Icon:** Warna cokelat tua `#3E2723`, diposisikan di kiri dalam container input (margin **12dp**).
*   **Send Button:** 
    *   Bentuk: Lingkaran sempurna berdiameter **40dp**.
    *   Latar belakang: Cokelat tua `#3E2723`.
    *   Ikon: Pesawat kertas berwarna putih `#FFFFFF`, berukuran **18dp** di tengah lingkaran.

### E. Bottom Navigation Bar
*   Tinggi bar: **64dp** - **72dp** dari dasar layar.
*   Warna Latar: Putih bersih `#FFFFFF` dengan bayangan atas tipis (*top shadow*).
*   **Tab Aktif:** Diberikan penanda kapsul horizontal di latar belakang ikon dengan warna `#F5EBE6` (krem lembut) berdiameter tinggi **36dp** dan lebar **64dp**, dengan ikon dan teks berwarna cokelat `#3E2723`.
*   **Tab Tidak Aktif:** Berwarna abu-abu sekunder `#7D6E65` tanpa kapsul latar belakang.

---

## 6. Spesifikasi Aset & Panduan Ikon (`icon-pack.png`)

Semua ikon kustom wajib mengikuti standar format visual berikut untuk menjaga konsistensi:
1.  **Format:** SVG (*Scalable Vector Graphics*) untuk kejelasan resolusi pixel di semua layar.
2.  **Ketebalan Garis (Stroke):** Tetap **2px** dengan gaya ujung membulat (*rounded caps/joins*).
3.  **Tipe Ikon:** Menggunakan *Outline Style* (garis luar) untuk kondisi umum/tidak aktif, dan dapat berganti menjadi *Filled Style* (terisi) untuk menunjukkan kondisi aktif/terpilih.
4.  **Ikon Menu/Katalog Makanan:** Memiliki detail aksen warna kecil (misalnya kuah kuning di mangkuk makanan, sedotan oranye di gelas minuman).

---

## 7. Cara Menerapkan dalam Kode Flutter (`app_colors.dart`)

```dart
import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryDarkBrown = Color(0xFF3E2723);
  static const Color primaryMediumBrown = Color(0xFF5D4037);
  static const Color primarySoftCream = Color(0xFFF5EBE6);
  static const Color backgroundWarmOffWhite = Color(0xFFFFFBF8);

  // Neutral colors
  static const Color aiBubbleGray = Color(0xFFF3ECE6);
  static const Color borderSoftGray = Color(0xFFEFEBE9);
  static const Color textSecondary = Color(0xFF7D6E65);
  static const Color cardWhite = Color(0xFFFFFFFF);

  // Accent & Status colors
  static const Color accentSpicyRed = Color(0xFFD84315);
  static const Color accentGoldenYellow = Color(0xFFFFB300);
  static const Color statusActiveGreen = Color(0xFF4CAF50);
  static const Color statusWarningOrange = Color(0xFFFF9800);
  static const Color statusErrorRed = Color(0xFFE53935);
}
```

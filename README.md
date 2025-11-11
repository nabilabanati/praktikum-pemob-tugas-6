# Tugas 6 Praktikum Pemrograman Mobile 

## Identitas

Nama : Nabila Rizki Banati

NIM : H1D023086

Shift Awal : C

Shift Baru : D

## Penjelasan Proses Passing Data

### 1. User memasukkan data melalui TextField yang terhubung dengan controller. Data dikumpulkan menggunakan `TextEditingController`.
```dart
final _namaMhsController = TextEditingController();
final _nimController = TextEditingController();
final _thnLahirController = TextEditingController(); 
```

### 2. Ketika tombol "Simpan" ditekan, data diambil dari `TextEditingController` dan umur dihitung berdasarkan tahun sekarang.
```dart
String namaMhs = _namaMhsController.text;
String nim = _nimController.text;
int thnLahir = int.parse(_thnLahirController.text);
int umur = DateTime.now().year - thnLahir;
```

### 4. Class `TampilData` menerima data melalui constructor dengan keyword `required`.
```dart
class TampilData extends StatelessWidget {
  final String namaMhs;
  final String nim;
  final String thnLahir;
  final String umur;

  const TampilData({
    Key? key,
    required this.namaMhs,
    required this.nim,
    required this.thnLahir,
    required this.umur,
  }) : super(key: key);
```


### 5. Data yang sudah diterima ditampilkan menggunakan widget `Text` dengan string interpolation.
```dart
Text('NIM: $nim')
Text('Tahun Lahir: $thnLahir')
Text('Umur: $umur')
```

## Screenshot

!["form_data"](docs/form_mhs.jpg)

!["tampil_data"](docs/detail_mhs.jpg)

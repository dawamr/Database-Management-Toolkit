# # 🛠️ Database Management Toolkit

### Multi-Engine (PostgreSQL & MySQL) Automation with Makefile

**Versi: 1.0 — by Dawam Raja**

Toolkit ini merupakan kumpulan Makefile modular yang dirancang untuk mempermudah proses manajemen database PostgreSQL dan MySQL/MariaDB pada lingkungan container (Docker maupun Podman).

Tools ini dibuat untuk kebutuhan:

* Development multi-environment
* Migrasi database
* Import/export cepat
* Automasi devops
* Maintenance database berbasis CLI

Framework-nya sangat fleksibel dan mudah di-extend.

---

# # 🎯 Tujuan / Why This Toolkit Exists

Dalam workflow pengembangan modern, developer sering bekerja dengan:

* Banyak container database
* Dump SQL besar
* Kebutuhan export/import berulang
* Lingkungan campuran (Postgres + MySQL)
* Database staging / development yang harus direset cepat
* File dump yang berat dan manual steps memakan waktu

Toolkit ini bertujuan:

* Menyatukan command DB menjadi satu CLI interface
* Mengurangi kesalahan manual (typo, salah DB, salah container)
* Mempercepat proses restore/local-setup team developer
* Memberi UX yang konsisten antara Postgres & MySQL

---

# # 🧩 Arsitektur Makefile

Toolkit ini mengadopsi pola **dispatcher pattern**, yaitu:

```
Makefile          → router / dispatcher
Makefile.pg       → modul PostgreSQL
Makefile.mysql    → modul MySQL/MariaDB
```

Diagram:

```
                ┌──────────────────────────┐
                │        Makefile          │
                │ (Router: pg-* mysql-*)   │
                └────────────┬─────────────┘
                             │
          ┌──────────────────┴─────────────────┐
          │                                    │
┌──────────────────────┐             ┌────────────────────────┐
│     Makefile.pg      │             │     Makefile.mysql     │
│ (PostgreSQL module)  │             │ (MySQL/MariaDB module) │
└──────────────────────┘             └────────────────────────┘
```

Makefile utama hanya bertugas **mendelegasikan** target:

* Perintah PostgreSQL = `pg-*`
* Perintah MySQL = `mysql-*`

Dengan ini, struktur tetap bersih dan scalable.

---

# # 🚀 Cara Menggunakan

## ## 1. Menampilkan bantuan

```
make help
```

Menampilkan semua command yang tersedia untuk Postgres & MySQL.

---

# # 🐘 PostgreSQL Commands

Semua perintah dimulai dengan prefix:

```
pg-<command>
```

### 🔍 List database

```
make pg-list
```

### 📤 Export database

Interaktif memilih DB, lalu menghasilkan file dump `.sql`.

```
make pg-export
```

### 📥 Import database

```
make pg-import FILE=./nama_dump.sql
```

Tools akan:

* Minta nama database tujuan
* Membuat database jika belum ada
* Import dengan `ON_ERROR_STOP=1`

### ➕ Create DB

```
make pg-createdb
```

### ❌ Drop DB

Dengan konfirmasi `DROP`.

```
make pg-dropdb
```

### 🖥️ Masuk psql shell

```
make pg-psql
```

### 🖥️ Masuk psql dengan pilih DB

```
make pg-psql-db
```

---

# # 🐬 MySQL / MariaDB Commands

Semua perintah dimulai dengan prefix:

```
mysql-<command>
```

### 🔍 List database

```
make mysql-list
```

### 📤 Export database

```
make mysql-export
```

### 📥 Import database

```
make mysql-import FILE=./file.sql
```

Toolkit akan:

* Membuat DB jika belum ada
* Import data full dump

### ➕ Create DB

```
make mysql-createdb
```

### ❌ Drop DB

```
make mysql-dropdb
```

### 🖥️ MySQL shell

```
make mysql-mysql
```

### 🖥️ MySQL shell dengan pilih DB

```
make mysql-mysql-db
```

---

# # 🔧 Konfigurasi

### PostgreSQL default config (di Makefile.pg)

```txt
CONTAINER_NAME = webdb_postgre_1
PG_USER        = dawamr
PG_PASSWORD    = dawamr
CONTAINER_CMD  = docker   # bisa diganti podman
```

### MySQL default config (di Makefile.mysql)

```txt
CONTAINER_NAME = mysqldb_1
MYSQL_USER     = root
MYSQL_PASSWORD = root
CONTAINER_CMD  = docker
```

Semua variabel dapat di-overwrite saat runtime:

```
make pg-list CONTAINER_CMD=podman
make mysql-export CONTAINER_NAME=mysql_container
```

---

# # 💡 Best Practices yang Diadopsi

Toolkit ini mengikuti beberapa standar industri:

### ✔ Modular architecture

Semua logic DB dipisah ke file `.pg` dan `.mysql`.

### ✔ Command namespacing

Prefix `pg-*` dan `mysql-*` sangat membantu mencegah kesalahan fatal.

### ✔ Interactive UX

Pengguna dipandu saat memilih database.

### ✔ Safety confirmation

Drop database wajib mengetik `DROP`.

### ✔ Portable: Docker & Podman support

Tidak lock-in ke satu runtime.

### ✔ Extensibility tinggi

Mudah menambahkan fitur baru:

* Backup otomatis
* Migrasi schema
* Partial import
* Auto-detect tables
* Logging
* Dump compression

---

# # 📚 Use Case & Skenario yang Diselesaikan

### 1. Developer butuh setup DB lokal cepat

Hanya perlu:

```
make pg-import FILE=./dump.sql
```

Selesai.

### 2. QA atau tim tester butuh reset database environment

Tools menyediakan drop + import cepat.

### 3. Data engineer perlu export berkala

`make pg-export` jauh lebih sederhana daripada memanggil `pg_dump`.

### 4. Mengelola banyak project DB berbeda

Dengan prefix, context switching menjadi jelas.

### 5. Infrastruktur multi-engine (Postgres + MySQL)

Toolkit ini menyatukan keduanya dalam satu: `make`.

---

# # 🧱 Extension Roadmap (Opsional)

Dapat ditambahkan dalam versi berikutnya:

* [ ] **Partial import engine** (ambil X row terbaru per tabel)
* [ ] **Auto schema diff generator**
* [ ] **Backup rotation folder (daily/weekly)**
* [ ] **fzf interactive DB selector**
* [ ] **Batch export semua database**
* [ ] **Auto-upload to S3/R2**
* [ ] **Makefile lint + CI integration**
* [ ] **Environment-based config (`.env`)**

Toolkit ini dirancang untuk mudah di-scale.

---

# # ✨ Penutup

Toolkit ini menjadi solusi praktis untuk kebutuhan automasi database dalam lingkungan container. Dengan arsitektur modular, naming convention yang jelas, serta UX yang konsisten, tools ini memudahkan developer, QA, dan DevOps dalam mengelola database sehari-hari.

Jika Anda ingin meng-extend tools ini, cukup tambahkan target baru di `Makefile.pg` atau `Makefile.mysql`, dan Makefile utama akan otomatis mendukungnya.

---

# # 📬 Feedback & Kontribusi

Jika Anda ingin:

* menambahkan fitur baru,
* melakukan optimasi performa,
* menambah engine lain (SQLite / MongoDB dump),
* atau membuat versi GUI (web CLI),

silakan buat issue atau pull request pada repository tools ini.
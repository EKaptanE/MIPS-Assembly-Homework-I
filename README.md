# 📟 MIPS Assembly Homework I

Bu proje, **MIPS (Microprocessor without Interlocked Pipelined Stages)** mimarisi üzerinde düşük seviyeli (low-level) programlama mantığını anlamak ve uygulamak amacıyla geliştirilmiş bir ödev çalışmasıdır. Proje, temel CPU operasyonları ve bellek yönetimi üzerine odaklanmaktadır.

---

## 📌 Proje Hakkında

Assembly dili, donanım ile yazılım arasındaki en yakın köprüdür. Bu ödev kapsamında MIPS komut seti (Instruction Set Architecture - ISA) kullanılarak temel algoritmalar ve veri işleme süreçleri optimize edilmiştir.

### Desteklenen Temel Özellikler:

* **Aritmetik İşlemler:** Toplama, çıkarma, çarpma ve bölme komutlarının kullanımı.
* **Mantıksal Operasyonlar:** AND, OR, XOR ve shift (kaydırma) işlemleri.
* **Döngüler ve Karar Yapıları:** `beq`, `bne`, `j` gibi komutlarla akış kontrolü.
* **Bellek Yönetimi:** `lw` (load word) ve `sw` (store word) ile veri saklama ve çekme.
* **Sistem Çağrıları (Syscalls):** Konsola veri yazdırma ve kullanıcıdan girdi alma.

---

## 🏗 MIPS Mimari Mantığı

MIPS programlama yapılırken genellikle kayıtçılar (registers) üzerinden işlem yapılır:



* **$t0 - $t9:** Geçici verileri tutmak için kullanılır.
* **$s0 - $s7:** Saklanması gereken (saved) veriler için kullanılır.
* **$a0 - $a3:** Fonksiyonlara gönderilen parametreler içindir.
* **$v0 - $v1:** Fonksiyonların geri dönüş değerlerini tutar.

---

## 🚀 Başlangıç

Bu projeyi çalıştırmak için bir MIPS simülatörüne ihtiyacınız vardır.

### Gereksinimler

* **MARS** (MIPS Assembler and Runtime Simulator) veya **QtSpim**.
* Java Runtime Environment (MARS kullanacaksanız).

### Kurulum ve Çalıştırma

1. **Depoyu Klonlayın:**
```bash
git clone [https://github.com/EKaptanE/MIPS-Assembly-Homework-I.git](https://github.com/EKaptanE/MIPS-Assembly-Homework-I.git)
```
2. **Simülatörü Açın:**
*MARS.jar dosyasını çalıştırın.
***File -> Open** diyerek **.asm** uzantılı ödev dosyasını seçin.
3. **Derleyin ve Çalıştırın:**
***F3** tuşuyla (veya Assemble butonuyla) kodu derleyin.
***F5** tuşuyla (veya Run butonuyla) simülasyonu başlatın.

## 🛠 Kod Örneği (MIPS Assembly)
Aşağıda iki sayıyı toplayıp ekrana yazdıran basit bir MIPS bloğu örneği verilmiştir

```MIPS
.data
    msg: .asciiz "Sonuc: "

.text
main:
    li $t0, 10      # $t0 = 10
    li $t1, 20      # $t1 = 20
    add $t2, $t0, $t1 # $t2 = $t0 + $t1

    # Sonucu ekrana yazdır
    li $v0, 4
    la $a0, msg
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # Programı sonlandır
    li $v0, 10
    syscall
```

---

**Geliştirici:** [EKaptanE](https://www.google.com/search?q=https://github.com/EKaptanE)

---

# C Mini Shell

Bu proje, C dili kullanılarak geliştirilmiş basit bir Unix shell uygulamasıdır. Projede terminal üzerinden komut çalıştırma, giriş/çıkış yönlendirme, pipe kullanımı, hata yönlendirme ve arka plan komut çalıştırma özellikleri yer almaktadır.

## Proje Amacı

Bu projenin amacı, işletim sistemlerinde process yönetimi, fork, exec, pipe ve dosya yönlendirme mantığını uygulamalı olarak göstermektir. Mini shell, kullanıcının girdiği komutları ayrıştırır ve uygun sistem çağrılarını kullanarak çalıştırır.

## Kullanılan Teknolojiler

* C
* Unix/Linux System Calls
* fork
* execvp
* pipe
* dup2
* waitpid
* file descriptor
* process management

## Özellikler

* Basit komut çalıştırma
* Komut satırı girdisi alma
* `cd` komutu desteği
* Giriş yönlendirme `<`
* Çıkış yönlendirme `>`
* Hata yönlendirme `2>`
* Pipe kullanımı `|`
* Arka plan komut çalıştırma `&`
* Boş komut kontrolü
* Test scripti ile örnek çalışma

## Dosya Yapısı

```txt
c-mini-shell/
│
├── mini_shell.c
├── test_mini_shell.sh
├── README.md
└── .gitignore
```

## Dosyalar

### mini_shell.c

Mini shell uygulamasının ana kaynak kodudur. Komutların ayrıştırılması, çalıştırılması, yönlendirme işlemleri, pipe yapısı ve arka plan komutları bu dosyada yer alır.

### test_mini_shell.sh

Shell uygulamasını test etmek için hazırlanmış örnek komutları içerir.

## Desteklenen Komut Örnekleri

Basit komut çalıştırma:

```bash
ls
pwd
echo hello
```

Çıkış yönlendirme:

```bash
echo hello > a.txt
```

Giriş yönlendirme:

```bash
cat < a.txt
```

Pipe kullanımı:

```bash
ls -l | grep shell | wc -l
```

Hata yönlendirme:

```bash
ls olmayan 2> err.txt
```

Arka plan komutu:

```bash
sleep 5 &
```

## Derleme

Projeyi derlemek için:

```bash
gcc mini_shell.c -o mini_shell
```

## Çalıştırma

```bash
./mini_shell
```

Test scriptini çalıştırmak için:

```bash
bash test_mini_shell.sh
```

## Çalışma Mantığı

Program kullanıcıdan komut satırı girdisi alır. Girilen komut ayrıştırılır ve komut türüne göre ilgili işlem yapılır. Basit komutlarda `fork` ile yeni process oluşturulur ve `execvp` ile komut çalıştırılır.

Yönlendirme işlemlerinde dosya açılır ve `dup2` ile standart giriş, çıkış veya hata akışı ilgili dosyaya yönlendirilir. Pipe kullanımında iki process oluşturulur ve bir komutun çıktısı diğer komutun girdisine bağlanır.

Arka plan komutlarında ise shell, komutun bitmesini beklemeden yeni komut almaya devam eder.

## Test Edilen Özellikler

* Basit komut çalıştırma
* Dosyaya çıktı yazdırma
* Dosyadan giriş alma
* Pipe ile komutları bağlama
* Hata çıktısını dosyaya yönlendirme
* Arka planda process çalıştırma

## Sonuç

Bu proje, işletim sistemleri dersinde kullanılan temel process yönetimi ve shell mantığını öğrenmek için hazırlanmıştır. C dili ile sistem çağrıları kullanılarak basit bir terminal yorumlayıcı geliştirilmiştir.

## Lisans

Bu proje eğitim amacıyla hazırlanmıştır.

# OtVPN

<p align="center">
  <img src="assets/logo.png" alt="OtVPN Logo" width="128" height="128" />
</p>

<p align="center">
  <strong>Кроссплатформенный VPN и прокси клиент с интерактивным компаньоном и защитой от DPI</strong>
</p>

<p align="center">
  <a href="https://github.com/Otfront/OtVPN/releases/latest"><img src="https://img.shields.io/github/v/release/Otfront/OtVPN?style=flat-square&color=f59e0b" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/platforms-macOS%20%7C%20Windows%20%7C%20Android-blue?style=flat-square" alt="Supported Platforms" />
  <img src="https://img.shields.io/badge/protocols-Mieru%20%7C%20Hysteria%202%20%7C%20AmneziaWG-emerald?style=flat-square" alt="Supported Protocols" />
</p>

---

## О проекте

**OtVPN** — современный высокопроизводительный клиент для безопасного доступа в интернет и обхода цензуры с оригинальным визуальным стилем:

- **Интерактивный компаньон**: Живой аниме-глаз в интерфейсе реагирует на движения курсора и визуально сигнализирует о текущем состоянии соединения (поиск узла, стабильное подключение, ошибки сети).
- **Desktop (macOS / Windows)**: Архитектура на базе Tauri v2 + Rust с системной изоляцией прав и поддержкой нативного TUN-интерфейса.
- **Android**: Нативное приложение на Jetpack Compose с плиткой быстрого доступа в системной шторке (Quick Settings Tile) и сканером QR-кодов.
- **Поддержка протоколов нового поколения**:
  1. **Mieru (v3.38.0)** — высокоэффективная маскировка под случайный TCP/UDP трафик с защитой от активного зондирования.
  2. **Hysteria 2** — быстрый протокол на базе QUIC с собственным алгоритмом контроля перегрузок для сетей с высоким процентом потерь пакетов.
  3. **AmneziaWG (v3.1)** — WireGuard с рандомизацией размеров заголовков и защитой от DPI-фильтров.

---

## Загрузка последнего релиза

| Платформа | Файл загрузки | Архитектура / ОС |
|---|---|---|
| **macOS** | [OtVPN_1.0.0_aarch64.dmg](https://github.com/Otfront/OtVPN/releases/download/v1.0.0/OtVPN_1.0.0_aarch64.dmg) | Apple Silicon (M1/M2/M3/M4) |
| **Windows** | [OtVPN_1.0.0_x64-setup.exe](https://github.com/Otfront/OtVPN/releases/download/v1.0.0/OtVPN_1.0.0_x64-setup.exe) | 64-bit Windows 10 / 11 |
| **Android** | [OtVPN-1.0.0-android.apk](https://github.com/Otfront/OtVPN/releases/download/v1.0.0/OtVPN-1.0.0-android.apk) | Android 8.0+ (ARM64 / x86_64) |
| **Контрольные суммы** | [SHA256SUMS](https://github.com/Otfront/OtVPN/releases/download/v1.0.0/SHA256SUMS) | Проверка целостности всех файлов |

> Все публичные версии и обновления доступны в разделе [GitHub Releases](https://github.com/Otfront/OtVPN/releases).

---

## Ключевые возможности

- 🚀 **Быстрое переключение из трея**: Переключайте серверы в 1 клик через системный трей (macOS / Windows) без открытия основного окна.
- 🔀 **Раздельное туннелирование (Split Tunneling)**: Направляйте выбранные приложения или домены напрямую в обход VPN.
- 📋 **Умный импорт (Smart Paste)**: Автоматическое распознавание ссылок `hy2://`, конфигураций AmneziaWG / WireGuard (`.conf`) и YAML из буфера обмена.
- 🔄 **Автоматические обновления**: Встроенный механизм фонового обновления с проверкой криптографической подписи MiniSign.
- 🛡️ **Защита от утечек DNS**: Весь DNS-трафик направляется исключительно через защищенный TUN-туннель.

---

## Проверка контрольных сумм

Для верификации подлинности скачанных дистрибутивов выполните в терминале:

```bash
# macOS
shasum -a 256 -c SHA256SUMS

# Linux
sha256sum -c SHA256SUMS

# Windows PowerShell
Get-FileHash -Algorithm SHA256 OtVPN_1.0.0_x64-setup.exe
```

---

## Лицензия

Проект распространяется под свободной лицензией GNU General Public License v3.0.

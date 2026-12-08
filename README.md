<p align="center">
  <img src="assets/logo.png" alt="OtVPN Logo" width="140" height="140" />
</p>

<h1 align="center">OtVPN</h1>

<p align="center">
  <strong>Кроссплатформенный VPN и прокси-клиент с оформлением «Бумага»</strong>
</p>

<p align="center">
  <a href="https://github.com/Otfront/OtVPN/releases/latest"><img src="https://img.shields.io/github/v/release/Otfront/OtVPN?style=flat-square&color=f59e0b&label=%D0%A0%D0%B5%D0%BB%D0%B8%D0%B7" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/%D0%9F%D0%BB%D0%B0%D1%82%D1%84%D0%BE%D1%80%D0%BC%D1%8B-macOS%20%7C%20Windows%20%7C%20Android%20%7C%20Linux-3b82f6?style=flat-square" alt="Supported Platforms" />
  <img src="https://img.shields.io/badge/%D0%9F%D1%80%D0%BE%D1%82%D0%BE%D0%BA%D0%BE%D0%BB%D1%8B-Mieru%20%7C%20Hysteria%202%20%7C%20AmneziaWG-10b981?style=flat-square" alt="Supported Protocols" />
  <img src="https://img.shields.io/badge/%D0%9B%D0%B8%D1%86%D0%B5%D0%BD%D0%B7%D0%B8%D1%8F-GPLv3-gray?style=flat-square" alt="License" />
</p>

---

## Интерфейс приложения

<p align="center">
  <img src="assets/screenshots/desktop-paper.png" alt="OtVPN в оформлении «Бумага»" width="900" style="border-radius: 12px; box-shadow: 0 8px 30px rgba(0,0,0,0.3);" />
</p>

---

## О проекте

**OtVPN** — высокопроизводительный клиент для обхода цензуры и безопасного шифрования интернет-трафика, объединяющий современное сетевое ядро на базе `mbox` и оформление «Бумага» с чернильной иллюстрацией. Светлый и тёмный варианты доступны на Android, macOS, Windows и Linux.

### Ключевые особенности

- 👁️ **Интерактивный компаньон в теме EyeVPN**: Анимированный глаз в реальном времени отслеживает курсор мыши и визуально отображает статус туннеля и здоровье соединения.
- ⚡ **Мультипротокольное ядро**:
  - **Mieru (v3.38.0)** — высокоэффективная маскировка под случайный TCP/UDP трафик с полной устойчивостью к активному зондированию цензоров.
  - **Hysteria 2** — сверхскоростной протокол на базе модифицированного QUIC с кастомным контролем перегрузок для каналов с высоким packet loss.
  - **AmneziaWG (v3.1)** — WireGuard с динамической рандомизацией заголовков (`Jc`, `S1–S4`, `H1–H4`, `I1–I5`) против эвристических DPI-фильтров.
- 🛡️ **Полная защита от утечек**: Системный TUN-интерфейс направляет весь трафик и DNS-запросы строго через зашифрованный канал.
- 🔀 **Раздельное туннелирование (Split Tunneling)**: Направляйте локальный трафик (LAN) и доверенные российские сервисы (банки, Госуслуги, маркетплейсы) напрямую в один клик без задержек.
- 📋 **Умный импорт конфигураций (Smart Paste)**: Автоматическое распознавание `hy2://`, конфигураций AmneziaWG/WireGuard (`.conf`), YAML и JSON прямо из буфера обмена.
- 🚀 **Быстрое управление из трея**: Переключение серверов и мониторинг соединения прямо из системного трея (macOS / Windows) без вызова основного окна.
- 📲 **Quick Settings Tile (Android)**: Включение и отключение VPN в один тап прямо из системной шторки уведомлений Android.
- 🔄 **Автоматические обновления**: Встроенная система безопасных фоновых обновлений с криптографической верификацией подписи через MiniSign.

---

## Состояния интерактивного компаньона

В альтернативной теме EyeVPN интерактивный аниме-глаз информирует вас о состоянии сети:

| Состояние | Визуальный индикатор | Описание |
|---|:---:|---|
| **Подключено** | <img src="assets/screenshots/eye-connected.png" width="90" alt="Connected" /> | Туннель активен, трафик зашифрован, пинг в норме |
| **Ожидание** | <img src="assets/screenshots/eye-disconnected.png" width="90" alt="Disconnected" /> | VPN отключен. Глаз плавно следит за движением курсора |
| **Ошибка / Недоступен** | <img src="assets/screenshots/eye-unavailable.png" width="90" alt="Unavailable" /> | Сервер не отвечает, тайм-аут или узел заблокирован |

---

## Загрузка последнего релиза (v1.8.1)

| Платформа | Файл установки | Описание / Архитектура |
|---|---|---|
| **macOS** | [OtVPN-1.8.1-macos-arm64.dmg](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-macos-arm64.dmg) | Apple Silicon (M1 / M2 / M3 / M4) |
| **Windows** | [OtVPN-1.8.1-windows-x64-setup.exe](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-windows-x64-setup.exe) | Установщик для Windows 10 / 11 (x64) |
| **Android** | [OtVPN-1.8.1-android-universal.apk](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-android-universal.apk) | APK-пакет для Android 8.0+ (ARM64 / x86_64) |
| **Ubuntu 24.04** | [OtVPN-1.8.1-linux-ubuntu-24.04-amd64.deb](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-linux-ubuntu-24.04-amd64.deb) | Пакет для Ubuntu 24.04 LTS (x86_64) |
| **Debian 13** | [OtVPN-1.8.1-linux-debian-13-amd64.deb](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-linux-debian-13-amd64.deb) | Пакет для Debian 13 (x86_64) |
| **Arch Linux** | [OtVPN-1.8.1-linux-arch-x86_64.pkg.tar.zst](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/OtVPN-1.8.1-linux-arch-x86_64.pkg.tar.zst) | Пакет для Arch Linux (x86_64) |
| **Контрольные суммы** | [SHA256SUMS](https://github.com/Otfront/OtVPN/releases/download/v1.8.1/SHA256SUMS) | Хеши для проверки подлинности сборок |

> Архив всех релизов и история версий доступны в разделе [GitHub Releases](https://github.com/Otfront/OtVPN/releases).

---

## Проверка контрольных сумм

Для проверки целостности скачанного файла выполните команду в терминале:

```bash
# macOS
shasum -a 256 -c SHA256SUMS

# Linux
sha256sum -c SHA256SUMS

# Windows (PowerShell)
Get-FileHash -Algorithm SHA256 OtVPN-1.8.1-windows-x64-setup.exe
```

---

## Системные требования

- **macOS**: macOS 12 (Monterey) или новее, процессор Apple Silicon.
- **Windows**: Windows 10 (1809+) или Windows 11, 64-битный процессор.
- **Android**: Android 8.0 (Oreo) или выше.
- **Linux**: Ubuntu 24.04 LTS, Debian 13 или Arch Linux, x86_64.

---

## Лицензия

Проект **OtVPN** распространяется под лицензией [GNU General Public License v3.0](https://www.gnu.org/licenses/gpl-3.0.html).

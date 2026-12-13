# NixOS Configuration

Конфигурация NixOS для двух физических устройств — **desktop** и **laptop** — на
Nix Flakes с Home Manager и ядром CachyOS BORE. Единственный Wayland-композитор
на обеих машинах — **Umbriel**; оболочка рабочего стола — **Noctalia**, файловый
менеджер и портал выбора файлов — **Luciole**.

## Структура каталогов

```text
nixos-config/
├── flake.nix                       # Точка входа flakes: .#desktop и .#laptop
├── flake.lock                      # Зафиксированные версии inputs
├── README.md
│
├── hosts/                          # Конфигурации конкретных устройств
│   ├── desktop/
│   │   ├── default.nix             # Точка сборки ПК + пользователь guest
│   │   ├── hardware-configuration.nix  # Файловые системы, UUID, swap
│   │   ├── boot.nix                # Диск установки GRUB
│   │   └── graphics.nix            # Видеодрайверы (NVIDIA-only)
│   │
│   └── laptop/
│       ├── default.nix             # Точка сборки ноутбука
│       ├── hardware-configuration.nix
│       ├── boot.nix                # EFI-загрузка GRUB
│       ├── graphics.nix            # Видеодрайверы + PRIME offload
│       └── power.nix               # Питание,lid, Wi-Fi powersave, утилиты
│
├── modules/
│   ├── nixos/                      # Общие системные модули NixOS
│   │   ├── core/
│   │   │   ├── nix.nix             # Nix, flakes, substituters, GC, autoUpgrade, stateVersion
│   │   │   ├── boot.nix            # CachyOS BORE kernel + общие параметры GRUB
│   │   │   ├── locale.nix          # Часовой пояс, локаль, раскладка
│   │   │   ├── networking.nix      # NetworkManager, udisks2, dbus, Flatpak
│   │   │   ├── users.nix           # Системный пользователь kubik
│   │   │   └── security.nix        # Polkit (стандартная авторизация)
│   │   ├── hardware/
│   │   │   ├── graphics.nix        # hardware.graphics (общая графика, 32-bit)
│   │   │   └── nvidia.nix          # Базовые настройки NVIDIA (драйвер legacy_580)
│   │   ├── desktop/
│   │   │   ├── umbriel.nix         # Umbriel + session variables + grim/slurp/xwayland-satellite
│   │   │   ├── noctalia.nix        # Noctalia + noctalia-greeter
│   │   │   ├── portals.nix         # XDG Portal (портал Umbriel добавляет nixpkgs)
│   │   │   ├── fonts.nix           # Шрифты (Noto, Meslo, JetBrains Mono, локальные)
│   │   │   └── fonts/              # Локальные TTF-шрифты
│   │   ├── gaming.nix              # Steam (millennium), gamescope, gamemode
│   │   └── services/
│   │       ├── services.nix        # gvfs, AppImage, fish, EDITOR/VISUAL
│   │       ├── development.nix     # nix-ld и библиотеки для бинарников
│   │       └── optional.nix        # Redis и Throne (необязательные сервисы)
│   │
│   └── home-manager/               # Общие настройки Home Manager
│       ├── default.nix             # Список импортов + модули Luciole/Umbriel
│       ├── shell/
│       │   ├── fish.nix            # Fish, алиасы, zoxide, fzf
│       │   └── starship.nix        # Starship prompt
│       ├── editors/
│       │   └── editors.nix         # Neovim, VS Code, Zed
│       ├── development/
│       │   ├── git.nix             # Git, имя/email, алиасы
│       │   └── development.nix     # uv (Python)
│       ├── applications/
│       │   ├── applications.nix    # Kitty, Ghostty, Fastfetch, Yazi, mimeApps
│       │   ├── packages.nix        # home.packages + PKG_CONFIG_PATH
│       │   └── steam.nix           # Пакеты Steam (protontricks, mangohud, ...)
│       ├── themes/
│       │   └── themes.nix          # Курсор, dconf (GTK-тема)
│       └── umbriel/
│           └── umbriel.nix         # Конфигурация композитора Umbriel
│
└── users/
    ├── kubik/
    │   └── default.nix             # Home Manager пользователя kubik (общий)
    └── guest/
        └── default.nix             # Временный пользователь (desktop)
```

## Поддерживаемые устройства

- `nixosConfigurations.desktop` — основной настольный ПК (x86_64-linux, NVIDIA, GRUB/BIOS, btrfs).
- `nixosConfigurations.laptop` — ноутбук (x86_64-linux, Intel + NVIDIA PRIME offload, GRUB/EFI).

Обе машины используют ядро CachyOS BORE, композитор Umbriel и оболочку Noctalia.

## Как устроена конфигурация

### Системные модули (`modules/nixos`)

Общие системные настройки вынесены в `modules/nixos` и разделены по смыслу:

- `core/` — базовые настройки (Nix, загрузчик и ядро, локаль, сеть, пользователи, безопасность).
- `hardware/` — общая графика и базовые настройки NVIDIA.
- `desktop/` — десктоп-окружение: Umbriel, Noctalia, XDG Portal, шрифты.
- `services/` — системные сервисы, поддержка разработки и необязательные сервисы.
- `gaming.nix` — Steam и gamemode.

Устройно-зависимые параметры (диски, EFI, видеодрайверы, PRIME, питание)
находятся в `hosts/<устройство>/` и не дублируются между устройствами.

Каждый хост (`hosts/<устройство>/default.nix`) явно перечисляет импортируемые
модули. Модуль Home Manager (`home-manager.nixosModules.home-manager`) подключается
один раз — во `flake.nix`.

### Home Manager (`modules/home-manager`)

Пользовательские настройки собраны в `modules/home-manager` и подключаются
через `modules/home-manager/default.nix`:

- `shell/` — оболочка и prompt.
- `editors/` — редакторы.
- `development/` — Git и инструменты разработки.
- `applications/` — приложения, списки пакетов и mime-типы.
- `themes/` — оформление (курсор, GTK-тема).
- `umbriel/` — конфигурация композитора Umbriel.

Общий набор модулей применяется к пользователю `kubik` через `users/kubik/default.nix`.
Пользователь `guest` (только desktop) подключает отдельный минимальный набор
в `users/guest/default.nix`.

## Как добавить новое устройство

1. Создайте каталог `hosts/<имя>/` с файлами:
   - `default.nix` — точка сборки: импортируйте общие модули из `modules/nixos`,
     укажите `networking.hostName` и настройку `home-manager` для пользователя.
   - `hardware-configuration.nix` — сгенерируйте через `nixos-generate-config`.
   - `boot.nix` — параметры загрузчика, специфичные для устройства (диск или EFI).
   - `graphics.nix` — видеодрайверы устройства.
   - при необходимости `power.nix` — настройки питания.
2. Добавьте в `flake.nix` новый объект `nixosConfigurations.<имя>` по образцу
   существующих (не забудьте `specialArgs = { inherit inputs; }` и модуль
   `home-manager.nixosModules.home-manager`).
3. Аппаратно-зависимые настройки размещайте в `hosts/<имя>/` и не дублируйте
   между устройствами. Общие настройки выносите в `modules/nixos`.

## Как добавить новый модуль

- Системный модуль → файл в `modules/nixos/<категория>/`, затем импорт в
  `hosts/<устройство>/default.nix`.
- Модуль Home Manager → файл в `modules/home-manager/<категория>/`, затем импорт
  в `modules/home-manager/default.nix`.
- Не создавайте модули, состоящие из одной-двух строк, если их нечего
  логически выделять.

## Проверка и применение конфигурации

### Проверка flake

```bash
nix flake check
```

### Сборка (без применения)

```bash
nix build .#nixosConfigurations.desktop.config.system.build.toplevel
nix build .#nixosConfigurations.laptop.config.system.build.toplevel
```

Или через `nixos-rebuild`:

```bash
sudo nixos-rebuild build --flake .#desktop
sudo nixos-rebuild build --flake .#laptop
```

### Применение

```bash
sudo nixos-rebuild switch --flake .#desktop   # только для ПК
sudo nixos-rebuild switch --flake .#laptop    # только для ноутбука
```

Сборку и применение необходимо выполнять отдельно для каждого устройства.
Не применяйте конфигурацию одного устройства на другом.

## Обновление Flake inputs

```bash
nix flake lock --update <input-name>
```

Обновляйте inputs по отдельности, а не все сразу, чтобы отслеживать изменения
версий. Полное `nix flake update` не выполняется без необходимости.

## Важные замечания

- `system.stateVersion` и `home.stateVersion` сохранены: `"26.05"`.
- Пароли и секреты не хранятся в открытом виде.
- Файлы `hardware-configuration.nix` уникальны для каждого устройства —
  не копируйте их между desktop и laptop.
- Драйвер NVIDIA зафиксирован на ветке `legacy_580`; на ноутбуке включён
  PRIME offload (Intel для рендеринга, NVIDIA для тяжёлых задач).
- Единственный Wayland-композитор на обеих машинах — Umbriel.

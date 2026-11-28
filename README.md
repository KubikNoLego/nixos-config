# NixOS Configuration

Реорганизованная конфигурация NixOS для двух физических устройств: **desktop** и **laptop**.

## Структура проекта

```
nixos-config/
├── flake.nix                 # Точка входа Nix Flakes. Две конфигурации: .#desktop, .#laptop
├── flake.lock                # Зафиксированные версии зависимостей
├── README.md                 # Данный файл
│
├── hosts/                    # Конфигурации конкретных устройств
│   ├── desktop/
│   │   ├── default.nix       # Точка сборки ПК
│   │   ├── hardware-configuration.nix  # Файловые системы, UUID, swap (уникально)
│   │   ├── boot.nix          # Загрузчик (уникально)
│   │   ├── graphics.nix      # Видеодрайверы (уникально)
│   │   └── hardware.nix      # Доп. аппаратные настройки ПК
│   │
│   └── laptop/
│       ├── default.nix       # Точка сборки ноутбука
│       ├── hardware-configuration.nix  # TODO: заполнить после nixos-generate-config
│       ├── boot.nix          # TODO: заполнить под оборудование ноутбука
│       ├── graphics.nix      # TODO: заполнить под видеокарту ноутбука
│       └── hardware.nix      # TODO: питание, аккумулятор, тачпад, яркость
│
├── modules/                  # Общие модули
│   ├── nixos/                # Общие системные модули NixOS
│   │   ├── nix.nix           # Настройки Nix, flakes, GC, overlays, stateVersion
│   │   ├── bootloader.nix    # GRUB, ядро (общие, если совпадают)
│   │   ├── locale.nix        # Часовой пояс, локаль, раскладка
│   │   ├── networking.nix    # NetworkManager, Flatpak, udisks2, dbus
│   │   ├── users.nix         # Пользователь kubik
│   │   ├── fonts.nix         # Шрифты (Noto, Meslo, JetBrains Mono и др.)
│   │   ├── security.nix      # Polkit, правила
│   │   ├── gaming.nix        # Steam (millennium), gamescope, gamemode
│   │   └── services.nix      # greetd, noctalia, niri, xdg-portal, redis и др.
│   │   └── niri/config.kdl   # Конфигурация композитора niri
│   │
│   └── home-manager/         # Общие настройки Home Manager
│       ├── default.nix       # Список импортов пользовательских модулей
│       ├── shell/
│       │   ├── fish.nix      # Fish, алиасы, zoxide, fzf
│       │   └── starship.nix  # Starship prompt
│       ├── development/
│       │   ├── git.nix       # Git, имя/email, алиасы
│       │   ├── editors.nix   # Ghostty, Neovim, VS Code
│       │   └── development.nix  # uv (Python)
│       ├── desktop/
│       │   ├── applications.nix  # Fastfetch, Yazi, mimeApps, пакеты
│       │   └── themes.nix      # Курсоры, темы, dconf, home.packages
│       └── programs/
│           ├── steam.nix     # Сопутствующие пакеты Steam (Home Manager)
│           └── other.nix     # Прочие пользовательские программы
│
├── users/
│   └── kubik/
│       └── default.nix       # Конфигурация пользователя kubik (общая)
│
└── overlays/
    └── default.nix           # Общий overlay (millennium)
```

## Поддерживаемые устройства

- `nixosConfigurations.desktop` — основной настольный ПК (x86_64-linux)
- `nixosConfigurations.laptop` — ноутбук (x86_64-linux)

## Использование конфигураций

### Проверка flake
```bash
nix flake check
```

### Сборка конфигурации ПК
```bash
sudo nixos-rebuild build --flake .#desktop
```

### Сборка конфигурации ноутбука
```bash
sudo nixos-rebuild build --flake .#laptop
```

Сборку необходимо выполнять отдельно для каждого устройства. Не применять конфигурацию одного устройства на другом.

### Применение (switch)
```bash
sudo nixos-rebuild switch --flake .#desktop   # только для ПК
sudo nixos-rebuild switch --flake .#laptop   # только для ноутбука
```

## Добавление новых модулей

1. Создайте файл модуля в соответствующей директории:
   - Системные настройки → `modules/nixos/`
   - Пользовательские настройки → `modules/home-manager/`
2. Добавьте импорт модуля в `hosts/<устройство>/default.nix` (для системных) или в `modules/home-manager/default.nix` (для пользовательских).
3. Аппаратно-зависимые настройки размещайте в `hosts/<устройство>/` и не дублируйте между устройствами.

## Обновление Flake inputs

```bash
nix flake lock --update <input-name>
```

Обновляйте inputs по отдельности, не все сразу, чтобы отслеживать изменения версий.

## Важные замечания

- `stateVersion` сохранён: `"26.05"`.
- Пароли и секреты не хранятся в открытом виде.
- Файлы `hardware-configuration.nix` уникальны для каждого устройства — не копируйте их между desktop и laptop.
- Для ноутбука файлы `hosts/laptop/*` содержат заготовки (TODO), которые нужно заполнить после получения реального `hardware-configuration.nix` и информации о компонентах.
- Видеодрайверы не дублируйте с ПК на ноутбук — оборудование может отличаться.
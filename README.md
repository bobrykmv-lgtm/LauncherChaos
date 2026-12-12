# ChaosLauncher

Лаунчер Minecraft Java Edition для ChaosSMP (Tauri 2 + Rust + React).

## Що вже є (етап 2, версія 0.1.0)
- Вікно, навігація, темна / чорна / світла тема, колір акценту, власний фон.
- Українська, російська, англійська.
- Звуки (з регулюванням гучності та вимкненням), анімації (вимикаються).
- Список серверів: додати, змінити, видалити, обране, копіювати IP, реальний пінг із SRV.
- ChaosSMP (`chaossmpgood.mcsh.gg`) як початковий сервер.
- Відомості про комп'ютер, журнал лаунчера.

Запуску гри, версій, Java, модів і входу в акаунт ще немає: це етапи 3-5.

## Отримати інсталятор через GitHub (нічого не встановлюючи)
1. Зареєструйся на https://github.com і натисни **New repository** (можна Private).
2. Розпакуй архів. На сторінці репозиторію: **uploading an existing file**, перетягни ВМІСТ папки `chaos-launcher` і натисни **Commit changes**.
3. Перевір, що в репозиторії є `.github/workflows/build.yml`. Якщо браузер пропустив папку `.github`, створи файл вручну: **Add file → Create new file**, назва `.github/workflows/build.yml`, встав вміст із архіву.
4. Відкрий вкладку **Actions**, дочекайся зеленої позначки (перша збірка триває довше).
5. Відкрий запуск і внизу в **Artifacts** завантаж `ChaosLauncher-setup`. Усередині `.exe`-інсталятор.

Інсталятор не підписаний, тому Windows SmartScreen покаже попередження: **Докладніше → Все одно запустити**.

## Зібрати на своєму комп'ютері
Потрібні Node.js 22, Rust (https://rustup.rs) та Visual Studio Build Tools із компонентом «Desktop development with C++». Потім запусти `build.bat`.

Розробка: `npm ci`, далі `npm run tauri dev`. Тести: `cargo test`.

## Зміна назви
Заміни назву в `src/brand.json` (написи та заголовок вікна), а також `productName` і `title` у `src-tauri/tauri.conf.json` (інсталятор і ярлики).

## Іконки
Перегенерувати: `python assets/make_icons.py` (потрібен Pillow).

## Структура
- `crates/core` - логіка без інтерфейсу: налаштування, сервери, пінг, журнал, фон, відомості про ПК.
- `src-tauri` - вікно та команди між інтерфейсом і ядром.
- `src` - інтерфейс; тексти в `src/locales`.

## Дані користувача
`%APPDATA%\ChaosLauncher`: `settings.json`, `servers.json`, `background.img`, `logs/`. Пошкоджений JSON зберігається поруч як `*.bad`.

## Залежності
Списки з версіями: `package.json`, `Cargo.toml` у `crates/core` та `src-tauri`; зафіксовані версії в `package-lock.json` і `Cargo.lock`.

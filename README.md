# 📒 MyContacts Manager

![Swift](https://img.shields.io/badge/Swift-5.0+-orange.svg)
![Platform](https://img.shields.io/badge/iOS-15.0+-lightgrey.svg)
![CoreData](https://img.shields.io/badge/Data-CoreData-blue.svg)
![UI](https://img.shields.io/badge/UI-SnapKit-purple.svg)

iOS-приложение для управления контактами с использованием локальной базы данных.
Проект демонстрирует навыки работы с **Core Data (CRUD)**, версткой кодом через **SnapKit** и архитектурой **MVVM**.

## 📱 Демонстрация (Demo)

| Работа приложения (GIF) | Список контактов | Добавление контакта |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/1b8fef87-0a48-4dc7-a573-47171093627f" width="220" /> | <img src="https://github.com/user-attachments/assets/5dd05131-c109-44d4-bc4c-efb2097b3e06" width="220" /> | <img src="https://github.com/user-attachments/assets/d68f2ab9-3cbd-4c1d-a85b-e1bad0a35cb7" width="220" /> |

## 🛠 Технологический стек

* **Language:** Swift 5+
* **Architecture:** MVVM (Model-View-ViewModel) + Bindings
* **Persistence:** Core Data (Native Stack)
* **UI:** UIKit + SnapKit (Programmatic UI)
* **Components:** UITableView, UIAlertController

## 💡 Реализованные фичи

### 1. Core Data (CRUD)
Полный цикл работы с данными:
* **Create:** Создание новых контактов и сохранение их в `NSPersistentContainer`.
* **Read:** Выборка (`NSFetchRequest`) с сортировкой (`NSSortDescriptor`) — сначала избранные, затем по алфавиту.
* **Update:** Обновление статуса "Избранное" (Toggle Favorite).
* **Delete:** Удаление объектов из базы.

### 2. UI and Layout
* Интерфейс сверстан полностью кодом с использованием библиотеки **SnapKit**.
* Использование `lazy var` для инициализации UI-элементов.
* Адаптивная верстка ячеек таблицы.

### 3. Clean Architecture
* **ViewModel** отвечает за бизнес-логику и подготовку данных.
* **CoreDataManager** (Singleton) инкапсулирует всю работу с базой данных (Stack, Context, Saving).
* **ViewController** отвечает только за отображение и обработку нажатий.

---
## 👨‍💻 Автор

**Димитрий Кондратенко** — Junior iOS Developer
Telegram: [@KondratenkoDev](https://t.me/KondratenkoDev)

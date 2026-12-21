# Contact Manager

A simple Flutter contacts app. You can add, edit, delete and search contacts. Data is stored locally in SQLite, so it persists across app restarts and works fully offline.

> **AI assistance:** I used AI help for the database concept only (schema design and the DB access layer approach). I wrote and integrated the UI and app logic myself.

## Flutter version

- Flutter: stable channel (replace with the output of `flutter --version`)
- Dart SDK constraint: `^3.14.0`
- Main dependencies: `sqflite ^2.4.8`, `path ^1.9.1`, `material_ui ^1.1.0`, `cupertino_icons ^1.0.8`

## Setup & run

```bash
git clone https://github.com/Deepanshu737/Contact-Manager.git
cd Contact-Manager
flutter pub get
flutter run
```

Run it on an Android or iOS device or emulator. `sqflite` does not support web.

## Architecture

```mermaid
flowchart TD
    A[main.dart<br/>MaterialApp, light/dark theme] --> B[DefaultScreen<br/>list + search]
    B -->|push| C[InputScreen<br/>add / edit form]
    C -->|returns Blueprint| B
    B --> D[CardWidget<br/>contact tile, edit/delete menu]
    B -->|CRUD calls| E[DataStorage<br/>singleton]
    E --> F[(SQLite: contacts.db)]
    G[Blueprint<br/>model: id, name, number] --- B
    G --- C
    G --- E
```

```
lib/
├── main.dart               # App entry, themes
├── blueprint.dart          # Contact model (toMap / fromMap)
├── database/
│   └── data_storage.dart   # SQLite singleton: getAll, insert, update, delete
├── screen/
│   ├── default.dart        # Home screen: list, search, add/edit/delete
│   └── Input.dart          # Form with validation
└── widgets/
    └── card.dart           # Contact list tile
```

How it works:
- `DefaultScreen` loads all contacts from the DB on start, and again after each change.
- Search filters the in-memory list by name, case-insensitively.
- `InputScreen` validates the form and returns a `Blueprint` to the previous screen. The home screen then writes it to the DB.
- `DataStorage` is the only class that touches SQLite.

## State management & DB choices

**State management: built-in `StatefulWidget` + `setState`**
- The app has two screens and one list of contacts, so a state library would add more code than it saves.
- State is local to the home screen, and the DB is the source of truth. The list is reloaded after every write.
- Trade-off: this won't scale well if more screens need to share contact state. Riverpod or Bloc would be the next step.

**Database: SQLite via `sqflite`**
- Contacts are structured data with a simple fixed schema, which suits a relational table.
- It is on-device, persistent, and works offline with no setup.
- Sorting uses `ORDER BY name COLLATE NOCASE`, so it is case-insensitive without extra Dart code.
- The phone number is stored as `TEXT`, so leading zeros are preserved.

```sql
CREATE TABLE contacts(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  number TEXT NOT NULL
);
```

## Sync queue & conflict handling

**Not implemented.** This version is local-only. There is no remote backend, sync queue or conflict resolution.

Planned design, if added:
- Add a `sync_queue` table (`id`, `contact_id`, `operation`, `payload`, `created_at`, `retry_count`).
- Write each create, update or delete and its queue entry in a single DB transaction.
- When the device is online, a sync service sends queued operations in order. It removes each entry on success and retries on failure.
- Add `updated_at` to contacts. The conflict case would be the same contact edited offline and on the server, resolved by last-write-wins on `updated_at`.

## Testing
## Demo
[Watch the demo video](https://drive.google.com/file/d/1Pl8d_eCgJTPU3aq4v1iqt3k0Y3YFzeYT/view?usp=sharing)

```bash
flutter test
flutter test --coverage


```

- Current status: no automated tests are written yet, so coverage is about 0%.
- Good first targets: `Blueprint.toMap/fromMap`, form validation, and `DataStorage` CRUD (using `sqflite_common_ffi`).

## Status

**Completed**
- Add, edit and delete contacts
- Persistent local storage (SQLite)
- Search by name (live, case-insensitive)
- Alphabetical sorting
- Form validation: name required, phone number must be exactly 10 digits and greater than 0
- Light and dark themes
- Error snackbar on failed save

**Skipped**
- remote backend 

**Known issues**
- No error handling on edit or delete (only add shows a snackbar on failure).
- The add button position is hard-coded (`left: 300` in a `bottomSheet`), so it may misplace on different screen widths.
- The whole list is reloaded after every change, which is fine for small lists but not for very large ones.
- Phone validation allows only 10-digit numbers and a fixed `+91` display, so there is no international support.

## Assumptions

- A single user on a single device, with no accounts.
- Numbers are Indian mobile numbers (10 digits, shown with `+91`).
- Contact names don't need to be unique.
- The app targets Android and iOS.
- The device always has enough storage for the local DB.

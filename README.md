# 📌 Personal Automation Engine App

A modular and extensible automation engine built using Flutter.  
This application allows users to create and manage automation rules composed of triggers, optional conditions, and actions.

Developed as part of **GDG On Campus SRM – Technical Domain Recruitment Task (2026)**.

---

# 🚀 Features

## 🔹 Rule Management
- Create new automation rules
- Enable / Disable rules dynamically
- Delete existing rules
- Multiple rules supported simultaneously

## 🔹 Trigger System (3 Types Implemented)

### 1️⃣ Manual Trigger
- Fires when user presses a button

### 2️⃣ Time Trigger
- Executes periodically (every 5 seconds)

### 3️⃣ App Start Trigger
- Fires once when the application starts

---

## 🔹 Action System (3 Types Implemented)

### 1️⃣ Log Action
- Adds timestamped execution logs

### 2️⃣ Increment Action
- Modifies application state (counter increment)

### 3️⃣ Snackbar Action
- Displays UI feedback message

Multiple actions can be attached to a single rule.

---

## 🔹 Automation Engine

The core engine follows this flow:

Trigger → Check Rule Enabled → Evaluate Conditions → Execute Actions

Each rule contains:
- Trigger
- Optional Conditions
- One or more Actions
- Enabled flag

---

# 🏗 Architecture Design
lib/
├── models/
├── engine/
├── triggers/
├── conditions/
├── actions/
├── services/
├── ui/

- UI Layer → Displays rules and logs  
- Engine Layer → Processes triggers and executes actions  
- Service Layer → Manages logs  
- Models Layer → Defines rule structure  

The engine is independent of UI, making it reusable and extensible.

---

# 🖥 Screenshots

## Rule List with Toggle
![Rule List](screenshots/rule_list.png)

## Execution Logs
![Logs](screenshots/logs.png)

## Time Trigger Snackbar
![Snackbar](screenshots/snackbar.png)

## Add / Delete Rule
![Add Delete](screenshots/add_delete.png)

---

# 🛠 How to Run Locally

## 1️⃣ Clone Repository
git clone <your-repo-url>
cd personal_automation_engine

## 2️⃣ Get Dependencies
flutter pub get

## 3️⃣ Run Application
flutter run

You can choose:
- Chrome (Web)
- macOS (Desktop)
- Android Emulator

---

# 👨‍💻 Author

**Nithish**  
GDG On Campus SRM – Technical Domain Recruitment 2026
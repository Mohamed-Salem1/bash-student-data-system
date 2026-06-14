# 📊 Student Data Management System (Bash Script)

![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Ubuntu](https://img.shields.io/badge/Ubuntu_LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)

A professional CLI tool built with **Bash** to automate student data entry, validate inputs, and store records locally with timestamps — running natively on **Ubuntu LTS**.

---

## ✨ Features

- 📝 **Interactive Data Entry** — Collects student name, ID, and phone number via CLI prompts
- ✅ **Input Validation** — Rejects empty fields using `until` loops (no silent bad data)
- 📁 **Auto Directory Management** — Creates `student_data/` folder automatically if it doesn't exist
- 🕒 **Timestamped Records** — Each entry is saved with today's date using `date +%Y-%m-%d`
- 🎨 **Color-Coded Terminal Output** — Green for success, Red for errors (via ANSI escape codes)
- 🔁 **Batch Entry Support** — Loop continues inserting students until the user stops

---

## 🛠️ Technical Highlights

| Feature | Implementation |
|--------|----------------|
| Input Validation | `until [ -n "$user_input" ]` loop |
| Directory Check | `[[ ! -d "$DATA_DIR" ]]` + `mkdir` |
| File Append | `echo "..." >> "$DATA_FILE"` |
| Color Output | ANSI codes: `\033[0;32m` (green), `\033[0;31m` (red) |
| Modular Design | Separate functions: `input()`, `make_dir()`, `save()`, `insert_into_file()`, `condition()` |

---

## 📁 Project Structure

```
bash-student-data-system/
├── data_entry_system.sh     # Main script
├── README.md                # Project documentation
└── student_data/            # Auto-created on first run
    └── data.txt             # Stored student records
```

---

## 🚀 How to Run

```bash
# 1. Clone the repository
git clone https://github.com/Mohamed-Salem1/bash-student-data-system.git
cd bash-student-data-system

# 2. Give execution permission
chmod +x data_entry_system.sh

# 3. Run the script
./data_entry_system.sh
```

---

## 📄 Sample Output

```
Welcome to the Student Data Entry System
Created directory: student_data
----------------------------------------
Enter student's first and last name: Mohamed Salem
Enter student's ID: 12345
Enter student's phone number: 01012345678
Data saved successfully!
----------------------------------------
Do you want to insert another student? (y/n): n
========================================
All tasks completed. Exiting...
========================================
```

**Stored in `student_data/data.txt`:**
```
[2026-06-14] Name: Mohamed Salem | ID: 12345 | Phone: 01012345678
```

---

## 💡 What I Learned

- Writing modular, reusable Bash functions (DRY principle)
- Handling user input validation in shell scripts
- File and directory management with Bash
- Using ANSI color codes for better terminal UX
- Structuring a real-world CLI automation project

---

## 🔮 Future Improvements

- [ ] Add phone number format validation (regex)
- [ ] Add search/filter functionality by name or ID
- [ ] Export records to CSV format
- [ ] Add delete/update record options
- [ ] Write unit tests using `bats` (Bash Automated Testing System)

---

## 👤 Author

**Mohamed Salem**
- 🌐 LinkedIn: [linkedin.com/in/mohamed-salem-cloud](https://linkedin.com/in/mohamed-salem-cloud)
- 💻 GitHub: [github.com/Mohamed-Salem1](https://github.com/Mohamed-Salem1)

---

> *"This is not the end... It's just the beginning."* 🚀

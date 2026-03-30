# 📊 Student Data Management System (Bash Script)

A professional CLI tool built with Bash to automate student data entry, validation, and storage on Ubuntu LTS. This project focuses on **Input Validation** and **Modular Programming**.

## 🛠️ Technical Highlights (Deep Dive)
- **Data Integrity:** Uses `until` loops and conditional logic to prevent empty or invalid entries (Validation Layer).
- **System Automation:** Automatically handles directory checks `[[ ! -d ]]` and file creation.
- **Clean Code (DRY):** Built with modular functions for maintainability and readability.
- **Terminal UX:** Color-coded output for better interaction and error tracking.

## 🚀 How to Run
```bash
# Give execution permission
chmod +x student_data_system.sh

# Run the script
./student_data_system.sh

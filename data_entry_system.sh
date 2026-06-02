#!/bin/bash
# ==============================================================================
# Script Name: data_entry_system.sh
# Description: An interactive Bash script to automate student data entry,
#              validate inputs, and save records locally with timestamps.
# Author: Mohamed Salem
# ==============================================================================

# Variables
DATA_DIR="student_data"
DATA_FILE="$DATA_DIR/data.txt"
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# This function is used to get validated input from the user.
input(){
    prompt=$1
    read -p "$prompt" user_input
    until [ -n "$user_input" ]; do
        echo -e "${RED}Error: You cannot leave it empty...${NC}"
        read -p "$prompt" user_input
    done
}

# This function is used to create the directory if it doesn't exist.
make_dir(){
    if [[ ! -d "$DATA_DIR" ]]; then
        mkdir "$DATA_DIR"
        echo "Created directory: $DATA_DIR"
    fi
}

# This function is used to insert data into the file.
insert_into_file(){
    today=$(date +%Y-%m-%d)
    echo "[$today] $full_name | $id | $phone" >> "$DATA_FILE"
}

# This function is used to save data into variables.
save(){
    echo "----------------------------------------"
    # Full name (** Not Null **)
    input "Enter student's first and last name: "
    full_name="Name: $user_input"

    # ID (** Not Null **)
    input "Enter student's ID: "
    id="ID: $user_input"

    # Phone number (** Not Null **)
    input "Enter student's phone number: "
    phone="Phone: $user_input"
}

# This function keeps the insertion process going.
condition(){
    char="y"
    while [[ "$char" == "Y" || "$char" == "y" ]]; do
        save
        insert_into_file
        echo -e "${GREEN}Data saved successfully!${NC}"
        echo "----------------------------------------"
        read -p "Do you want to insert another student? (y/n): " char
    done
}

# --- Main Script Execution ---
echo "Welcome to the Student Data Entry System"
make_dir
condition

echo "========================================"
echo -e "${GREEN}All tasks completed. Exiting...${NC}"
echo "========================================"

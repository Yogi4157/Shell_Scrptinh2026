#!/bin/bash
# Script to create a new user in the system and set a password for the user.
#==========================================================
#RHEL User Creation Script
#==========================================================
#Check if the script is run as root user
#Function 1: Cehck if the script is run as root user
check_root() {
    if [ "$EUID" -ne 0 ]; then
        echo "Please run as root user."
        exit 1
    fi
}
#Function 2: Create a new user and set a password for the user
check_arguments() {
    if [ $# -ne 2 ]
    then
        echo "Usage $0 <usernme> <groupnme>"
        echo "Example: $0 john developers"
        exit 1
    fi
}
#Function 3: Validate username
validate_username() {
    local username="$1"
    if [[ ! "$username" =~ ^[a-z]+[0-9]*$ ]]; then
        echo "Invalid username. Only alphanumeric characters, dots, underscores, and hyphens are allowed."
        exit 1
    fi
}
#function 4: check user existence
check_user() {
    local username="$1"
    if [ -n "$(getent passwd "$username")" ]; then
        echo "User $username already exists in the system."
        exit 1
    fi
}
#function4: check group existence if not create the group
check_group() {
    local groupname="$1"
    if [ -z "$(getent group "$groupname")" ]; then
        echo "Group $groupname does not exist. Creating the group."
        groupadd "$groupname"
        if [ $? -ne 0 ]; then
            echo "Failed to create group $groupname. Exiting."
            exit 1
        fi
        echo "Group $groupname created successfully."
    fi
}   
#function 5: Create user and set password
create_user() {
    local username="$1"
    local groupname="$2"
    useradd -m -G "$groupname" -s /bin/bash "$username"
    if [ $? -ne 0 ]; then
        echo "Failed to create user $username. Exiting."
        exit 1
    fi
    echo "User $username created successfully."
}
#function 6: Set password for the user
set_password() {
    local username="$1"
    read -rsp "Enter the new password for the user $username: " password
    echo
    read -rsp "Confirm the new password for the user $username: " password_confirm
    if [ "$password" != "$password_confirm" ]; then
        echo "Passwords do not match. Exiting."
        exit 1
    fi      
    echo
    echo "$username:$password" | chpasswd > /dev/null 2>&1
    if [ $? -ne 0 ]; then
        echo "Failed to set password for user $username. Exiting."
        exit 1
    else
        echo "Password set successfully for user $username."
    fi
}
#function 7: Password Ageing and Expiration
set_password_age() {
    local username="$1"
    chage -d 0 "$username"
    if [ $? -ne 0 ]; then
        echo "Failed to set password aging for user $username. Exiting."
        exit 1
    else
        echo "Password aging set successfully for user $username."
    fi
}
#funciton 8: Display user information
display_user_info() {
    local username="$1"
    local groupname="$2"
    echo "==========================================================="
    echo "                  User Information                         "
    echo "==========================================================="

    echo " User: $username"
    echo " Group: $groupname"   
    echo " UID: $(id -u "$username")"
    echo " GID: $(id -g "$username")"
    echo " Shell: $(getent passwd "$username" | cut -d: -f 7)"
    echo " Home Directory: $(getent passwd "$username" | cut -d: -f 6)"

    echo " Aging Policies:"
    chage -l "$username"
    echo "==========================================================="
}  

#Main program starts here
check_root
check_arguments "$@"
username="$1"
groupname="$2"
validate_username "$username"
check_user "$username"
check_group "$groupname"
create_user "$username" "$groupname" 
set_password "$username"
set_password_age "$username"
display_user_info "$username" "$groupname"  
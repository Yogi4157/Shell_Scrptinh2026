#!/bin/bash

# =====================================================
# RHEL User Creation Script
# =====================================================

# Function 1: Check if script is run as root
check_root_user() {
    if [ "$EUID" -ne 0 ]; then
        echo "Please run this script as root user."
        exit 1
    fi
}


# Function 2: Check arguments
create_arguments() {
    if [ $# -lt 1 ]; then
        echo "Usage: $0 <username>"
        exit 1
    fi
}


# Function 3: Validate username
validate_username() {
    local username="$1"

    if ! [[ "$username" =~ ^[a-zA-Z0-9._-]+$ ]]; then
        echo "Invalid username."
        echo "Only alphanumeric characters, dots, underscores, and hyphens are allowed."
        exit 1
    fi
}


# Function 4: Check user existence
check_user() {
    local username="$1"

    if getent passwd "$username" > /dev/null; then
        echo "User $username already exists in the system."
        exit 1
    fi
}


# Function 5: Check group existence
check_group() {
    local groupname="$1"

    if ! getent group "$groupname" > /dev/null; then
        echo "Group $groupname does not exist."
        echo "Creating group $groupname..."

        groupadd "$groupname"

        if [ $? -ne 0 ]; then
            echo "Failed to create group $groupname."
            exit 1
        fi

        echo "Group $groupname created successfully."
    else
        echo "Group $groupname already exists."
    fi
}


# Function 6: Create user
create_user() {
    local username="$1"
    local groupname="$2"

    useradd -m -g "$groupname" -s /bin/bash "$username"

    if [ $? -ne 0 ]; then
        echo "Failed to create user $username."
        exit 1
    fi

    echo "User $username created successfully."
}


# Function 7: Set password
set_password() {
    local username="$1"

    read -rsp "Enter the new password for user $username: " password
    echo

    read -rsp "Confirm the password for user $username: " password_confirm
    echo

    if [ "$password" != "$password_confirm" ]; then
        echo "Passwords do not match."
        exit 1
    fi

    echo "$username:$password" | chpasswd

    if [ $? -ne 0 ]; then
        echo "Failed to set password for user $username."
        exit 1
    fi

    echo "Password set successfully for user $username."
}


# Function 8: Set password aging
set_password_age() {
    local username="$1"

    chage -M 90 -m 1 -W 7 "$username"

    if [ $? -ne 0 ]; then
        echo "Failed to set password aging policy."
        exit 1
    fi

    echo "Password aging policy configured successfully."
}


# Function 9: Display user information
display_user_info() {
    local username="$1"

    echo
    echo "-----------------------------"
    echo "       User Information"
    echo "-----------------------------"

    echo "Username: $username"
    echo "Primary Group: $(id -gn "$username")"
    echo "UID: $(id -u "$username")"
    echo "GID: $(id -g "$username")"
    echo "Shell: $(getent passwd "$username" | cut -d: -f7)"
    echo "Home Directory: $(getent passwd "$username" | cut -d: -f6)"

    echo
    echo "Aging Policies:"
    chage -l "$username"

    echo "-----------------------------"
}


# =====================================================
# Main Program
# =====================================================

check_root_user

create_arguments "$@"

username="$1"
groupname="$1"

validate_username "$username"

check_user "$username"

check_group "$groupname"

create_user "$username" "$groupname"

set_password "$username"

set_password_age "$username"

display_user_info "$username"
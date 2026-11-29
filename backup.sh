
#!/bin/bash

# Linux Administration Toolkit
# Module 1: File Backup and Restoration

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

BACKUP_DIR="$PROJECT_DIR/backups"
RESTORE_DIR="$PROJECT_DIR/restored"
LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/backup_restore.log"

# Create required folders
mkdir -p "$BACKUP_DIR" "$RESTORE_DIR" "$LOG_DIR"

# Activity logging function
write_log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $1" >> "$LOG_FILE"
}

# Function to create backup
create_backup() {

    echo
    echo "========== CREATE BACKUP =========="

    read -r -p "Enter source directory: " source_input

    if [[ "$source_input" = /* ]]; then
        source_dir="$source_input"
    else
        source_dir="$PROJECT_DIR/$source_input"
    fi

    if [[ ! -d "$source_dir" ]]; then
        echo "ERROR: Source directory does not exist."
        write_log "BACKUP FAILED - Source directory missing"
        return
    fi

    if [[ ! -r "$source_dir" ]]; then
        echo "ERROR: Source directory is not readable."
        write_log "BACKUP FAILED - Source not readable"
        return
    fi

    read -r -p "Enter backup destination (default: backups): " destination

    if [[ -z "$destination" ]]; then
        destination="$BACKUP_DIR"
    elif [[ "$destination" = /* ]]; then
        :
    else
        destination="$PROJECT_DIR/$destination"
    fi

    if [[ "$destination" == "$source_dir" || "$destination" == "$source_dir/"* ]]; then
        echo "ERROR: Backup destination cannot be inside source."
        write_log "BACKUP FAILED - Invalid destination"
        return
    fi

    mkdir -p "$destination" || {
        echo "ERROR: Cannot create backup destination."
        return
    }

    folder_name="$(basename "$source_dir")"
    timestamp="$(date '+%Y%m%d_%H%M%S')"

    archive="$destination/${folder_name}_${timestamp}.tar.gz"

    echo
    echo "Creating backup..."

    if tar -czf "$archive" -C "$(dirname "$source_dir")" "$folder_name"; then

        if gzip -t "$archive" && tar -tzf "$archive" > /dev/null; then

            echo
            echo "BACKUP SUCCESSFUL!"
            echo "Archive: $archive"
            echo "Created: $(date)"

            write_log "BACKUP SUCCESS - $archive"

        else
            echo "ERROR: Backup verification failed."
            write_log "BACKUP FAILED - Verification error"
        fi

    else
        echo "ERROR: Backup creation failed."
        write_log "BACKUP FAILED - tar error"
    fi
}

# Function to restore backup
restore_backup() {

    echo
    echo "========== RESTORE BACKUP =========="

    read -r -p "Enter backup folder (default: backups): " backup_input

    if [[ -z "$backup_input" ]]; then
        backup_folder="$BACKUP_DIR"
    elif [[ "$backup_input" = /* ]]; then
        backup_folder="$backup_input"
    else
        backup_folder="$PROJECT_DIR/$backup_input"
    fi

    if [[ ! -d "$backup_folder" ]]; then
        echo "ERROR: Backup folder not found."
        return
    fi

    shopt -s nullglob
    archives=("$backup_folder"/*.tar.gz)
    shopt -u nullglob

    if [[ ${#archives[@]} -eq 0 ]]; then
        echo "No backup archives found."
        return
    fi

    echo
    echo "Available Backups:"

    for i in "${!archives[@]}"; do
        echo "$((i+1)). $(basename "${archives[$i]}")"
    done

    read -r -p "Choose backup number: " choice

    if [[ ! "$choice" =~ ^[0-9]+$ ]] ||
       (( choice < 1 || choice > ${#archives[@]} )); then
        echo "ERROR: Invalid selection."
        return
    fi

    archive="${archives[$((choice-1))]}"

    echo
    echo "Checking archive integrity..."

    if ! gzip -t "$archive" || ! tar -tzf "$archive" > /dev/null; then
        echo "ERROR: Invalid or corrupted archive."
        write_log "RESTORE FAILED - Invalid archive"
        return
    fi

    read -r -p "Enter restore destination (default: restored): " output

    if [[ -z "$output" ]]; then
        output="$RESTORE_DIR"
    elif [[ "$output" = /* ]]; then
        :
    else
        output="$PROJECT_DIR/$output"
    fi

    mkdir -p "$output" || {
        echo "ERROR: Cannot create restore destination."
        return
    }

    folder_name="$(basename "$archive" .tar.gz)"
    original_name="${folder_name%_*}"
    original_name="${original_name%_*}"

    timestamp="$(date '+%Y%m%d_%H%M%S')"
    restore_path="$output/${original_name}_restored_$timestamp"

    if [[ -e "$restore_path" ]]; then
        echo "ERROR: Restore destination already exists."
        return
    fi

    mkdir -p "$restore_path"

    echo "Restoring files..."

    if tar -xzf "$archive" -C "$restore_path" --strip-components=1; then

        echo
        echo "RESTORATION SUCCESSFUL!"
        echo "Restored location: $restore_path"

        echo
        echo "Restored contents:"
        find "$restore_path" -type f

        write_log "RESTORE SUCCESS - $archive -> $restore_path"

    else
        echo "ERROR: Restoration failed."
        rmdir "$restore_path" 2>/dev/null
        write_log "RESTORE FAILED - Extraction error"
    fi
}

# Main menu
while true
do

    echo
    echo "======================================"
    echo "       FILE BACKUP AND RESTORE"
    echo "======================================"
    echo "1. Create Backup"
    echo "2. Restore Backup"
    echo "3. View Activity Log"
    echo "4. Exit"
    echo "======================================"

    read -r -p "Enter your choice: " choice

    case "$choice" in

        1)
            create_backup
            ;;

        2)
            restore_backup
            ;;

        3)
            echo
            echo "========== ACTIVITY LOG =========="
            if [[ -s "$LOG_FILE" ]]; then
                cat "$LOG_FILE"
            else
                echo "No activity recorded yet."
            fi
            ;;

        4)
            echo "Exiting Backup Module."
            break
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;

    esac

done

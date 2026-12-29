#!/usr/bin/env bash

OG_PATH=/home/shared/git/amoghkshirsagar13/device-programming/boards
declare BOARD
declare SKETCH

list_needs()
{
    local FILES_TO_LIST=$1
    ls -1 "$FILES_TO_LIST" | nl
}

list_needs_with_input()
{
    local FILES_TO_LIST=$1
    echo "╠════════════════════════════════════════════════╣"
    ls -1 "$FILES_TO_LIST" | nl
    # export file_count=$(find $FILES_TO_LIST -maxdepth 1 -type f | wc -l)
    echo "0. exit to main menu"
    echo "00. exit"
    echo "╠════════════════════════════════════════════════╣"

    read -p "Enter your choice: " CHOICE
    case "$CHOICE" in
        0)
            show_start_menu
            ;;
        00)
            echo "Exiting..."
            exit 0
            ;;
    esac
}

check_board_choice()
{
    local BOARD_CHOICE=$1
    case "$BOARD_CHOICE" in
        B[0-9]*)
            
            local idx="${BOARD_CHOICE:1}"

            if [[ ! "$idx" =~ ^[1-9][0-9]*$ ]]; then
                echo "Invalid board choice."
                return 1
            fi

            local -a entries=("$OG_PATH"/*)
            local count=${#entries[@]}
            if (( count == 1 && ! -e "${entries[0]}" )); then
                count=0
            fi

            if (( idx >= 1 && idx <= count )); then
                echo "Board B${idx} selected."
                ls -1 "$OG_PATH" | sed -n "${idx}p"
                BOARD=$(ls -1 "$OG_PATH" | sed -n "${idx}p")
                choose_sketch "$BOARD"
            else
                echo "Board B${idx} is out of range (1-${count})."
            fi
            ;;
        S)
            choose_sketch "$BOARD"
            ;;
        0)
            echo "Returning to main menu."
            show_start_menu
            ;;
        00)
            exit 0;;
        *)
            echo "Invalid board choice."
            ;;
    esac
}

check_sketch_choice()
{
    local SKETCH_CHOICE=$1
    local BOARD=$2
    case "$SKETCH_CHOICE" in
        S[0-9]*)
            
            local idx="${SKETCH_CHOICE:1}"

        if [[ ! "$idx" =~ ^[1-9][0-9]*$ ]]; then
            echo "Invalid sketch choice."
            return 1
        fi

        local -a entries=("$OG_PATH/$BOARD/sketches"/*)
        local count=${#entries[@]}
        if (( count == 1 && ! -e "${entries[0]}" )); then
            count=0
        fi

        if (( idx >= 1 && idx <= count )); then
            echo "Sketch S${idx} selected."
            ls -1 "$OG_PATH/$BOARD/sketches" | sed -n "${idx}p"
            SKETCH="$(ls -1 "$OG_PATH/$BOARD/sketches" | sed -n "${idx}p")"
        else
            echo "Sketch S${idx} is out of range (1-${count})."
        fi
        ;;
    T)
        choose_task
        ;;
    0)
        echo "Returning to main menu."
        show_start_menu
        ;;
    00)
        exit 0;;
    *)
        echo "Invalid sketch choice."
        ;;
    esac
}

install_dependencies() {
    echo "Installing dependencies..."
    python3 -m pip install platformio
    pio update
    pio upgrade
}

install_project() {
    echo "Installing project..."
    pio pkg install -d "$OG_PATH/$BOARD/sketches/$SKETCH" -e "$SKETCH"
}

build_project() {
    echo "Building project..."
    pio run -d "$OG_PATH/$BOARD/sketches/$SKETCH" -e "$SKETCH"
}

upload_project() {
    echo "Uploading project..."
    pio run -d "$OG_PATH/$BOARD/sketches/$SKETCH" -e "$SKETCH" --target upload
}

choose_board()
{
    clear
    echo "╔════════════════════════════════════════════════╗"
    echo "║                Choose Board                    ║"
    echo "╠════════════════════════════════════════════════╣"
    list_needs $OG_PATH
    echo "0. exit to main menu"
    echo "00. exit"
    echo "╚════════════════════════════════════════════════╝"
    read -p "Enter board choice (B+number): " BOARD_CHOICE
    check_board_choice "$BOARD_CHOICE"
}

choose_sketch()
{
    clear
    local BOARD=$1
    echo "╔════════════════════════════════════════════════╗"
    echo "║                Choose Sketch                   ║"
    echo "╠════════════════════════════════════════════════╣"
    echo "$BOARD"
    echo "╠════════════════════════════════════════════════╣"
    list_needs $OG_PATH/"$BOARD"/sketches
    echo "T. Choose Task"
    echo "0. exit to main menu"
    echo "00. exit"
    echo "╚════════════════════════════════════════════════╝"
    read -p "Enter sketch choice (S+number): " SKETCH_CHOICE
    check_sketch_choice "$SKETCH_CHOICE" "$BOARD"
}

choose_task()
{
    clear
        echo "╔════════════════════════════════════════════════╗"
        echo "║                Choose Task                     ║"
        echo "╠════════════════════════════════════════════════╣"
        echo "║   [1] Install Dependencies                     ║"
        echo "║   [2] Install Project                          ║"
        echo "║   [3] Build                                    ║"
        echo "║   [4] Upload                                   ║"
        echo "║   [0] Return to Main Menu                      ║"
        echo "║   [00] Exit                                    ║"
        echo "╚════════════════════════════════════════════════╝"
        read -rp "Choice: " choice

        case "$choice" in
            1) install_dependencies ;;
            2) install_project ;;
            3) build_project ;;
            4) upload_project ;;
            0) show_start_menu ;;
            00) exit 0;;
            *) err "unknown option: $choice" ;;
        esac
}

show_start_menu()
{
    clear
    while true; do
        clear
        echo "╔════════════════════════════════════════════════╗"
        echo "║                Start Menu                      ║"
        echo "╠════════════════════════════════════════════════╣"
        echo "║  [ ARDUINO ]                                   ║"
        echo "║                                                ║"
        echo "║   [1] list all boards                          ║"
        echo "║   [2] list all sketches                        ║"
        echo "║   [3] choose board                             ║"
        echo "║     -> choose sketch                           ║"
        echo "║   [4] choose sketch                            ║"
        echo "║   [5] choose task                              ║"
        echo "║     -> install/build/upload                    ║"
        echo "║   [0] exit                                     ║"
        echo "║                                                ║"
        echo "╠════════════════════════════════════════════════╣"
        echo "║Active: selected $BOARD/$SKETCH"
        echo "╚════════════════════════════════════════════════╝"

        read -p "Enter your choice: " CHOICE
        case "$CHOICE" in
            1)
                clear
                echo "╔════════════════════════════════════════════════╗"
                echo "║                 BOARDS                         ║"
                echo "╠════════════════════════════════════════════════╣"
                list_needs_with_input $OG_PATH
                ;;
            2)
                if [[ -z "${BOARD:-}" ]]; then
                    echo "choose a board first"
                else
                clear
                echo "╔════════════════════════════════════════════════╗"
                echo "║                SKETCHES                        ║"
                echo "╠════════════════════════════════════════════════╣"
                echo "$BOARD"
                list_needs_with_input $OG_PATH/"$BOARD"/sketches
                fi
                ;;
            3)
                clear
                choose_board
                ;;
            4)
                if [[ -z "${BOARD:-}" ]]; then
                clear
                echo "choose a board first"
                else
                    choose_sketch "$BOARD"
                fi
                ;;
            5)
                if [[ -z "${BOARD:-}" || -z "${SKETCH:-}" ]]; then
                    clear
                    echo "choose a board and sketch first"
                else
                choose_task
                fi
                ;;
            0)
                clear
                break;;
            *)
                clear
                echo "Invalid choice."
                ;;
        esac
    done 
}

show_start_menu
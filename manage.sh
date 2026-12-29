#!/bin/bash

menu() {
    echo "----------------------------------------------------------------"
    echo "---    MAIN MENU"
    echo "----------------------------------------------------------------"
    echo "1. Board and Sketch menu"
    echo "2. Project Actions menu"
    echo "q. Quit"
}

listBoards() {
    local -a boards
    mapfile -t boards < <(ls -1 "boards")
    echo "----------------------------------------------------------------"
    echo "Available Boards:"
    echo "----------------------------------------------------------------"
    for index in "${!boards[@]}"; do
        echo "${index}. ${boards[$index]}"
    done
    echo "----------------------------------------------------------------"
}

boardAndSketchMenu() {
    clear
    echo "----------------------------------------------------------------"
    echo "--- Board and Sketch Menu"
    echo "----------------------------------------------------------------"
    echo "1. List Boards"
    echo "2. List Sketches"
    echo "3. Select Board"
    echo "4. Select Sketch"
    echo "b. Back to Main Menu"

    read -p "Enter your choice: " USERINPUT

    if [ "$USERINPUT" = "1" ]; then
        listBoards
    elif [ "$USERINPUT" = "2" ]; then
        listSketches
    elif [ "$USERINPUT" = "3" ]; then
        selectBoard
    elif [ "$USERINPUT" = "4" ]; then
        selectSketch
    elif [ "$USERINPUT" = "b" ]; then
        menu
    else
        echo "Invalid choice. Please try again."
    fi
}

USERINPUT="x"
while [ $USERINPUT != "q" ]; do
    menu
    read -p "Enter your choice: " USERINPUT
    if [ "$USERINPUT" = "1" ]; then
        boardAndSketchMenu
    elif [ "$USERINPUT" = "2" ]; then
        projectActionsMenu
    elif [ "$USERINPUT" = "q" ]; then
        echo "Exiting..."
        exit 0
    else
        echo "Invalid choice. Please try again."
    fi
done



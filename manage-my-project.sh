#!/usr/bin/env bash

list_needs()
{
    local FILES_TO_LIST=$1
    ls -l "$FILES_TO_LIST"
}

# --- help / version (rules 4 + 5) ----------------------------------------------
show_help() {
    cat <<EOF
${SCRIPT_NAME} ${SCRIPT_VERSION} - installer/updater for OpenCode (Rune)
Usage: ${SCRIPT_NAME} [options]
Options:
  -h, --help        show this help and exit
  -i, --install     install dependencies and project
  -b, --build       build project
  -u, --upload      upload project to device
EOF
}

SKETCHNAME2="drone-4-motor-test"
PROJECT2="/home/shared/git/amoghkshirsagar13/device-programming/boards/uPesy-wroom-esp32-devkit/sketches/drone-4-motor-test"

install_dependencies() {
    echo "Installing dependencies..."
    python3 -m pip install platformio
    pio update
    pio upgrade
}

install_project() {
    echo "Installing project..."
    pio pkg install -d "$PROJECT2" -e $SKETCHNAME2
}

build_project() {
    echo "Building project..."
    pio run -d "$PROJECT2" -e $SKETCHNAME2
}

upload_project() {
    echo "Uploading project..."
    pio run -d "$PROJECT2" -e $SKETCHNAME2 --target upload
}


parse_args() {
    while [ $# -gt 0 ]; do
        case "$1" in
            -h|--help)     show_help; exit 0 ;;
            -i|--install)  install_dependencies; install_project; exit 0 ;;
            -b|--build)     build_project; exit 0 ;;
            -u|--upload)    upload_project; exit 0 ;;
            *) err "unknown option: $1 (see --help)"; exit 2 ;;
        esac
        shift
    done
}
echo "Parsing command line arguments..."

parse_args "$@"

# device-programming

###
Use test-bash-script to get a interface to build and upload files (given it has 755 access)
###

```bash
./test-bash-script.sh
```

```bash
# Installs PlatformIO
python3 -m pip install platformio
```

```bash
# Sets a variable in shell with name/key as PROJECT
PROJECT="/home/shared/git/amoghkshirsagar13/device-programming/boards/uPesy-wroom-esp32-devkit/sketches/drone-motor-test"
```

```bash
# Install the project’s PlatformIO dependencies (ESP32 platform, Arduino framework, and toolchain)
pio pkg install -d "$PROJECT" -e drone-motor-test
```

```bash
# Compile: PlatformIO’s normal build compiles the project / Build: This is the same command—PlatformIO doesn’t have a separate compile-only versus build command:
pio run -d "$PROJECT" -e drone-motor-test
```

```bash
# Upload to the connected board (PlatformIO will try to detect its serial port):
pio run -d "$PROJECT" -e drone-motor-test -t upload
```

```bash
# Monitor speed can be overridden directly when opening the serial monitor:
pio device monitor -d "$PROJECT" -e drone-motor-test -b 57600
```
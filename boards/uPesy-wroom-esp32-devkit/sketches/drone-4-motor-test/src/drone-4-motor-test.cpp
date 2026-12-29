#include <Arduino.h>
#include "drone-4-motor-test.hpp"

// // Motor A pins
// const int PWMA = 22;
// const int AIN1 = 21; // 4
// const int AIN2 = 19; // 5

// // Motor B pins
// const int BIN1 = 18; // 7
// const int BIN2 = 23;

// // Motor C pins
// const int CIN1 = 14; // 8
// const int CIN2 = 27; // 9

// // Motor D pins
// const int DIN1 = 13; // 10
// const int DIN2 = 25; // 11

// Motor A pins
const int PWMA = 22;
// const int CIN1 = 21; // 4
// const int CIN2 = 19; // 5

// // Motor B pins
// const int DIN1 = 18; // 7
// const int DIN2 = 23;

// // Motor C pins
const int AIN1 = 14; // 8
const int AIN2 = 27; // 9

// Motor D pins
const int BIN1 = 13; // 10
const int BIN2 = 25; // 11

// Standby pin
const int STBY = 2;

void setup() {
  Serial.begin(115200);
  Serial.println("[setup] Starting motor test");

  pinMode(PWMA, OUTPUT);

  pinMode(AIN1, OUTPUT);
  pinMode(AIN2, OUTPUT);
  pinMode(BIN1, OUTPUT);
  pinMode(BIN2, OUTPUT);
  
  // pinMode(CIN1, OUTPUT);
  // pinMode(CIN2, OUTPUT);
  // pinMode(DIN1, OUTPUT);
  // pinMode(DIN2, OUTPUT);

  pinMode(STBY, OUTPUT);

  // Enable the motor driver
  digitalWrite(STBY, HIGH);
  Serial.println("[setup] Motor driver enabled");
}

void loop() {
  Serial.println("[loop] Forward motor test");
  // Spin both motors forward at ~60% speed (150/255)
  driveMotor(AIN1, AIN2, PWMA, 150, true);
  driveMotor(BIN1, BIN2, PWMA, 150, true);
  // driveMotor(CIN1, CIN2, PWMA, 150, true);
  // driveMotor(DIN1, DIN2, PWMA, 150, true);
  delay(2000);

  Serial.println("[loop] Braking");
  // Brake both motors
  driveMotor(AIN1, AIN2, PWMA, 0, true);
  driveMotor(BIN1, BIN2, PWMA, 0, true);
  // driveMotor(CIN1, CIN2, PWMA, 0, true);
  // driveMotor(DIN1, DIN2, PWMA, 0, true);
  delay(1000);

  Serial.println("[loop] Reverse motor test");
  // Spin both motors in reverse at ~60% speed
  driveMotor(AIN1, AIN2, PWMA, 150, false);
  driveMotor(BIN1, BIN2, PWMA, 150, false);
  // driveMotor(CIN1, CIN2, PWMA, 150, false);
  // driveMotor(DIN1, DIN2, PWMA, 150, false);
  delay(2000);

  Serial.println("[loop] Braking");
  // Brake both motors
  driveMotor(AIN1, AIN2, PWMA, 0, true);
  driveMotor(BIN1, BIN2, PWMA, 0, true);
  // driveMotor(CIN1, CIN2, PWMA, 0, true);
  // driveMotor(DIN1, DIN2, PWMA, 0, true);
  delay(1000);

  Serial.println("[loop] Cycle complete");
}

void driveMotor(int in1, int in2, int pwm, int speed, bool forward) {
  if (speed == 0) {
    digitalWrite(in1, LOW);
    digitalWrite(in2, LOW);
  } else if (forward) {
    digitalWrite(in1, HIGH);
    digitalWrite(in2, LOW);
  } else {
    digitalWrite(in1, LOW);
    digitalWrite(in2, HIGH);
  }
  analogWrite(pwm, speed);
}
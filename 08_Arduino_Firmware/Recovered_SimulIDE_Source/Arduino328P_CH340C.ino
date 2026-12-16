#include <Arduino.h>

void setup() {
  pinMode(LED_BUILTIN, OUTPUT); // PB5 / Arduino D13 / DIP-28 pin 19
  Serial.begin(115200);
  Serial.println(F("BOOT_OK"));
}

void loop() {
  digitalWrite(LED_BUILTIN, HIGH);
  delay(500);
  digitalWrite(LED_BUILTIN, LOW);
  delay(500);
  if (Serial.available() > 0) {
    (void)Serial.read();
    Serial.println(F("RX_OK"));
  }
}

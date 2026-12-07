// Three LEDs each require a series 220–330 ohm resistor.
const byte redPin = 10, yellowPin = 9, greenPin = 8;
void allOff() {
  digitalWrite(redPin, LOW);
  digitalWrite(yellowPin, LOW);
  digitalWrite(greenPin, LOW);
}
void setup() {
  pinMode(redPin, OUTPUT);
  pinMode(yellowPin, OUTPUT);
  pinMode(greenPin, OUTPUT);
  allOff();
}
void loop() {
  allOff(); digitalWrite(greenPin, HIGH); delay(5000);
  allOff(); digitalWrite(yellowPin, HIGH); delay(2000);
  allOff(); digitalWrite(redPin, HIGH); delay(5000);
}

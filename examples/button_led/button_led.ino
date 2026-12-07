// Button D2 to GND, internal pullup; onboard D13 LED.
const byte buttonPin = 2, ledPin = LED_BUILTIN;
void setup() {
  pinMode(buttonPin, INPUT_PULLUP);
  pinMode(ledPin, OUTPUT);
}
void loop() {
  digitalWrite(ledPin, digitalRead(buttonPin) == LOW ? HIGH : LOW);
  delay(15);
}

const int F1 = 27;
const int F2 = 26;
const int RELE = 25;

void setup() {
  Serial.begin(115200);
  pinMode(F1, INPUT_PULLUP);
  pinMode(F2, INPUT_PULLUP);
  pinMode(RELE, OUTPUT);
  digitalWrite(RELE, HIGH);
}

void loop() {
  int deposito = digitalRead(F1);
  int bebedero = digitalRead(F2);

  if (deposito == LOW) {
    digitalWrite(RELE, HIGH);
    Serial.println("DEPOSITO SIN AGUA");
  }
  else if (bebedero == LOW) {
    digitalWrite(RELE, LOW);
    Serial.println("BOMBA ENCENDIDA");
  }
  else {
    digitalWrite(RELE, HIGH);
    Serial.println("BEBEDERO LLENO");
  }

  delay(500);
}

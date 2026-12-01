#include <Wire.h>
#include <LiquidCrystal_I2C.h>
#include <Servo.h>

LiquidCrystal_I2C lcd(0x27, 16, 2);
Servo tapa;

const int BOTON_ON = 2;
const int BOTON_TIEMPO = 3;
const int SERVO = 9;

int tiempo = 10;
bool iniciado = false;
bool alimentando = false;

unsigned long anterior = 0;
unsigned long inicioComida = 0;

bool estadoAnteriorON = HIGH;
bool estadoAnteriorTiempo = HIGH;

void setup() {
  pinMode(BOTON_ON, INPUT_PULLUP);
  pinMode(BOTON_TIEMPO, INPUT_PULLUP);

  tapa.attach(SERVO);
  tapa.write(0);

  lcd.init();
  lcd.backlight();

  lcd.setCursor(0, 0);
  lcd.print("POLLI SMART");
  lcd.setCursor(0, 1);
  lcd.print("SISTEMA LISTO");

  delay(1500);
  actualizarPantalla();
}

void loop() {
  bool botonON = digitalRead(BOTON_ON);
  bool botonTiempo = digitalRead(BOTON_TIEMPO);

  // Boton D2: iniciar o pausar
  if (estadoAnteriorON == HIGH && botonON == LOW) {
    iniciado = !iniciado;
    anterior = millis();
    delay(180);
  }

  // Boton D3: agregar 10 segundos
  if (!iniciado && !alimentando &&
      estadoAnteriorTiempo == HIGH && botonTiempo == LOW) {
    tiempo += 10;
    actualizarPantalla();
    delay(180);
  }

  estadoAnteriorON = botonON;
  estadoAnteriorTiempo = botonTiempo;

  // Cuenta regresiva
  if (iniciado && !alimentando) {
    if (millis() - anterior >= 1000) {
      anterior += 1000;

      if (tiempo > 0) {
        tiempo--;
      }

      actualizarPantalla();

      // Al llegar a cero
      if (tiempo == 0) {
        iniciado = false;
        alimentando = true;

        tapa.write(90);
        inicioComida = millis();

        lcd.clear();
        lcd.setCursor(0, 0);
        lcd.print("DANDO COMIDA");
      }
    }
  }

  // Mantener tapa abierta 7 segundos
  if (alimentando && millis() - inicioComida >= 7000) {
    tapa.write(0);
    alimentando = false;
    tiempo = 10;
    actualizarPantalla();
  }
}

void actualizarPantalla() {
  lcd.clear();
  lcd.setCursor(0, 0);
  lcd.print("POLLI SMART");

  lcd.setCursor(0, 1);
  lcd.print("Tiempo: ");
  lcd.print(tiempo);
  lcd.print(" seg");
}

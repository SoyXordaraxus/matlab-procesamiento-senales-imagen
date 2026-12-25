/* PRACTICA THEREMIN USANDO SENSORES
    Sensor 1 mano derecha: Controla el Tono notas
    Sensor 2 mano izquierda: Controla el volumen
*/
// --- Configuración de Pines ---
const int trigNotas = 9;   // Derecha
const int echoNotas = 10;

const int trigVol = 6;     // Izquierda
const int echoVol = 7;

const int pinBocina = 11;

// Variables
long duracion;
int distanciaNotas; // Mano derecha
int distanciaVol;   // Mano izquierda

// Variables para controlar el sonido
int miFrecuencia = 0; // Que tan agudo es
int miVolumen = 0;    // Que tan fuerte es 

void setup() {
  Serial.begin(9600);
  pinMode(trigNotas, OUTPUT);
  pinMode(echoNotas, INPUT);
  pinMode(trigVol, OUTPUT);
  pinMode(echoVol, INPUT);
  pinMode(pinBocina, OUTPUT);
}

void loop() {

  // 1. LEER SENSOR DERECHO NOTAS

  digitalWrite(trigNotas, LOW);
  delayMicroseconds(2);
  digitalWrite(trigNotas, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigNotas, LOW);
  
  duracion = pulseIn(echoNotas, HIGH);
  distanciaNotas = duracion * 0.034 / 2; 

  // LEER SENSOR IZQUIERDO VOLUMEN
  
  digitalWrite(trigVol, LOW);
  delayMicroseconds(2);
  digitalWrite(trigVol, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigVol, LOW);
  
  duracion = pulseIn(echoVol, HIGH);
  distanciaVol = duracion * 0.034 / 2; 

  //  notas mano derecha 

  
  if (distanciaNotas >= 5 && distanciaNotas < 10) {
    miFrecuencia = 523; // DO agudo
  }
  else if (distanciaNotas >= 10 && distanciaNotas < 15) {
    miFrecuencia = 493; // SI
  }
  else if (distanciaNotas >= 15 && distanciaNotas < 20) {
    miFrecuencia = 440; // LA
  }
  else if (distanciaNotas >= 20 && distanciaNotas < 25) {
    miFrecuencia = 392; // SOL
  }
  else if (distanciaNotas >= 25 && distanciaNotas < 30) {
    miFrecuencia = 349; // FA
  }
  else if (distanciaNotas >= 30 && distanciaNotas < 35) {
    miFrecuencia = 329; // MI
  }
  else if (distanciaNotas >= 35 && distanciaNotas <= 40) {
    miFrecuencia = 293; // RE grave
  }
  else {
    miFrecuencia = 0; // Si esta lejos frecuencia 0
  }



  //  Volumen mano Izquierda

  //  bajar el volumen 
  
  //  Muy cerca 5-10cm -> Silencio o muy bajito
  if (distanciaVol > 0 && distanciaVol < 10) {
    miVolumen = 0; // Silencio 
  }
  //  Cerca 10-20cm -> Volumen Bajo 10% de fuerza
  else if (distanciaVol >= 10 && distanciaVol < 20) {
    miVolumen = 5; 
  }
  // Medio 20-30cm -> Volumen Medio 30% de fuerza
  else if (distanciaVol >= 20 && distanciaVol < 30) {
    miVolumen = 15; 
  }
  // Lejos 30-40cm -> Volumen Alto 50% de fuerza
  else if (distanciaVol >= 30 && distanciaVol <= 50) {
    miVolumen = 50; 
  }
  else {
    // Si la mano izquierda esta muy lejos dejamos volumen al maximo
    miVolumen = 50;
  }

  // FABRICAR EL SONIDO 
  // Solo suena si hay nota Y hay volumen
  if (miFrecuencia > 0 && miVolumen > 0) {
    
    // creacion del volumen
    //1000000 microsegundos
    long periodo = 1000000 / miFrecuencia; // Cuanto dura la nota
    long tiempoEncendido = periodo * miVolumen / 100; // Cuanto tiempo pasa electricidad
    long tiempoApagado = periodo - tiempoEncendido;   // Cuanto tiempo es silencio
    
    // Repetimos esto varias veces rapido para que suene durante 20 milisegundos
    unsigned long momentoInicio = millis();
    
    while (millis() - momentoInicio < 20) {
      digitalWrite(pinBocina, HIGH);
      delayMicroseconds(tiempoEncendido);
      digitalWrite(pinBocina, LOW);
      delayMicroseconds(tiempoApagado);
    }
    
  } else {
    // Si no hay nota o el volumen es 0
    digitalWrite(pinBocina, LOW);
    delay(20); // Pausa pequeña si no estamos tocando
  }
}
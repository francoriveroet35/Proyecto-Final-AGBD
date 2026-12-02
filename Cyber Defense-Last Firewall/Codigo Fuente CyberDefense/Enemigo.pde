
class Enemigo {

  PVector posicion;

  int waypointActual = 0;
  int recompensa;
  float velocidad;
  float vida;
  float vidaMaxima;

  String tipo;
  boolean vivo = true;

  Mapa mapa;

  Enemigo(String tipo, int nivel, Mapa mapa) {

    this.tipo = tipo;
    this.mapa = mapa;

    PVector inicio = mapa.nodos.get(0);
    posicion = new PVector(inicio.x, inicio.y);

    if (tipo.equals("Virus")) {

      velocidad = min(1.8 + (nivel - 1) * 0.06, 3.0);
      vida = 180 + (nivel - 1) * 12;
      recompensa = 50;

    } else if (tipo.equals("Malware")) {

      velocidad = min(1.1 + (nivel - 1) * 0.04, 2.2);
      vida = 240 + (nivel - 1) * 20;
      recompensa = 80;

    } else {

      velocidad = min(1.3 + (nivel - 1) * 0.04, 2.0);
      vida = 300 + (nivel - 1) * 25;
      recompensa = 110;
    }

    vidaMaxima = vida;
  }

  boolean actualizar() {

    if (!vivo) return false;

    if (waypointActual >= mapa.nodos.size()) {
      return true;
    }

    PVector objetivo = mapa.nodos.get(waypointActual);

    float dx = objetivo.x - posicion.x;
    float dy = objetivo.y - posicion.y;

    float distanciaCuadrada = dx * dx + dy * dy;
    float velocidadCuadrada = velocidad * velocidad;

    if (distanciaCuadrada <= velocidadCuadrada) {

      posicion.x = objetivo.x;
      posicion.y = objetivo.y;

      waypointActual++;

      if (waypointActual >= mapa.nodos.size()) {
        return true;
      }

    } else {

      float distancia = sqrt(distanciaCuadrada);

      posicion.x += (dx / distancia) * velocidad;
      posicion.y += (dy / distancia) * velocidad;
    }

    return false;
  }

  void recibirDanio(float cantidad) {

    vida -= cantidad;

    if (vida <= 0) {
      vivo = false;
    }
  }

  void dibujar() {

    if (!vivo) return;

    noStroke();

    if (tipo.equals("Virus")) {

      fill(255, 40, 40, 45);
      ellipse(posicion.x, posicion.y, 42, 42);

      fill(120, 20, 30);
      ellipse(posicion.x, posicion.y, 30, 30);

      fill(255, 50, 70);
      ellipse(posicion.x, posicion.y, 22, 22);

      fill(255, 180, 180);
      ellipse(posicion.x, posicion.y, 9, 9);

      stroke(255, 70, 70);
      strokeWeight(3);

      line(posicion.x-14, posicion.y-8, posicion.x-20, posicion.y-14);
      line(posicion.x+14, posicion.y-8, posicion.x+20, posicion.y-14);
      line(posicion.x-14, posicion.y+8, posicion.x-20, posicion.y+14);
      line(posicion.x+14, posicion.y+8, posicion.x+20, posicion.y+14);

    } else if (tipo.equals("Malware")) {

      fill(255, 130, 0, 45);
      ellipse(posicion.x, posicion.y, 46, 46);

      rectMode(CENTER);

      fill(120, 60, 10);
      rect(posicion.x, posicion.y, 32, 32, 5);

      fill(255, 120, 0);
      rect(posicion.x, posicion.y, 24, 24, 4);

      fill(255, 220, 120);
      rect(posicion.x, posicion.y, 10, 10, 2);

      stroke(255, 160, 40);
      strokeWeight(3);

      line(posicion.x-16, posicion.y-8, posicion.x-21, posicion.y-8);
      line(posicion.x+16, posicion.y+8, posicion.x+21, posicion.y+8);
      line(posicion.x-8, posicion.y-16, posicion.x-8, posicion.y-21);
      line(posicion.x+8, posicion.y+16, posicion.x+8, posicion.y+21);

      rectMode(CORNER);

    } else {

      fill(255, 230, 0, 45);
      ellipse(posicion.x, posicion.y, 50, 50);

      fill(130, 110, 20);
      ellipse(posicion.x, posicion.y, 36, 36);

      fill(255, 220, 0);
      ellipse(posicion.x, posicion.y, 28, 28);

      fill(255, 255, 200);
      ellipse(posicion.x, posicion.y, 12, 12);

      stroke(255, 230, 50);
      strokeWeight(3);

      line(posicion.x-18, posicion.y, posicion.x-23, posicion.y);
      line(posicion.x+18, posicion.y, posicion.x+23, posicion.y);
      line(posicion.x, posicion.y-18, posicion.x, posicion.y-23);
      line(posicion.x, posicion.y+18, posicion.x, posicion.y+23);
    }

    noStroke();

    fill(70);
    rect(posicion.x - 15, posicion.y - 27, 30, 5);

    float ancho = constrain((vida / vidaMaxima) * 30, 0, 30);

    if (vida > vidaMaxima * 0.6) {
      fill(0, 255, 100);
    } else if (vida > vidaMaxima * 0.3) {
      fill(255, 180, 0);
    } else {
      fill(255, 50, 50);
    }

    rect(posicion.x - 15, posicion.y - 27, ancho, 5);

    strokeWeight(1);
  }
}

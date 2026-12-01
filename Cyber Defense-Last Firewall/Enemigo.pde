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

    posicion = mapa.nodos.get(0).copy();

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

    if (!vivo) {
      return false;
    }

    if (waypointActual >= mapa.nodos.size()) {
      return true;
    }

    PVector objetivo = mapa.nodos.get(waypointActual);

    PVector direccion = PVector.sub(objetivo, posicion);

    float distancia = direccion.mag();

    if (distancia <= velocidad) {

      posicion = objetivo.copy();
      waypointActual++;

      if (waypointActual >= mapa.nodos.size()) {
        return true;
      }

    } else {

      direccion.normalize();
      direccion.mult(velocidad);
      posicion.add(direccion);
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

  if (!vivo) {
    return;
  }

  noStroke();

  // =========================
  // VIRUS
  // =========================
  if (tipo.equals("Virus")) {

    // Aura
    fill(255, 40, 40, 45);
    ellipse(posicion.x, posicion.y, 42, 42);

    // Base
    fill(120, 20, 30);
    ellipse(posicion.x, posicion.y, 30, 30);

    // Cuerpo
    fill(255, 50, 70);
    ellipse(posicion.x, posicion.y, 22, 22);

    // Núcleo
    fill(255, 180, 180);
    ellipse(posicion.x, posicion.y, 9, 9);

    // Puntas digitales
    stroke(255, 70, 70);
    strokeWeight(3);

    line(posicion.x-14, posicion.y-8, posicion.x-20, posicion.y-14);
    line(posicion.x+14, posicion.y-8, posicion.x+20, posicion.y-14);
    line(posicion.x-14, posicion.y+8, posicion.x-20, posicion.y+14);
    line(posicion.x+14, posicion.y+8, posicion.x+20, posicion.y+14);

  }

  // =========================
  // MALWARE
  // =========================
  else if (tipo.equals("Malware")) {

    // Aura
    fill(255, 130, 0, 45);
    ellipse(posicion.x, posicion.y, 46, 46);

    // Base
    fill(120, 60, 10);
    rectMode(CENTER);
    rect(posicion.x, posicion.y, 32, 32, 5);

    // Cuerpo
    fill(255, 120, 0);
    rect(posicion.x, posicion.y, 24, 24, 4);

    // Núcleo
    fill(255, 220, 120);
    rect(posicion.x, posicion.y, 10, 10, 2);

    // Circuitos
    stroke(255, 160, 40);
    strokeWeight(3);

    line(posicion.x-16, posicion.y-8, posicion.x-21, posicion.y-8);
    line(posicion.x+16, posicion.y+8, posicion.x+21, posicion.y+8);
    line(posicion.x-8, posicion.y-16, posicion.x-8, posicion.y-21);
    line(posicion.x+8, posicion.y+16, posicion.x+8, posicion.y+21);

    rectMode(CORNER);

  }

  // =========================
  // TERCER ENEMIGO
  // =========================
  else {

    // Aura
    fill(255, 230, 0, 45);
    ellipse(posicion.x, posicion.y, 50, 50);

    // Base
    fill(130, 110, 20);
    ellipse(posicion.x, posicion.y, 36, 36);

    // Cuerpo
    fill(255, 220, 0);
    ellipse(posicion.x, posicion.y, 28, 28);

    // Núcleo
    fill(255, 255, 200);
    ellipse(posicion.x, posicion.y, 12, 12);

    // Detalles
    stroke(255, 230, 50);
    strokeWeight(3);

    line(posicion.x-18, posicion.y, posicion.x-23, posicion.y);
    line(posicion.x+18, posicion.y, posicion.x+23, posicion.y);
    line(posicion.x, posicion.y-18, posicion.x, posicion.y-23);
    line(posicion.x, posicion.y+18, posicion.x, posicion.y+23);
  }

  // =========================
  // BARRA DE VIDA
  // =========================

  noStroke();

  fill(70);
  rect(posicion.x - 15, posicion.y - 27, 30, 5);

  float ancho = map(vida, 0, vidaMaxima, 0, 30);
  ancho = constrain(ancho, 0, 30);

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

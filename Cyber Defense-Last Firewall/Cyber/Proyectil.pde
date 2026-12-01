class Proyectil {

  PVector posicion;

  Enemigo objetivo;

  float velocidad = 5;
  float danio;

  int tipo;

  boolean activo = true;

  Proyectil(float x, float y, Enemigo objetivo,
            float danio, int tipo) {

    posicion = new PVector(x, y);

    this.objetivo = objetivo;
    this.danio = danio;
    this.tipo = tipo;
  }

  void actualizar() {

    if (objetivo == null || !objetivo.vivo) {
      activo = false;
      return;
    }

    PVector direccion = PVector.sub(
      objetivo.posicion, posicion
    );

    float distancia = direccion.mag();

    if (distancia <= velocidad + 5) {

      objetivo.recibirDanio(danio);
      activo = false;

    } else {

      direccion.normalize();
      direccion.mult(velocidad);

      posicion.add(direccion);
    }
  }

  void dibujar() {

  if (!activo) {
    return;
  }

  noStroke();

  if (tipo == 1) {

    // Brillo exterior
    fill(0, 200, 255, 60);
    ellipse(posicion.x, posicion.y, 22, 22);

    // Brillo intermedio
    fill(0, 220, 255, 120);
    ellipse(posicion.x, posicion.y, 15, 15);

    // Cuerpo del proyectil
    fill(0, 180, 255);
    ellipse(posicion.x, posicion.y, 9, 9);

    // Centro luminoso
    fill(220, 255, 255);
    ellipse(posicion.x, posicion.y, 4, 4);

  } else {

    // Brillo exterior
    fill(255, 120, 0, 60);
    ellipse(posicion.x, posicion.y, 22, 22);

    // Brillo intermedio
    fill(255, 150, 30, 120);
    ellipse(posicion.x, posicion.y, 15, 15);

    // Cuerpo del proyectil
    fill(255, 100, 0);
    ellipse(posicion.x, posicion.y, 9, 9);

    // Centro luminoso
    fill(255, 240, 180);
    ellipse(posicion.x, posicion.y, 4, 4);
  }
}
}

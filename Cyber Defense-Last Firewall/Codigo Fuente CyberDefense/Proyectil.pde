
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

    float dx = objetivo.posicion.x - posicion.x;
    float dy = objetivo.posicion.y - posicion.y;

    float distanciaCuadrada = dx * dx + dy * dy;
    float limite = velocidad + 5;

    if (distanciaCuadrada <= limite * limite) {

      objetivo.recibirDanio(danio);
      activo = false;

    } else {

      float distancia = sqrt(distanciaCuadrada);

      posicion.x += (dx / distancia) * velocidad;
      posicion.y += (dy / distancia) * velocidad;
    }
  }

  void dibujar() {

    if (!activo) return;

    noStroke();

    if (tipo == 1) {

      fill(0, 200, 255, 60);
      ellipse(posicion.x, posicion.y, 22, 22);

      fill(0, 220, 255, 120);
      ellipse(posicion.x, posicion.y, 15, 15);

      fill(0, 180, 255);
      ellipse(posicion.x, posicion.y, 9, 9);

      fill(220, 255, 255);
      ellipse(posicion.x, posicion.y, 4, 4);

    } else {

      fill(255, 120, 0, 60);
      ellipse(posicion.x, posicion.y, 22, 22);

      fill(255, 150, 30, 120);
      ellipse(posicion.x, posicion.y, 15, 15);

      fill(255, 100, 0);
      ellipse(posicion.x, posicion.y, 9, 9);

      fill(255, 240, 180);
      ellipse(posicion.x, posicion.y, 4, 4);
    }
  }
}

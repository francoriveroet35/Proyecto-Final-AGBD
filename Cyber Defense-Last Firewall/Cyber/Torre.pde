class Torre {
  PVector posicion;

  float alcance;
  float danio;

  int cooldown;
  int contador = 0;

  int costo;
  int tipo;
  int nivel = 1;

  Juego juego;

  Torre(float x, float y, int tipo, Juego juego) {
    posicion = new PVector(x, y);

    this.tipo = tipo;
    this.juego = juego;

    if (tipo == 1) {
      alcance = 150;
      danio = 25;
      cooldown = 45;
      costo = 100;
    } else {
      alcance = 110;
      danio = 50;
      cooldown = 80;
      costo = 150;
    }
  }

  void actualizar() {
    contador++;

    if (contador >= cooldown) {
      Enemigo objetivo = encontrarObjetivo();

      if (objetivo != null) {
        juego.proyectiles.add(new Proyectil(
          posicion.x,
          posicion.y,
          objetivo,
          danio,
          tipo
        ));

        contador = 0;
      }
    }
  }

  Enemigo encontrarObjetivo() {
    Enemigo mejorObjetivo = null;
    float menorDistancia = alcance;

    for (Enemigo e : juego.enemigos) {
      if (e.vivo) {
        float distancia = dist(
          posicion.x,
          posicion.y,
          e.posicion.x,
          e.posicion.y
        );

        if (distancia <= menorDistancia) {
          menorDistancia = distancia;
          mejorObjetivo = e;
        }
      }
    }

    return mejorObjetivo;
  }

  void mejorar() {
    if (nivel >= 3) return;

    int precio = nivel * 100;

    if (juego.dinero >= precio) {
      juego.dinero -= precio;

      nivel++;
      danio *= 1.5;
      alcance += 25;
      cooldown = max(20, cooldown - 5);

      contador = 0;
    }
  }

  
void dibujar() {

  // Aro de alcance de torre seleccionada

  if (juego.torreElegida == this) {

    noFill();
    stroke(255, 255, 0);
    strokeWeight(2);

    ellipse(
      posicion.x,
      posicion.y,
      alcance * 2,
      alcance * 2
    );
  }

  rectMode(CENTER);
  noStroke();

  // TORRE ANTIVIRUS

  if (tipo == 1) {

    // Base

    fill(20, 60, 100);
    rect(posicion.x, posicion.y, 36, 36, 6);

    // Borde

    stroke(0, 220, 255);
    strokeWeight(2);
    noFill();
    rect(posicion.x, posicion.y, 30, 30, 4);

    // Cuerpo

    noStroke();
    fill(0, 150, 255);
    rect(posicion.x, posicion.y, 22, 22, 4);

    // Centro digital

    fill(180, 240, 255);
    rect(posicion.x, posicion.y, 10, 10, 3);

    // Detalles

    stroke(0, 220, 255);
    strokeWeight(2);

    line(posicion.x - 13, posicion.y,
         posicion.x - 8, posicion.y);

    line(posicion.x + 8, posicion.y,
         posicion.x + 13, posicion.y);

    line(posicion.x, posicion.y - 13,
         posicion.x, posicion.y - 8);

    line(posicion.x, posicion.y + 8,
         posicion.x, posicion.y + 13);
  }

  // TORRE FIREWALL

  else {

    // Base

    fill(100, 45, 20);
    rect(posicion.x, posicion.y, 36, 36, 5);

    // Cuerpo

    fill(220, 100, 30);
    rect(posicion.x, posicion.y, 28, 28, 5);

    // Centro

    fill(255, 180, 50);
    rect(posicion.x, posicion.y, 18, 18, 4);

    // Centro luminoso

    fill(255, 240, 170);
    rect(posicion.x, posicion.y, 8, 8, 2);

    // Detalles de proteccion

    stroke(255, 140, 40);
    strokeWeight(3);

    line(posicion.x - 14, posicion.y - 10,
         posicion.x - 7, posicion.y - 10);

    line(posicion.x + 7, posicion.y + 10,
         posicion.x + 14, posicion.y + 10);
  }

  // NIVEL

  fill(255);
  textAlign(CENTER);
  textSize(11);

  text("NIVEL " + nivel,
       posicion.x, posicion.y - 25);

  // BARRA DE RECARGA

  float progreso = constrain((float)contador / cooldown, 0, 1);

  fill(40);
  rect(posicion.x, posicion.y + 25, 36, 7);

  if (progreso >= 1) {
    fill(0, 255, 100);
  } else {
    fill(255, 200, 0);
  }

  rectMode(CORNER);

  rect(
    posicion.x - 18,
    posicion.y + 21.5,
    36 * progreso,
    7
  );

  rectMode(CORNER);
  textAlign(LEFT);
  strokeWeight(1);
}

}

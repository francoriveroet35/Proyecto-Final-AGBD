class Mapa {

  ArrayList<PVector> nodos;

  Mapa() {

    nodos = new ArrayList<PVector>();

    nodos.add(new PVector(50, 230));
    nodos.add(new PVector(300, 230));
    nodos.add(new PVector(300, 500));
    nodos.add(new PVector(800, 500));
    nodos.add(new PVector(800, 280));
    nodos.add(new PVector(1150, 280));
  }

  void dibujar(int vidas) {

    background(15, 20, 30);

    // CAMINO TECNOLOGICO

    // Borde exterior
    stroke(20, 30, 45);
    strokeWeight(64);
    noFill();

    beginShape();
    for (PVector n : nodos) {
      vertex(n.x, n.y);
    }
    endShape();

    // Base del camino
    stroke(50, 60, 80);
    strokeWeight(52);

    beginShape();
    for (PVector n : nodos) {
      vertex(n.x, n.y);
    }
    endShape();

    // Linea central
    stroke(100, 120, 150);
    strokeWeight(2);

    for (int i = 0; i < nodos.size() - 1; i++) {

      PVector a = nodos.get(i);
      PVector b = nodos.get(i + 1);

      line(a.x, a.y, b.x, b.y);
    }

    // Marcas tecnologicas

    stroke(0, 180, 255);
    strokeWeight(3);

    for (int i = 0; i < nodos.size() - 1; i++) {

      PVector a = nodos.get(i);
      PVector b = nodos.get(i + 1);

      float distancia = dist(a.x, a.y, b.x, b.y);

      for (float d = 80; d < distancia; d += 100) {

        float porcentaje = d / distancia;

        float x = lerp(a.x, b.x, porcentaje);
        float y = lerp(a.y, b.y, porcentaje);

        if (a.x == b.x) {
          line(x - 10, y, x + 10, y);
        } else {
          line(x, y - 10, x, y + 10);
        }
      }
    }

    strokeWeight(1);

    // CORE

    // Plataforma
    noStroke();
    fill(25, 35, 50);
    rectMode(CENTER);
    rect(1150, 280, 75, 75, 10);

    // Borde luminoso
    stroke(0, 180, 255);
    strokeWeight(2);
    noFill();
    rect(1150, 280, 65, 65, 8);

    // Nucleo exterior
    noStroke();
    fill(0, 100, 180);
    rect(1150, 280, 48, 48, 6);

    // Nucleo interior
    fill(0, 220, 255);
    rect(1150, 280, 30, 30, 4);

    // Brillo central
    fill(255);
    rect(1150, 280, 12, 12, 3);

    // Texto
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(11);
    text("CORE", 1150, 325);

    // BARRA DE VIDA DEL CORE

    // Fondo
    noStroke();
    fill(40);
    rect(1150, 338, 70, 8, 3);

    // Calculo de vida
    float porcentajeVida = constrain(vidas / 5.0, 0, 1);
    float anchoVida = 70 * porcentajeVida;

    // Color
    if (porcentajeVida > 0.6) {
      fill(0, 220, 120);
    } else if (porcentajeVida > 0.3) {
      fill(255, 180, 0);
    } else {
      fill(255, 60, 60);
    }

    // Barra proporcional
    if (anchoVida > 0) {
      rect(1150 - 35 + anchoVida / 2, 338,
           anchoVida, 8, 3);
    }

    // Borde
    noFill();
    stroke(180);
    strokeWeight(1);
    rect(1150, 338, 70, 8, 3);

    rectMode(CORNER);
    textAlign(LEFT);
    strokeWeight(1);
  }
}

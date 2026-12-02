class Mapa {

  ArrayList<PVector> nodos;
  PGraphics escenario;

  Mapa() {

    nodos = new ArrayList<PVector>();

    nodos.add(new PVector(50, 230));
    nodos.add(new PVector(300, 230));
    nodos.add(new PVector(300, 500));
    nodos.add(new PVector(800, 500));
    nodos.add(new PVector(800, 280));
    nodos.add(new PVector(1150, 280));

    // Crear el escenario una sola vez
    escenario = createGraphics(width, height);

    dibujarEscenario();
  }

  void dibujarEscenario() {

    escenario.beginDraw();

    escenario.background(15, 20, 30);

    // CAMINO TECNOLOGICO

    escenario.stroke(20, 30, 45);
    escenario.strokeWeight(64);
    escenario.noFill();

    escenario.beginShape();
    for (PVector n : nodos) {
      escenario.vertex(n.x, n.y);
    }
    escenario.endShape();

    // Base del camino
    escenario.stroke(50, 60, 80);
    escenario.strokeWeight(52);

    escenario.beginShape();
    for (PVector n : nodos) {
      escenario.vertex(n.x, n.y);
    }
    escenario.endShape();

    // Linea central
    escenario.stroke(100, 120, 150);
    escenario.strokeWeight(2);

    for (int i = 0; i < nodos.size() - 1; i++) {

      PVector a = nodos.get(i);
      PVector b = nodos.get(i + 1);

      escenario.line(a.x, a.y, b.x, b.y);
    }

    // Marcas tecnologicas
    escenario.stroke(0, 180, 255);
    escenario.strokeWeight(3);

    for (int i = 0; i < nodos.size() - 1; i++) {

      PVector a = nodos.get(i);
      PVector b = nodos.get(i + 1);

      float distancia = dist(a.x, a.y, b.x, b.y);

      for (float d = 80; d < distancia; d += 100) {

        float porcentaje = d / distancia;

        float x = lerp(a.x, b.x, porcentaje);
        float y = lerp(a.y, b.y, porcentaje);

        if (a.x == b.x) {
          escenario.line(x - 10, y, x + 10, y);
        } else {
          escenario.line(x, y - 10, x, y + 10);
        }
      }
    }

    // CORE
    escenario.noStroke();

    escenario.fill(25, 35, 50);
    escenario.rectMode(CENTER);
    escenario.rect(1150, 280, 75, 75, 10);

    escenario.stroke(0, 180, 255);
    escenario.strokeWeight(2);
    escenario.noFill();
    escenario.rect(1150, 280, 65, 65, 8);

    escenario.noStroke();
    escenario.fill(0, 100, 180);
    escenario.rect(1150, 280, 48, 48, 6);

    escenario.fill(0, 220, 255);
    escenario.rect(1150, 280, 30, 30, 4);

    escenario.fill(255);
    escenario.rect(1150, 280, 12, 12, 3);

    escenario.fill(255);
    escenario.textAlign(CENTER, CENTER);
    escenario.textSize(11);
    escenario.text("CORE", 1150, 325);

    escenario.endDraw();
  }

  void dibujar(int vidas) {

    // Mostrar el escenario guardado
    imageMode(CORNER);
    image(escenario, 0, 0);

    // BARRA DE VIDA DINAMICA

    pushStyle();

    rectMode(CENTER);

    noStroke();
    fill(40);
    rect(1150, 338, 70, 8, 3);

    float porcentajeVida = constrain(vidas / 5.0, 0, 1);
    float anchoVida = 70 * porcentajeVida;

    if (porcentajeVida > 0.6) {
      fill(0, 220, 120);
    } else if (porcentajeVida > 0.3) {
      fill(255, 180, 0);
    } else {
      fill(255, 60, 60);
    }

    if (anchoVida > 0) {
      rect(1150 - 35 + anchoVida / 2, 338,
           anchoVida, 8, 3);
    }

    noFill();
    stroke(180);
    strokeWeight(1);
    rect(1150, 338, 70, 8, 3);

    popStyle();
  }
}

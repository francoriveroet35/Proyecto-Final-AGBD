  class Juego {
  int estado = 0;
  int dinero = 300;
  int vidas = 10;

  int torreSeleccionada = 1;

  ArrayList<Enemigo> enemigos;
  ArrayList<Torre> torres;
  ArrayList<Proyectil> proyectiles;

  Mapa mapa;
  Menu menu;
  Oleada oleada;
  Interfaz interfaz;
  
  ConexionBD bd;

int idJugador = -1;
int idPartida = -1;

boolean resultadoGuardado = false;

String nombreJugador = "";

  Torre torreElegida = null;

  Juego(ConexionBD bd) {

    enemigos = new ArrayList<Enemigo>();
    torres = new ArrayList<Torre>();
    proyectiles = new ArrayList<Proyectil>();
    this.bd = bd;
    mapa = new Mapa();
    menu = new Menu(this);
    oleada = new Oleada(this);
    interfaz = new Interfaz(this);
  }

  void comenzar() {
    
    resultadoGuardado = false;

  javax.swing.JOptionPane ventana =
    new javax.swing.JOptionPane();

  nombreJugador = javax.swing.JOptionPane.showInputDialog(
    "Ingrese su nombre de jugador:"
  );

  // Si cancela, vuelve al menu
  if (nombreJugador == null) {
    estado = 0;
    return;
  }

  nombreJugador = nombreJugador.trim();

  // Validar nombre
  if (nombreJugador.isEmpty()) {

    javax.swing.JOptionPane.showMessageDialog(
      null,
      "Debe ingresar un nombre."
    );

    estado = 0;
    return;
  }

  if (nombreJugador.length() > 50) {

    javax.swing.JOptionPane.showMessageDialog(
      null,
      "El nombre no puede superar los 50 caracteres."
    );

    estado = 0;
    return;
  }

  // Buscar o crear jugador
  idJugador = bd.obtenerOCrearJugador(nombreJugador);

  if (idJugador == -1) {

    javax.swing.JOptionPane.showMessageDialog(
      null,
      "No se pudo registrar el jugador."
    );

    estado = 0;
    return;
  }

  // Registrar partida
  idPartida = bd.registrarPartida(idJugador);

  if (idPartida == -1) {

    javax.swing.JOptionPane.showMessageDialog(
      null,
      "No se pudo registrar la partida."
    );

    estado = 0;
    return;
  }

  // Reiniciar juego
  dinero = 300;
  vidas = 5;

  enemigos.clear();
  torres.clear();
  proyectiles.clear();

  oleada.reiniciar();

  estado = 1;

  oleada.iniciarOleada();

  println("Jugador: " + nombreJugador);
  println("ID jugador: " + idJugador);
  println("ID partida: " + idPartida);
}

  void actualizar() {

    if (estado != 1) {
      return;
    }

    oleada.actualizar();

    for (int i = enemigos.size() - 1; i >= 0; i--) {

      Enemigo e = enemigos.get(i);

      boolean llego = e.actualizar();

      if (llego) {

        vidas--;
        enemigos.remove(i);

      } else if (!e.vivo) {

        dinero += e.recompensa;
        enemigos.remove(i);
      }
    }

    for (int i = 0; i < torres.size(); i++) {
      torres.get(i).actualizar();
    }

    for (int i = proyectiles.size() - 1; i >= 0; i--) {

      Proyectil p = proyectiles.get(i);

      p.actualizar();

      if (!p.activo) {
        proyectiles.remove(i);
      }
    }

    if (vidas <= 0) {
      estado = 5;
      guardarResultado();
    }
  }

  void dibujar() {


for (Enemigo e : enemigos) {
  e.dibujar();
}
 
for (Proyectil p : proyectiles) {
  p.dibujar();
}

  if (estado == 0 || estado == 2 || estado == 6) {

    menu.dibujar();

  } else if (estado == 1 || estado == 3) {

    mapa.dibujar(vidas);

    for (Torre t : torres) {
      t.dibujar();
    }

    for (Enemigo e : enemigos) {
      e.dibujar();
    }

    for (Proyectil p : proyectiles) {
      p.dibujar();
    }

    dibujarPrevisualizacion();

    interfaz.dibujar();

    if (estado == 3) {
      interfaz.dibujarPausa();
    }

  } else if (estado == 4) {

    interfaz.dibujarVictoria();

  } else if (estado == 5) {

    interfaz.dibujarDerrota();
  }
}

  void mousePressed() {

  // MENU, INFORMACION Y RANKING
  if (estado == 0 || estado == 2 || estado == 6) {
    menu.mousePressed();
    return;
  }

  // JUEGO ACTIVO
  if (estado == 1) {

    // Boton Antivirus
    float yBotones = height - 100;

    if (mouseX > 50 && mouseX < 130 &&
        mouseY > yBotones - 35 &&
        mouseY < yBotones + 75) {

      torreSeleccionada = 1;
      torreElegida = null;
      return;
    }

    // Boton Firewall
    if (mouseX > 140 && mouseX < 220 &&
        mouseY > yBotones - 35 &&
        mouseY < yBotones + 75) {

      torreSeleccionada = 2;
      torreElegida = null;
      return;
    }

    // Boton Pausar
    if (mouseX > width - 190 &&
        mouseX < width - 10 &&
        mouseY > 20 && mouseY < 60) {

      estado = 3;
      return;
    }

    // Boton Mejorar
    if (torreElegida != null &&
        torreElegida.nivel < 3 &&
        mouseX > width/2 - 90 &&
        mouseX < width/2 + 90 &&
        mouseY > height - 75 &&
        mouseY < height - 35) {

      torreElegida.mejorar();
      return;
    }

    // Seleccionar torre existente
    for (Torre t : torres) {

      if (dist(mouseX, mouseY,
        t.posicion.x, t.posicion.y) < 25) {

        torreElegida = t;
        return;
      }
    }

    // Deseleccionar torre previamente seleccionada
    torreElegida = null;

    // Si no hay tipo de torre seleccionado, no colocar nada
    if (torreSeleccionada == 0) {
      return;
    }

    // Colocar torre
    if (posicionValida(mouseX, mouseY)) {

      int costo = 100;

      if (torreSeleccionada == 2) {
        costo = 200;
      }

      if (dinero >= costo) {

        torres.add(
          new Torre(mouseX, mouseY,
          torreSeleccionada, this)
        );

        dinero -= costo;
      }
    }

  // PAUSA
  } else if (estado == 3) {

    // Continuar
    if (mouseX > width/2 - 115 &&
        mouseX < width/2 + 115 &&
        mouseY > height/2 &&
        mouseY < height/2 + 50) {

      estado = 1;
      return;
    }

    // Menu principal
    if (mouseX > width/2 - 115 &&
        mouseX < width/2 + 115 &&
        mouseY > height/2 + 70 &&
        mouseY < height/2 + 120) {

      estado = 0;
      torreElegida = null;
      torreSeleccionada = 0;
      return;
    }

  // VICTORIA O DERROTA
  } else if (estado == 4 || estado == 5) {

    comenzar();
  }
}

void dibujarPrevisualizacion() {

  if (estado != 1 || torreElegida != null ||
      torreSeleccionada == 0) {
    return;
  }

  float alcance = 150;
  int costo = 100;

  if (torreSeleccionada == 2) {
    alcance = 110;
    costo = 150;
  }

  boolean posicionCorrecta = posicionValida(mouseX, mouseY);
  boolean dineroSuficiente = dinero >= costo;

  boolean puedeColocar = posicionCorrecta && dineroSuficiente;

  // Circulo de alcance

  noFill();

  if (puedeColocar) {
    stroke(0, 255, 100, 80);
  } else {
    stroke(255, 0, 0, 80);
  }

  strokeWeight(2);

  ellipse(mouseX, mouseY, alcance * 2, alcance * 2);

  // Color de la previsualizacion

  if (puedeColocar) {
    fill(0, 255, 100, 70);
  } else {
    fill(255, 0, 0, 100);
  }

  noStroke();
  rectMode(CENTER);

  // TORRE ANTIVIRUS

  if (torreSeleccionada == 1) {

    // Base

    fill(20, 60, 100, 180);
    rect(mouseX, mouseY, 36, 36, 6);

    // Borde

    stroke(0, 220, 255, 180);
    strokeWeight(2);
    noFill();
    rect(mouseX, mouseY, 30, 30, 4);

    // Cuerpo

    noStroke();
    fill(0, 150, 255, 180);
    rect(mouseX, mouseY, 22, 22, 4);

    // Centro digital

    fill(180, 240, 255, 200);
    rect(mouseX, mouseY, 10, 10, 3);

    // Detalles

    stroke(0, 220, 255, 180);
    strokeWeight(2);

    line(mouseX - 13, mouseY,
         mouseX - 8, mouseY);

    line(mouseX + 8, mouseY,
         mouseX + 13, mouseY);

    line(mouseX, mouseY - 13,
         mouseX, mouseY - 8);

    line(mouseX, mouseY + 8,
         mouseX, mouseY + 13);
  }

  // TORRE FIREWALL

  else {

    // Base

    fill(100, 45, 20, 180);
    rect(mouseX, mouseY, 36, 36, 5);

    // Cuerpo

    fill(220, 100, 30, 180);
    rect(mouseX, mouseY, 28, 28, 5);

    // Centro

    fill(255, 180, 50, 200);
    rect(mouseX, mouseY, 18, 18, 4);

    // Centro luminoso

    fill(255, 240, 170, 200);
    rect(mouseX, mouseY, 8, 8, 2);

    // Detalles de proteccion

    stroke(255, 140, 40, 180);
    strokeWeight(3);

    line(mouseX - 14, mouseY - 10,
         mouseX - 7, mouseY - 10);

    line(mouseX + 7, mouseY + 10,
         mouseX + 14, mouseY + 10);
  }

  // Indicador de posicion valida o invalida

  if (puedeColocar) {
    fill(0, 255, 100, 50);
  } else {
    fill(255, 0, 0, 70);
  }

  noStroke();
  rect(mouseX, mouseY, 42, 42, 5);

  rectMode(CORNER);
  strokeWeight(1);
}

  boolean posicionValida(float x, float y) {

    if (x < 25 || x > width - 25 ||
        y < 25 || y > height - 25) {

      return false;
    }

    PVector posicion = new PVector(x, y);

    for (int i = 0; i < mapa.nodos.size() - 1; i++) {

      PVector a = mapa.nodos.get(i);
      PVector b = mapa.nodos.get(i + 1);

      if (distanciaAsegmento(posicion, a, b) < 48) {
        return false;
      }
    }

    for (Torre t : torres) {

      if (dist(x, y,
        t.posicion.x, t.posicion.y) < 70) {

        return false;
      }
    }

    return true;
  }

  float distanciaAsegmento(PVector p, PVector a, PVector b) {

    PVector ab = PVector.sub(b, a);
    PVector ap = PVector.sub(p, a);

    float largo = ab.magSq();

    if (largo == 0) {
      return PVector.dist(p, a);
    }

    float proyeccion = ap.dot(ab) / largo;

    proyeccion = constrain(proyeccion, 0, 1);

    PVector punto = PVector.add(a, PVector.mult(ab, proyeccion)
    );

    return PVector.dist(p, punto);
  }
  void guardarResultado() {

  if (resultadoGuardado) return;

  if (idPartida == -1) return;

  String resultado;

  if (estado == 4) {
    resultado = "Victoria";
  } else if (estado == 5) {
    resultado = "Derrota";
  } else {
    return;
  }

  boolean guardado = bd.finalizarPartida(
    idPartida,
    resultado,
    oleada.numero,
    vidas,
    dinero
  );

  if (guardado) {

    println("RESULTADO GUARDADO: " + resultado);

    resultadoGuardado = true;

  }
}
}

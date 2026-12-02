import java.sql.DriverManager;
import java.io.*;
import java.util.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

class ConexionBD {

  java.sql.Connection conexion;

  String nombreBD = "cyberdefensedb";
  String usuario = "root";
  String clave = "";

  ConexionBD() {
  }

  boolean iniciar() {

    try {
      Class.forName("org.mariadb.jdbc.Driver");

      // Conectar al servidor
      java.sql.Connection servidor =
        DriverManager.getConnection(
          "jdbc:mariadb://localhost:3306/" + nombreBD + "?sslMode=disable",
          usuario,
          clave
        );

      java.sql.Statement st = servidor.createStatement();

      // Comprobar si existe la base
      java.sql.ResultSet rs = st.executeQuery(
        "SHOW DATABASES LIKE '" + nombreBD + "'"
      );

      boolean existe = rs.next();
      rs.close();

      if (!existe) {

        println("La base no existe. Creando...");

        st.executeUpdate(
          "CREATE DATABASE `" + nombreBD +
          "` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci"
        );

        st.close();
        servidor.close();

        conexion = DriverManager.getConnection(
          "jdbc:mariadb://localhost:3306/?sslMode=disable",
          usuario,
          clave
        );

        if (!importarRespaldo()) {
          cerrar();
          return false;
        }

        println("Base creada e importada correctamente.");

      } else {

        println("La base ya existe.");

        st.close();
        servidor.close();

        conexion = DriverManager.getConnection(
          "jdbc:mariadb://localhost:3306/" + nombreBD + "?sslMode=disable",
          usuario,
          clave
        );

        println("Conectado a la base existente.");
      }

      return true;

    } catch (Exception e) {

      println("Error al iniciar la base:");
      println(e.getMessage());

      return false;
    }
  }

  boolean importarRespaldo() {

    try {

      File archivo = new File(
        sketchPath("data/cyberdefensedb.sql")
      );

      if (!archivo.exists()) {
        println("No se encontró cyberdefensedb.sql");
        return false;
      }

      BufferedReader lector = new BufferedReader(
        new FileReader(archivo)
      );

      StringBuilder contenido = new StringBuilder();
      String linea;

      while ((linea = lector.readLine()) != null) {
        contenido.append(linea).append("\n");
      }

      lector.close();

      String sql = contenido.toString();

      // Eliminar DEFINER de procedimientos y vistas
      sql = sql.replaceAll(
        "DEFINER=`root`@`localhost`",
        ""
      );

      ArrayList<String> sentencias =
        separarSentencias(sql);

      java.sql.Statement st = conexion.createStatement();

      for (String sentencia : sentencias) {

        sentencia = sentencia.trim();

        if (!sentencia.isEmpty()) {
          st.execute(sentencia);
        }
      }

      st.close();

      return true;

    } catch (Exception e) {

      println("Error al importar:");
      println(e.getMessage());

      return false;
    }
  }

  ArrayList<String> separarSentencias(String sql) {

    ArrayList<String> sentencias =
      new ArrayList<String>();

    String delimitador = ";";
    StringBuilder actual = new StringBuilder();

    String[] lineas = sql.split("\n");

    for (String linea : lineas) {

      String texto = linea.trim();

      if (texto.toUpperCase().startsWith("DELIMITER ")) {

        delimitador = texto.substring(9).trim();
        continue;
      }

      actual.append(linea).append("\n");

      if (actual.toString().trim().endsWith(delimitador)) {

        String sentencia = actual.toString().trim();

        sentencia = sentencia.substring(
          0,
          sentencia.length() - delimitador.length()
        );

        sentencias.add(sentencia);
        actual.setLength(0);
      }
    }

    if (actual.toString().trim().length() > 0) {
      sentencias.add(actual.toString().trim());
    }

    return sentencias;
  }

  java.sql.Connection obtenerConexion() {
    return conexion;
  }

  void cerrar() {

    try {
      if (conexion != null) {
        conexion.close();
      }
    } catch (Exception e) {
      println(e.getMessage());
    }
  }

  int obtenerOCrearJugador(String nombre) {

    try {

      // Buscar jugador
      java.sql.PreparedStatement buscar =
        conexion.prepareStatement(
          "SELECT idJugador FROM jugador WHERE nombre = ?"
        );

      buscar.setString(1, nombre);

      java.sql.ResultSet rs = buscar.executeQuery();

      if (rs.next()) {

        int id = rs.getInt("idJugador");

        rs.close();
        buscar.close();

        return id;
      }

      rs.close();
      buscar.close();

      // Crear jugador
      java.sql.PreparedStatement insertar =
        conexion.prepareStatement(
          "INSERT INTO jugador(nombre) VALUES(?)",
          java.sql.Statement.RETURN_GENERATED_KEYS
        );

      insertar.setString(1, nombre);
      insertar.executeUpdate();

      java.sql.ResultSet claves =
        insertar.getGeneratedKeys();

      int idJugador = -1;

      if (claves.next()) {
        idJugador = claves.getInt(1);
      }

      claves.close();
      insertar.close();

      return idJugador;

    } catch (Exception e) {

      println("Error al registrar jugador:");
      println(e.getMessage());

      return -1;
    }
  }

  int registrarPartida(int idJugador) {

    try {

      java.sql.PreparedStatement insertar =
        conexion.prepareStatement(
          "INSERT INTO partida(idJugador) VALUES(?)",
          java.sql.Statement.RETURN_GENERATED_KEYS
        );

      insertar.setInt(1, idJugador);
      insertar.executeUpdate();

      java.sql.ResultSet claves =
        insertar.getGeneratedKeys();

      int idPartida = -1;

      if (claves.next()) {
        idPartida = claves.getInt(1);
      }

      claves.close();
      insertar.close();

      return idPartida;

    } catch (Exception e) {

      println("Error al registrar partida:");
      println(e.getMessage());

      return -1;
    }
  }

  boolean finalizarPartida(
    int idPartida,
    String resultado,
    int oleadaMaxima,
    int vidasRestantes,
    int dineroFinal
  ) {

    try {

      java.sql.CallableStatement llamada =
        conexion.prepareCall(
          "{CALL RegistrarResultado(?,?,?,?,?)}"
        );

      llamada.setInt(1, idPartida);
      llamada.setString(2, resultado);
      llamada.setInt(3, oleadaMaxima);
      llamada.setInt(4, vidasRestantes);
      llamada.setInt(5, dineroFinal);

      llamada.execute();

      llamada.close();

      return true;

    } catch (Exception e) {

      println("Error al guardar resultado:");
      println(e.getMessage());

      return false;
    }
  }

  String[][] obtenerRanking() {

    String[][] ranking = new String[10][3];

    String sql =
      "SELECT j.nombre, r.tiempo, r.oleadaMaxima " +
      "FROM resultado r " +
      "INNER JOIN partida p ON r.idPartida = p.idPartida " +
      "INNER JOIN jugador j ON p.idJugador = j.idJugador " +
      "WHERE r.resultado = 'Victoria' " +
      "AND r.tiempo > 0 " +
      "ORDER BY r.tiempo ASC " +
      "LIMIT 10";

    try {

      PreparedStatement ps = conexion.prepareStatement(sql);
      ResultSet rs = ps.executeQuery();

      int i = 0;

      while (rs.next() && i < 10) {

        ranking[i][0] = rs.getString("nombre");
        ranking[i][1] = rs.getString("tiempo");
        ranking[i][2] = rs.getString("oleadaMaxima");

        i++;
      }

      rs.close();
      ps.close();

    } catch (SQLException e) {

      println("Error al obtener ranking: " + e.getMessage());
    }

    return ranking;
  }
}

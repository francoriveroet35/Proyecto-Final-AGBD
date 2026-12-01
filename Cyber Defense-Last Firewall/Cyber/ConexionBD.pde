import java.sql.*;
import java.io.*;
import java.util.*;

class ConexionBD {

  Connection conexion;

  String nombreBD = "cyberdefensedb";
  String usuario = "root";
  String clave = "";

  ConexionBD() {
  }

  boolean iniciar() {

    try {
      Class.forName("org.mariadb.jdbc.Driver");

      // Conectar al servidor, sin seleccionar una base
      Connection servidor = DriverManager.getConnection(
        "jdbc:mariadb://localhost:3306/",
        usuario,
        clave
      );

      Statement st = servidor.createStatement();

      // Comprobar si la base existe
      ResultSet rs = st.executeQuery(
        "SHOW DATABASES LIKE '" + nombreBD + "'"
      );

      boolean existe = rs.next();
      rs.close();

      if (!existe) {

        println("La base de datos no existe.");
        println("Creando base de datos...");

        st.executeUpdate(
          "CREATE DATABASE `" + nombreBD +
          "` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci"
        );

        st.close();
        servidor.close();

        // Conectar a la nueva base
        conexion = DriverManager.getConnection(
          "jdbc:mariadb://localhost:3306/" + nombreBD,
          usuario,
          clave
        );

        // Importar respaldo
        if (!importarRespaldo()) {
          cerrar();
          return false;
        }

        println("Base de datos creada e importada.");

      } else {

        println("La base de datos ya existe.");

        st.close();
        servidor.close();

        conexion = DriverManager.getConnection(
          "jdbc:mariadb://localhost:3306/" + nombreBD,
          usuario,
          clave
        );

        println("Conectado a la base existente.");
      }

      return true;

    } catch (Exception e) {

      println("Error al iniciar la base de datos:");
      println(e.getMessage());

      return false;
    }
  }

  boolean importarRespaldo() {

    try {

      File archivo = new File(sketchPath("data/cyberdefensedb.sql")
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

      // Eliminar DEFINER para evitar problemas
      // de permisos entre instalaciones.
      String sql = contenido.toString();

      sql = sql.replaceAll(
        "DEFINER=`root`@`localhost`",
        ""
      );

      ArrayList<String> sentencias =
        separarSentencias(sql);

      Statement st = conexion.createStatement();

      for (String sentencia : sentencias) {

        sentencia = sentencia.trim();

        if (!sentencia.isEmpty()) {
          st.execute(sentencia);
        }
      }

      st.close();

      return true;

    } catch (Exception e) {

      println("Error al importar el respaldo:");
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

      // Detectar cambios de delimitador
      if (texto.toUpperCase().startsWith("DELIMITER ")) {

        delimitador = texto.substring(9).trim();
        continue;
      }

      actual.append(linea).append("\n");

      // Detectar fin de sentencia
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

    // Última sentencia, si quedó pendiente
    if (actual.toString().trim().length() > 0) {
      sentencias.add(actual.toString().trim());
    }

    return sentencias;
  }

  Connection obtenerConexion() {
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
}

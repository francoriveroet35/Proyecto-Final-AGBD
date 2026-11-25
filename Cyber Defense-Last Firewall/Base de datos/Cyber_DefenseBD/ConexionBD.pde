import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

class ConexionBD {

  Connection conexion;

  String servidor = "localhost";
  String puerto = "3306";
  String baseDatos = "cyberdefensedb";
  String usuario = "root";
  String password = "";

  ConexionBD() {
    conectar();
  }

  void conectar() {
    try {
      Class.forName("org.mariadb.jdbc.Driver");

      String url = "jdbc:mariadb://" + servidor + ":" + puerto +
                   "/" + baseDatos + "?sslMode=disable";

      conexion = DriverManager.getConnection(url, usuario, password);

      println("Conexión a la base de datos exitosa.");

    } catch (Exception e) {
      println("Error al conectar con la base de datos:");
      println(e.getMessage());
      conexion = null;
    }
  }

  boolean estaConectado() {
    return conexion != null;
  }

  // REGISTRAR JUGADOR
  int registrarJugador(String nombre) {

    if (conexion == null) return -1;

    try {
      String sql = "INSERT INTO jugador (nombre) VALUES (?)";

      PreparedStatement sentencia = conexion.prepareStatement(
        sql, Statement.RETURN_GENERATED_KEYS
      );

      sentencia.setString(1, nombre);
      sentencia.executeUpdate();

      ResultSet claves = sentencia.getGeneratedKeys();

      if (claves.next()) {
        int id = claves.getInt(1);
        claves.close();
        sentencia.close();

        println("Jugador registrado. ID: " + id);
        return id;
      }

      claves.close();
      sentencia.close();

    } catch (SQLException e) {
      println("Error al registrar jugador:");
      println(e.getMessage());
    }

    return -1;
  }

  // REGISTRAR PARTIDA
  int registrarPartida(int idJugador) {

    if (conexion == null) return -1;

    try {
      String sql = "INSERT INTO partida (idJugador, estado) VALUES (?, 'En curso')";

      PreparedStatement sentencia = conexion.prepareStatement(
        sql, Statement.RETURN_GENERATED_KEYS
      );

      sentencia.setInt(1, idJugador);
      sentencia.executeUpdate();

      ResultSet claves = sentencia.getGeneratedKeys();

      if (claves.next()) {
        int id = claves.getInt(1);

        claves.close();
        sentencia.close();

        println("Partida registrada. ID: " + id);
        return id;
      }

      claves.close();
      sentencia.close();

    } catch (SQLException e) {
      println("Error al registrar partida:");
      println(e.getMessage());
    }

    return -1;
  }

  // REGISTRAR RESULTADO FINAL
  boolean registrarResultado(
    int idPartida,
    String resultado,
    int oleadaMaxima,
    int vidasRestantes,
    int dineroFinal
  ) {

    if (conexion == null) return false;

    try {
      conexion.setAutoCommit(false);

      // Actualizar la partida
      String sqlPartida =
        "UPDATE partida SET estado = ?, fechaFin = NOW() WHERE idPartida = ?";

      PreparedStatement partida = conexion.prepareStatement(sqlPartida);

      partida.setString(1, "Finalizada");
      partida.setInt(2, idPartida);
      partida.executeUpdate();
      partida.close();

      // Insertar el resultado
      String sqlResultado =
        "INSERT INTO resultado (resultado, oleadaMaxima, vidasRestantes, dineroFinal, idPartida) VALUES (?, ?, ?, ?, ?)";

      PreparedStatement sentencia = conexion.prepareStatement(sqlResultado);

      sentencia.setString(1, resultado);
      sentencia.setInt(2, oleadaMaxima);
      sentencia.setInt(3, vidasRestantes);
      sentencia.setInt(4, dineroFinal);
      sentencia.setInt(5, idPartida);

      sentencia.executeUpdate();
      sentencia.close();

      conexion.commit();
      conexion.setAutoCommit(true);

      println("Resultado registrado correctamente.");
      return true;

    } catch (SQLException e) {

      try {
        conexion.rollback();
        conexion.setAutoCommit(true);
      } catch (SQLException error) {
        println(error.getMessage());
      }

      println("Error al registrar resultado:");
      println(e.getMessage());

      return false;
    }
  }

  void cerrarConexion() {
    try {
      if (conexion != null) {
        conexion.close();
        println("Conexión cerrada.");
      }
    } catch (SQLException e) {
      println("Error al cerrar la conexión:");
      println(e.getMessage());
    }
  }
}

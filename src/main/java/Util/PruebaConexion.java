package Util;

import Util.Conexion;
import java.sql.Connection;

public class PruebaConexion {

    public static void main(String[] args) {

        Connection cn = Conexion.obtener();

        if (cn != null) {
            System.out.println("La conexión fue exitosa.");
        } else {
            System.out.println("No fue posible conectar.");
        }


    }
}
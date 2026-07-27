package DAO;

import Modelo.Plan;
import Util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class PlanDAO {
    public void insertar(Plan p) throws Exception{

        String sql = "INSERT INTO plan (nombre,duracion_dias,valor,activo) VALUES (?,?,?,?,?)";

        try (Connection conn = Conexion.obtener();
             PreparedStatement ps = conn.prepareStatement(sql);) {

            ps.setString(1, p.getNombre());
            ps.setInt(2, p.getDuracionDias());
            ps.setBigDecimal(3, p.getValor());
            ps.setBoolean(4, p.isActivo());

        }
    }
}

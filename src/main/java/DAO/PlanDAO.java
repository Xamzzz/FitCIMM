package DAO;

import Modelo.Plan;
import Util.Conexion;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanDAO {

    public void insertar(Plan plan) throws SQLException {

        String sql = """
                INSERT INTO [plan]
                (nombre, duracion_dias, valor, activo)
                VALUES (?,?,?,?)
                """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setBigDecimal(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());

            ps.executeUpdate();

        }

    }

    public List<Plan> listar() throws SQLException {

        List<Plan> lista = new ArrayList<>();

        String sql = "SELECT * FROM [plan]";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Plan plan = new Plan();

                plan.setIdPlan(rs.getInt("id_plan"));
                plan.setNombre(rs.getString("nombre"));
                plan.setDuracionDias(rs.getInt("duracion_dias"));
                plan.setValor(rs.getBigDecimal("valor"));
                plan.setActivo(rs.getBoolean("activo"));

                lista.add(plan);

            }

        }

        return lista;

    }

    public Plan buscarPorId(int idPlan) throws SQLException {

        String sql = "SELECT * FROM [plan] WHERE id_plan = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idPlan);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Plan plan = new Plan();

                    plan.setIdPlan(rs.getInt("id_plan"));
                    plan.setNombre(rs.getString("nombre"));
                    plan.setDuracionDias(rs.getInt("duracion_dias"));
                    plan.setValor(rs.getBigDecimal("valor"));
                    plan.setActivo(rs.getBoolean("activo"));

                    return plan;

                }

            }

        }

        return null;

    }

    public void actualizar(Plan plan) throws SQLException {

        String sql = """
                UPDATE [plan]
                SET nombre=?,
                    duracion_dias=?,
                    valor=?,
                    activo=?
                WHERE id_plan=?
                """;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setBigDecimal(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());
            ps.setInt(5, plan.getIdPlan());

            ps.executeUpdate();

        }

    }

    public void inactivar(int idPlan) throws SQLException {

        String sql = "UPDATE [plan] SET activo = false WHERE id_plan = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idPlan);

            ps.executeUpdate();

        }

    }

    public boolean existeNombre(String nombre) throws SQLException {

        String sql = "SELECT 1 FROM [plan] WHERE nombre = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, nombre);

            try (ResultSet rs = ps.executeQuery()) {

                return rs.next();

            }

        }

    }

}
package com.fitcimm.dao;

import Util.ConexionDB;
import com.fitcimm.model.Plan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanDAO {
    
    public boolean insert(Plan plan) {
        String sql = "INSERT INTO plan (nombre, duracion_dias, valor, activo) VALUES (?, ?, ?, ?)";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setBigDecimal(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());
            
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        plan.setIdPlan(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Plan findById(int idPlan) {
        String sql = "SELECT * FROM plan WHERE id_plan = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPlan);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToPlan(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Plan> findAll() {
        List<Plan> planes = new ArrayList<>();
        String sql = "SELECT * FROM plan";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                planes.add(mapRowToPlan(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return planes;
    }

    public boolean update(Plan plan) {
        String sql = "UPDATE plan SET nombre=?, duracion_dias=?, valor=?, activo=? WHERE id_plan=?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setBigDecimal(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());
            ps.setInt(5, plan.getIdPlan());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Plan mapRowToPlan(ResultSet rs) throws SQLException {
        Plan plan = new Plan();
        plan.setIdPlan(rs.getInt("id_plan"));
        plan.setNombre(rs.getString("nombre"));
        plan.setDuracionDias(rs.getInt("duracion_dias"));
        plan.setValor(rs.getBigDecimal("valor"));
        plan.setActivo(rs.getBoolean("activo"));
        return plan;
    }
}

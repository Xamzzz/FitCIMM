package com.fitcimm.dao;

import Util.ConexionDB;
import com.fitcimm.model.Membresia;
import com.fitcimm.model.Plan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MembresiaDAO {
    
    public boolean insert(Membresia membresia) {
        String sql = "INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, membresia.getIdSocio());
            ps.setInt(2, membresia.getIdPlan());
            ps.setDate(3, Date.valueOf(membresia.getFechaInicio()));
            ps.setDate(4, Date.valueOf(membresia.getFechaFin()));
            ps.setBigDecimal(5, membresia.getValorPagado());
            
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        membresia.setIdMembresia(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Membresia findById(int idMembresia) {
        String sql = "SELECT * FROM membresia WHERE id_membresia = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idMembresia);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToMembresia(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Membresia> findBySocio(int idSocio) {
        List<Membresia> membresias = new ArrayList<>();
        String sql = "SELECT m.*, p.nombre as plan_nombre, p.duracion_dias as plan_duracion " +
                     "FROM membresia m " +
                     "JOIN plan p ON m.id_plan = p.id_plan " +
                     "WHERE m.id_socio = ? ORDER BY m.fecha_fin DESC";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Membresia m = mapRowToMembresia(rs);
                    Plan p = new Plan();
                    p.setIdPlan(rs.getInt("id_plan"));
                    p.setNombre(rs.getString("plan_nombre"));
                    p.setDuracionDias(rs.getInt("plan_duracion"));
                    m.setPlan(p);
                    membresias.add(m);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return membresias;
    }

    public Membresia findActiveBySocio(int idSocio) {
        // Devuelve la membresía más reciente
        String sql = "SELECT * FROM membresia WHERE id_socio = ? ORDER BY fecha_fin DESC LIMIT 1";
        // Nota: en SQL Server el LIMIT 1 es TOP 1. Para evitar problemas de sintaxis, 
        // ajustamos la consulta para SQL Server:
        sql = "SELECT TOP 1 * FROM membresia WHERE id_socio = ? ORDER BY fecha_fin DESC";
        
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToMembresia(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean hasMembresias(int idPlan) {
        String sql = "SELECT COUNT(*) FROM membresia WHERE id_plan = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPlan);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Membresia mapRowToMembresia(ResultSet rs) throws SQLException {
        Membresia m = new Membresia();
        m.setIdMembresia(rs.getInt("id_membresia"));
        m.setIdSocio(rs.getInt("id_socio"));
        m.setIdPlan(rs.getInt("id_plan"));
        m.setFechaInicio(rs.getDate("fecha_inicio").toLocalDate());
        m.setFechaFin(rs.getDate("fecha_fin").toLocalDate());
        m.setValorPagado(rs.getBigDecimal("valor_pagado"));
        return m;
    }
}

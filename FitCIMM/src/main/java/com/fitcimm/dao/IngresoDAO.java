package com.fitcimm.dao;

import Util.ConexionDB;
import com.fitcimm.model.Ingreso;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class IngresoDAO {
    
    public boolean insert(Ingreso ingreso) {
        String sql = "INSERT INTO ingreso (id_socio, fecha_ingreso, hora_ingreso) VALUES (?, ?, ?)";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, ingreso.getIdSocio());
            ps.setDate(2, Date.valueOf(ingreso.getFechaIngreso()));
            ps.setTime(3, Time.valueOf(ingreso.getHoraIngreso()));
            
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        ingreso.setIdIngreso(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean checkIngresoHoy(int idSocio, LocalDate fechaHoy) {
        String sql = "SELECT COUNT(*) FROM ingreso WHERE id_socio = ? AND fecha_ingreso = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ps.setDate(2, Date.valueOf(fechaHoy));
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
    
    public List<Ingreso> findByFecha(LocalDate fecha) {
        List<Ingreso> ingresos = new ArrayList<>();
        String sql = "SELECT * FROM ingreso WHERE fecha_ingreso = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(fecha));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ingresos.add(mapRowToIngreso(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ingresos;
    }

    private Ingreso mapRowToIngreso(ResultSet rs) throws SQLException {
        Ingreso i = new Ingreso();
        i.setIdIngreso(rs.getInt("id_ingreso"));
        i.setIdSocio(rs.getInt("id_socio"));
        i.setFechaIngreso(rs.getDate("fecha_ingreso").toLocalDate());
        i.setHoraIngreso(rs.getTime("hora_ingreso").toLocalTime());
        return i;
    }
}

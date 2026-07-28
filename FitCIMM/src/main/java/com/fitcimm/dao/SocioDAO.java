package com.fitcimm.dao;

import Util.ConexionDB;
import com.fitcimm.model.Socio;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SocioDAO {
    
    public boolean insert(Socio socio) {
        String sql = "INSERT INTO socio (documento, nombres, apellidos, telefono, correo, fecha_nacimiento, activo) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, socio.getDocumento());
            ps.setString(2, socio.getNombres());
            ps.setString(3, socio.getApellidos());
            ps.setString(4, socio.getTelefono());
            ps.setString(5, socio.getCorreo());
            ps.setDate(6, Date.valueOf(socio.getFechaNacimiento()));
            ps.setString(7, socio.isActivo() ? "1" : "0"); // activo es varchar(50) en SQL Server
            
            int rows = ps.executeUpdate();
            if (rows > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        socio.setIdSocio(rs.getInt(1));
                    }
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Socio findById(int idSocio) {
        String sql = "SELECT * FROM socio WHERE id_socio = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToSocio(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public Socio findByDocumento(String documento) {
        String sql = "SELECT * FROM socio WHERE documento = ?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documento);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToSocio(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Socio> findAll() {
        List<Socio> socios = new ArrayList<>();
        String sql = "SELECT * FROM socio";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                socios.add(mapRowToSocio(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return socios;
    }

    public boolean update(Socio socio) {
        String sql = "UPDATE socio SET documento=?, nombres=?, apellidos=?, telefono=?, correo=?, fecha_nacimiento=?, activo=? WHERE id_socio=?";
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, socio.getDocumento());
            ps.setString(2, socio.getNombres());
            ps.setString(3, socio.getApellidos());
            ps.setString(4, socio.getTelefono());
            ps.setString(5, socio.getCorreo());
            ps.setDate(6, Date.valueOf(socio.getFechaNacimiento()));
            ps.setString(7, socio.isActivo() ? "1" : "0"); // activo es varchar(50) en SQL Server
            ps.setInt(8, socio.getIdSocio());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Socio mapRowToSocio(ResultSet rs) throws SQLException {
        Socio socio = new Socio();
        socio.setIdSocio(rs.getInt("id_socio"));
        socio.setDocumento(rs.getString("documento"));
        socio.setNombres(rs.getString("nombres"));
        socio.setApellidos(rs.getString("apellidos"));
        socio.setTelefono(rs.getString("telefono"));
        socio.setCorreo(rs.getString("correo"));
        socio.setFechaNacimiento(rs.getDate("fecha_nacimiento").toLocalDate());
        String activoVal = rs.getString("activo");
        socio.setActivo("1".equals(activoVal) || "true".equalsIgnoreCase(activoVal));
        return socio;
    }
}

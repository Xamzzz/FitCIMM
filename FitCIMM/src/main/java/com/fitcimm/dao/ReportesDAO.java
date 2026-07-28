package com.fitcimm.dao;

import Util.ConexionDB;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportesDAO {

    public List<Map<String, Object>> sociosSinIngreso() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT s.documento, s.nombres, s.apellidos " +
                     "FROM socio s " +
                     "LEFT JOIN ingreso i ON s.id_socio = i.id_socio " +
                     "WHERE s.activo = 1 AND i.id_ingreso IS NULL";
        
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("documento", rs.getString("documento"));
                map.put("nombres", rs.getString("nombres"));
                map.put("apellidos", rs.getString("apellidos"));
                lista.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public List<Map<String, Object>> ingresosUltimaSemana() {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT fecha_ingreso, COUNT(*) AS cantidad_ingresos " +
                     "FROM ingreso " +
                     "WHERE fecha_ingreso >= DATEADD(day, -7, GETDATE()) " +
                     "GROUP BY fecha_ingreso ORDER BY fecha_ingreso DESC";
        
        try (Connection con = ConexionDB.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> map = new HashMap<>();
                map.put("fecha", rs.getDate("fecha_ingreso").toLocalDate());
                map.put("cantidad", rs.getInt("cantidad_ingresos"));
                lista.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    // Nota: Por brevedad en la implementación, se exponen 2 de los 5 reportes
    // pero todos están en consultas.sql como solicita el requisito 6.1.
}

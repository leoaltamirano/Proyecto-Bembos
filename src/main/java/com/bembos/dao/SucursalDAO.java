package com.bembos.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.bembos.modelo.Sucursal;

public class SucursalDAO {
	
	public boolean registrar(Sucursal sucursal) {

	    String sql = "INSERT INTO sucursales "
	            + "(nombre, region, provincia, distrito, direccion, gerente, dni_gerente, estado) "
	            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection con = Conexion.conectar();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, sucursal.getNombre());
	        ps.setString(2, sucursal.getRegion());
	        ps.setString(3, sucursal.getProvincia());
	        ps.setString(4, sucursal.getDistrito());
	        ps.setString(5, sucursal.getDireccion());
	        ps.setString(6, sucursal.getGerente());
	        ps.setString(7, sucursal.getDniGerente());
	        ps.setBoolean(8, sucursal.isEstado());

	        return ps.executeUpdate() > 0;

	    } catch (SQLException e) {
	        System.out.println("Error al registrar sucursal: " + e.getMessage());
	        return false;
	    }
	}
	
	public List<Sucursal> listar() {
	    List<Sucursal> lista = new ArrayList<>();

	    String sql = "SELECT * FROM sucursales";

	    try (Connection con = Conexion.conectar()) {

	        if (con == null) {
	            return lista;
	        }

	        try (PreparedStatement ps = con.prepareStatement(sql);
	             ResultSet rs = ps.executeQuery()) {

	            while (rs.next()) {

	                Sucursal sucursal = new Sucursal();

	                sucursal.setIdSucursal(rs.getInt("id_sucursal"));
	                sucursal.setNombre(rs.getString("nombre"));
	                sucursal.setRegion(rs.getString("region"));
	                sucursal.setProvincia(rs.getString("provincia"));
	                sucursal.setDistrito(rs.getString("distrito"));
	                sucursal.setDireccion(rs.getString("direccion"));
	                sucursal.setFechaRegistro(rs.getTimestamp("fecha_registro"));
	                sucursal.setGerente(rs.getString("gerente"));
	                sucursal.setDniGerente(rs.getString("dni_gerente"));
	                sucursal.setEstado(rs.getBoolean("estado"));

	                lista.add(sucursal);
	            }
	        }

	    } catch (SQLException e) {
	        System.out.println("Error al listar sucursales: " + e.getMessage());
	    }

	    return lista;
	}
	
	public Sucursal buscarPorId(int id) {

	    String sql = "SELECT * FROM sucursales WHERE id_sucursal = ?";

	    try (Connection con = Conexion.conectar()) {

	        if (con == null) {
	            return null;
	        }

	        try (PreparedStatement ps = con.prepareStatement(sql)) {

	            ps.setInt(1, id);

	            try (ResultSet rs = ps.executeQuery()) {

	                if (rs.next()) {

	                    Sucursal sucursal = new Sucursal();

	                    sucursal.setIdSucursal(rs.getInt("id_sucursal"));
	                    sucursal.setNombre(rs.getString("nombre"));
	                    sucursal.setRegion(rs.getString("region"));
	                    sucursal.setProvincia(rs.getString("provincia"));
	                    sucursal.setDistrito(rs.getString("distrito"));
	                    sucursal.setDireccion(rs.getString("direccion"));
	                    sucursal.setFechaRegistro(rs.getTimestamp("fecha_registro"));
	                    sucursal.setGerente(rs.getString("gerente"));
	                    sucursal.setDniGerente(rs.getString("dni_gerente"));
	                    sucursal.setEstado(rs.getBoolean("estado"));

	                    return sucursal;
	                }
	            }

	        }

	    } catch (SQLException e) {
	        System.out.println("Error al buscar sucursal: " + e.getMessage());
	    }

	    return null;
	}
	
	public boolean actualizar(Sucursal sucursal) {

	    String sql = "UPDATE sucursales SET "
	            + "nombre = ?, region = ?, provincia = ?, "
	            + "distrito = ?, direccion = ?, gerente = ?, "
	            + "dni_gerente = ?, estado = ? "
	            + "WHERE id_sucursal = ?";

	    try (Connection con = Conexion.conectar();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, sucursal.getNombre());
	        ps.setString(2, sucursal.getRegion());
	        ps.setString(3, sucursal.getProvincia());
	        ps.setString(4, sucursal.getDistrito());
	        ps.setString(5, sucursal.getDireccion());
	        ps.setString(6, sucursal.getGerente());
	        ps.setString(7, sucursal.getDniGerente());
	        ps.setBoolean(8, sucursal.isEstado());
	        ps.setInt(9, sucursal.getIdSucursal());

	        return ps.executeUpdate() > 0;

	    } catch (SQLException e) {
	        System.out.println("Error al actualizar sucursal: " + e.getMessage());
	        return false;
	    }
	}
	
	public boolean eliminar(int id) {

	    String sql = "DELETE FROM sucursales WHERE id_sucursal = ?";

	    try (Connection con = Conexion.conectar();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, id);

	        return ps.executeUpdate() > 0;

	    } catch (SQLException e) {
	        System.out.println("Error al eliminar sucursal: " + e.getMessage());
	        return false;
	    }
	}

}

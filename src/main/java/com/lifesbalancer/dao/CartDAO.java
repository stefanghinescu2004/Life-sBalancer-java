package com.lifesbalancer.dao;

import com.lifesbalancer.model.CartItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    private String jdbcURL = "jdbc:mysql://127.0.0.1:3306/lifesbalancer_db?useSSL=false&useUnicode=true&characterEncoding=UTF-8";
    private String dbUser = DbConfig.USER;
    private String dbPassword = DbConfig.PASSWORD;

    private static final String INSERT_SQL = "INSERT INTO cos_cumparaturi(nume_plan,pret,perioada) VALUES (?,?,?);";
    private static final String SELECT_ALL_SQL = "SELECT * FROM cos_cumparaturi;";
    private static final String DELETE_SQL = "DELETE FROM cos_cumparaturi WHERE id=?;";
    private static final String UPDATE_SQL = "UPDATE cos_cumparaturi SET perioada=? WHERE id=?;";

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return connection;
    }

    public void insertItem(CartItem item) {
        try (Connection connection = getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_SQL)) {
            preparedStatement.setString(1, item.getNumePlan());
            preparedStatement.setDouble(2, item.getPret());
            preparedStatement.setString(3, item.getPerioada());
            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<CartItem> selectAllItems() {
        List<CartItem> items = new ArrayList<>();
        try (Connection connection = getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_SQL)) {
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String nume = rs.getString("nume_plan");
                double pret = rs.getDouble("pret");
                String perioada = rs.getString("perioada");
                items.add(new CartItem(id, nume, pret, perioada));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean deleteItem(int id) {
        boolean rowDeleted = false;
        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowDeleted;
    }

    public boolean updateItem(int id, String perioadaNoua) {
        boolean rowUpdated = false;
        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(UPDATE_SQL)) {
            statement.setString(1, perioadaNoua);
            statement.setInt(2, id);
            rowUpdated = statement.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowUpdated;
    }
}





package com.nexabank.dao;

import com.nexabank.model.Account;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Data Access Object for BankAccount operations using JDBC + MySQL.
 */
public class AccountDAO {

    // ------------------------------------------------------------------ CREATE
    public Account createAccount(Account account) throws SQLException {
        String sql = "INSERT INTO accounts (user_id, account_number, account_type, balance, currency, status, interest_rate, credit_limit) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, account.getUserId());
            ps.setString(2, generateAccountNumber());
            ps.setString(3, account.getAccountType());
            ps.setBigDecimal(4, account.getBalance() != null ? account.getBalance() : BigDecimal.ZERO);
            ps.setString(5, account.getCurrency() != null ? account.getCurrency() : "USD");
            ps.setString(6, "active");
            ps.setBigDecimal(7, account.getInterestRate());
            ps.setBigDecimal(8, account.getCreditLimit());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return findById(rs.getInt(1));
            }
        }
        return null;
    }

    // ------------------------------------------------------------------ READ
    public Account findById(int id) throws SQLException {
        String sql = "SELECT a.*, CONCAT(u.first_name,' ',u.last_name) AS owner_name " +
                     "FROM accounts a JOIN users u ON a.user_id=u.id WHERE a.id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapAccount(rs);
            }
        }
        return null;
    }

    public List<Account> findByUserId(int userId) throws SQLException {
        String sql = "SELECT a.*, CONCAT(u.first_name,' ',u.last_name) AS owner_name " +
                     "FROM accounts a JOIN users u ON a.user_id=u.id WHERE a.user_id=? ORDER BY a.created_at DESC";
        List<Account> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapAccount(rs));
            }
        }
        return list;
    }

    public List<Account> findAll(Integer userId, String type, String status) throws SQLException {
        StringBuilder sql = new StringBuilder(
                "SELECT a.*, CONCAT(u.first_name,' ',u.last_name) AS owner_name " +
                "FROM accounts a JOIN users u ON a.user_id=u.id WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (userId != null) { sql.append(" AND a.user_id=?"); params.add(userId); }
        if (type   != null && !type.isEmpty())   { sql.append(" AND a.account_type=?"); params.add(type); }
        if (status != null && !status.isEmpty()) { sql.append(" AND a.status=?"); params.add(status); }
        sql.append(" ORDER BY a.created_at DESC");

        List<Account> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapAccount(rs));
            }
        }
        return list;
    }

    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM accounts";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    public int countActive() throws SQLException {
        String sql = "SELECT COUNT(*) FROM accounts WHERE status='active'";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    public BigDecimal getTotalBalance() throws SQLException {
        String sql = "SELECT SUM(balance) FROM accounts WHERE status='active'";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getBigDecimal(1);
        }
        return BigDecimal.ZERO;
    }

    // ------------------------------------------------------------------ UPDATE
    public boolean updateAccount(Account account) throws SQLException {
        String sql = "UPDATE accounts SET status=?, interest_rate=?, credit_limit=?, updated_at=NOW() WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, account.getStatus());
            ps.setBigDecimal(2, account.getInterestRate());
            ps.setBigDecimal(3, account.getCreditLimit());
            ps.setInt(4, account.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateBalance(int accountId, BigDecimal newBalance) throws SQLException {
        String sql = "UPDATE accounts SET balance=?, updated_at=NOW() WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBigDecimal(1, newBalance);
            ps.setInt(2, accountId);
            return ps.executeUpdate() > 0;
        }
    }

    // ------------------------------------------------------------------ DELETE
    public boolean deleteAccount(int id) throws SQLException {
        String sql = "DELETE FROM accounts WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // ------------------------------------------------------------------ HELPERS
    private String generateAccountNumber() {
        return "NEX" + (1000000000 + new Random().nextInt(900000000));
    }

    private Account mapAccount(ResultSet rs) throws SQLException {
        Account a = new Account();
        a.setId(rs.getInt("id"));
        a.setUserId(rs.getInt("user_id"));
        a.setAccountNumber(rs.getString("account_number"));
        a.setAccountType(rs.getString("account_type"));
        a.setBalance(rs.getBigDecimal("balance"));
        a.setCurrency(rs.getString("currency"));
        a.setStatus(rs.getString("status"));
        a.setInterestRate(rs.getBigDecimal("interest_rate"));
        a.setCreditLimit(rs.getBigDecimal("credit_limit"));
        a.setCreatedAt(rs.getTimestamp("created_at"));
        a.setUpdatedAt(rs.getTimestamp("updated_at"));
        try { a.setOwnerName(rs.getString("owner_name")); } catch (SQLException ignored) {}
        return a;
    }
}

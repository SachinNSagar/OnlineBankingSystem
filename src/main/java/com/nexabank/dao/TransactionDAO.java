package com.nexabank.dao;

import com.nexabank.model.Transaction;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * Data Access Object for Transaction operations using JDBC + MySQL.
 */
public class TransactionDAO {

    // ------------------------------------------------------------------ CREATE
    public Transaction createTransaction(Transaction t) throws SQLException {
        String sql = "INSERT INTO transactions (from_account_id, to_account_id, transaction_type, amount, " +
                     "currency, status, description, reference) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, t.getFromAccountId());
            if (t.getToAccountId() != null) ps.setInt(2, t.getToAccountId()); else ps.setNull(2, Types.INTEGER);
            ps.setString(3, t.getTransactionType());
            ps.setBigDecimal(4, t.getAmount());
            ps.setString(5, t.getCurrency() != null ? t.getCurrency() : "USD");
            ps.setString(6, t.getStatus() != null ? t.getStatus() : "completed");
            ps.setString(7, t.getDescription());
            ps.setString(8, "TXN" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return findById(rs.getInt(1));
            }
        }
        return null;
    }

    // ------------------------------------------------------------------ READ
    public Transaction findById(int id) throws SQLException {
        String sql = "SELECT t.*, fa.account_number AS from_acc_num, ta.account_number AS to_acc_num " +
                     "FROM transactions t " +
                     "JOIN accounts fa ON t.from_account_id=fa.id " +
                     "LEFT JOIN accounts ta ON t.to_account_id=ta.id " +
                     "WHERE t.id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapTransaction(rs);
            }
        }
        return null;
    }

    public List<Transaction> findAll(Integer accountId, String type, String status,
                                     String startDate, String endDate,
                                     String search, BigDecimal minAmount, BigDecimal maxAmount)
            throws SQLException {
        StringBuilder sql = new StringBuilder(
                "SELECT t.*, fa.account_number AS from_acc_num, ta.account_number AS to_acc_num " +
                "FROM transactions t " +
                "JOIN accounts fa ON t.from_account_id=fa.id " +
                "LEFT JOIN accounts ta ON t.to_account_id=ta.id " +
                "WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (accountId != null) {
            sql.append(" AND (t.from_account_id=? OR t.to_account_id=?)");
            params.add(accountId); params.add(accountId);
        }
        if (type != null && !type.isEmpty()) { sql.append(" AND t.transaction_type=?"); params.add(type); }
        if (status != null && !status.isEmpty()) { sql.append(" AND t.status=?"); params.add(status); }
        if (startDate != null && !startDate.isEmpty()) { sql.append(" AND DATE(t.created_at)>=?"); params.add(startDate); }
        if (endDate != null && !endDate.isEmpty()) { sql.append(" AND DATE(t.created_at)<=?"); params.add(endDate); }
        if (search != null && !search.isEmpty()) {
            sql.append(" AND (t.description LIKE ? OR t.reference LIKE ?)");
            String like = "%" + search + "%";
            params.add(like); params.add(like);
        }
        if (minAmount != null) { sql.append(" AND t.amount>=?"); params.add(minAmount); }
        if (maxAmount != null) { sql.append(" AND t.amount<=?"); params.add(maxAmount); }
        sql.append(" ORDER BY t.created_at DESC");

        List<Transaction> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapTransaction(rs));
            }
        }
        return list;
    }

    public List<Transaction> findByUserId(int userId, int limit) throws SQLException {
        String sql = "SELECT t.*, fa.account_number AS from_acc_num, ta.account_number AS to_acc_num " +
                     "FROM transactions t " +
                     "JOIN accounts fa ON t.from_account_id=fa.id " +
                     "LEFT JOIN accounts ta ON t.to_account_id=ta.id " +
                     "WHERE fa.user_id=? OR ta.user_id=? " +
                     "ORDER BY t.created_at DESC LIMIT ?";
        List<Transaction> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, userId); ps.setInt(3, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapTransaction(rs));
            }
        }
        return list;
    }

    public int countAll() throws SQLException {
        String sql = "SELECT COUNT(*) FROM transactions";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    public int countPending() throws SQLException {
        String sql = "SELECT COUNT(*) FROM transactions WHERE status='pending'";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    public BigDecimal sumByType(String type) throws SQLException {
        String sql = "SELECT COALESCE(SUM(amount),0) FROM transactions WHERE transaction_type=? AND status='completed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, type);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getBigDecimal(1);
            }
        }
        return BigDecimal.ZERO;
    }

    // ------------------------------------------------------------------ UPDATE
    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE transactions SET status=?, updated_at=NOW() WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    // ------------------------------------------------------------------ DELETE
    public boolean deleteTransaction(int id) throws SQLException {
        String sql = "DELETE FROM transactions WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // ------------------------------------------------------------------ MAP
    private Transaction mapTransaction(ResultSet rs) throws SQLException {
        Transaction t = new Transaction();
        t.setId(rs.getInt("id"));
        t.setFromAccountId(rs.getInt("from_account_id"));
        int toId = rs.getInt("to_account_id");
        t.setToAccountId(rs.wasNull() ? null : toId);
        t.setTransactionType(rs.getString("transaction_type"));
        t.setAmount(rs.getBigDecimal("amount"));
        t.setCurrency(rs.getString("currency"));
        t.setStatus(rs.getString("status"));
        t.setDescription(rs.getString("description"));
        t.setReference(rs.getString("reference"));
        t.setCreatedAt(rs.getTimestamp("created_at"));
        t.setUpdatedAt(rs.getTimestamp("updated_at"));
        try { t.setFromAccountNumber(rs.getString("from_acc_num")); } catch (SQLException ignored) {}
        try { t.setToAccountNumber(rs.getString("to_acc_num")); } catch (SQLException ignored) {}
        return t;
    }
}

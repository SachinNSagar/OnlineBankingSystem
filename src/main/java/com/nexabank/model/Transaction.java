package com.nexabank.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Transaction {
    private int id;
    private int fromAccountId;
    private Integer toAccountId;
    private String transactionType;  // deposit | withdrawal | transfer | payment | fee
    private BigDecimal amount;
    private String currency;
    private String status;           // pending | completed | failed | cancelled
    private String description;
    private String reference;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    // Joined fields
    private String fromAccountNumber;
    private String toAccountNumber;

    public Transaction() {}

    public String getFormattedAmount() {
        return String.format("$%,.2f", amount);
    }

    public String getTransactionTypeDisplay() {
        if (transactionType == null) return "";
        return transactionType.substring(0, 1).toUpperCase() + transactionType.substring(1);
    }

    public boolean isCredit(int accountId) {
        return toAccountId != null && toAccountId == accountId
                || "deposit".equals(transactionType);
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getFromAccountId() { return fromAccountId; }
    public void setFromAccountId(int fromAccountId) { this.fromAccountId = fromAccountId; }

    public Integer getToAccountId() { return toAccountId; }
    public void setToAccountId(Integer toAccountId) { this.toAccountId = toAccountId; }

    public String getTransactionType() { return transactionType; }
    public void setTransactionType(String transactionType) { this.transactionType = transactionType; }

    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }

    public String getCurrency() { return currency; }
    public void setCurrency(String currency) { this.currency = currency; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getReference() { return reference; }
    public void setReference(String reference) { this.reference = reference; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public String getFromAccountNumber() { return fromAccountNumber; }
    public void setFromAccountNumber(String fromAccountNumber) { this.fromAccountNumber = fromAccountNumber; }

    public String getToAccountNumber() { return toAccountNumber; }
    public void setToAccountNumber(String toAccountNumber) { this.toAccountNumber = toAccountNumber; }
}

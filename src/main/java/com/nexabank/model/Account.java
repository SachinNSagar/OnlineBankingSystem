package com.nexabank.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Account {
    private int id;
    private int userId;
    private String accountNumber;
    private String accountType;   // checking | savings | loan | credit
    private BigDecimal balance;
    private String currency;
    private String status;        // active | inactive | frozen | closed
    private BigDecimal interestRate;
    private BigDecimal creditLimit;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    // Joined field
    private String ownerName;

    public Account() {}

    public boolean isActive() { return "active".equals(status); }

    public String getFormattedBalance() {
        return String.format("$%,.2f", balance);
    }

    public String getAccountTypeDisplay() {
        if (accountType == null) return "";
        return accountType.substring(0, 1).toUpperCase() + accountType.substring(1);
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getAccountNumber() { return accountNumber; }
    public void setAccountNumber(String accountNumber) { this.accountNumber = accountNumber; }

    public String getAccountType() { return accountType; }
    public void setAccountType(String accountType) { this.accountType = accountType; }

    public BigDecimal getBalance() { return balance; }
    public void setBalance(BigDecimal balance) { this.balance = balance; }

    public String getCurrency() { return currency; }
    public void setCurrency(String currency) { this.currency = currency; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public BigDecimal getInterestRate() { return interestRate; }
    public void setInterestRate(BigDecimal interestRate) { this.interestRate = interestRate; }

    public BigDecimal getCreditLimit() { return creditLimit; }
    public void setCreditLimit(BigDecimal creditLimit) { this.creditLimit = creditLimit; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
}

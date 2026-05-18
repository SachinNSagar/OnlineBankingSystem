package com.nexabank.servlet;

import com.nexabank.dao.AccountDAO;
import com.nexabank.dao.TransactionDAO;
import com.nexabank.dao.UserDAO;
import com.nexabank.model.Account;
import com.nexabank.model.Transaction;
import com.nexabank.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class DashboardServlet extends HttpServlet {

    private final UserDAO        userDAO        = new UserDAO();
    private final AccountDAO     accountDAO     = new AccountDAO();
    private final TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User loggedUser = (User) req.getSession().getAttribute("loggedUser");

        try {
            List<Account> accounts;
            List<Transaction> recentTx;
            int totalUsers  = 0;
            int totalAccounts;
            int totalTx;
            BigDecimal totalDeposits;
            BigDecimal totalWithdrawals;

            if (loggedUser.isAdmin()) {
                accounts           = accountDAO.findAll(null, null, null);
                recentTx           = transactionDAO.findAll(null, null, null, null, null, null, null, null);
                if (recentTx.size() > 10) recentTx = recentTx.subList(0, 10);
                totalUsers         = userDAO.countAll();
                totalAccounts      = accountDAO.countAll();
                totalTx            = transactionDAO.countAll();
                totalDeposits      = transactionDAO.sumByType("deposit");
                totalWithdrawals   = transactionDAO.sumByType("withdrawal");
            } else {
                accounts           = accountDAO.findByUserId(loggedUser.getId());
                recentTx           = transactionDAO.findByUserId(loggedUser.getId(), 10);
                totalAccounts      = accounts.size();
                totalTx            = (int) recentTx.stream().filter(t -> "completed".equals(t.getStatus())).count();
                totalDeposits      = transactionDAO.sumByType("deposit");
                totalWithdrawals   = transactionDAO.sumByType("withdrawal");
            }

            BigDecimal netBalance = accounts.stream()
                .map(Account::getBalance)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

            req.setAttribute("accounts",         accounts);
            req.setAttribute("recentTx",         recentTx);
            req.setAttribute("totalUsers",        totalUsers);
            req.setAttribute("totalAccounts",     totalAccounts);
            req.setAttribute("totalTx",           totalTx);
            req.setAttribute("totalDeposits",     totalDeposits);
            req.setAttribute("totalWithdrawals",  totalWithdrawals);
            req.setAttribute("netBalance",        netBalance);

            req.getRequestDispatcher("/jsp/dashboard.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", "Error loading dashboard: " + e.getMessage());
            req.getRequestDispatcher("/jsp/dashboard.jsp").forward(req, resp);
        }
    }
}

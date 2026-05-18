package com.nexabank.servlet;

import com.nexabank.dao.AccountDAO;
import com.nexabank.model.Account;
import com.nexabank.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

public class AccountServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user     = (User) req.getSession().getAttribute("loggedUser");
        String action = req.getParameter("action");

        try {
            String type   = req.getParameter("type");
            String status = req.getParameter("status");

            List<Account> accounts = user.isAdmin()
                    ? accountDAO.findAll(null, type, status)
                    : accountDAO.findByUserId(user.getId());

            req.setAttribute("accounts", accounts);
            req.setAttribute("filterType",   type);
            req.setAttribute("filterStatus", status);
            req.getRequestDispatcher("/jsp/accounts.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/jsp/accounts.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user     = (User) req.getSession().getAttribute("loggedUser");
        String action = req.getParameter("action");

        try {
            if ("create".equals(action)) {
                handleCreate(req, resp, user);
            } else if ("update".equals(action)) {
                handleUpdate(req, resp, user);
            } else if ("delete".equals(action)) {
                handleDelete(req, resp, user);
            } else {
                resp.sendRedirect(req.getContextPath() + "/accounts");
            }
        } catch (Exception e) {
            req.setAttribute("error", "Error: " + e.getMessage());
            doGet(req, resp);
        }
    }

    private void handleCreate(HttpServletRequest req, HttpServletResponse resp, User user)
            throws Exception {
        String accountType  = req.getParameter("accountType");
        String initialBal   = req.getParameter("initialBalance");
        String interestRate = req.getParameter("interestRate");
        String creditLimit  = req.getParameter("creditLimit");
        String ownerIdStr   = req.getParameter("userId");

        Account account = new Account();
        account.setUserId(user.isAdmin() && ownerIdStr != null ? Integer.parseInt(ownerIdStr) : user.getId());
        account.setAccountType(accountType);
        account.setBalance(initialBal != null && !initialBal.isEmpty() ? new BigDecimal(initialBal) : BigDecimal.ZERO);
        account.setInterestRate(interestRate != null && !interestRate.isEmpty() ? new BigDecimal(interestRate) : null);
        account.setCreditLimit(creditLimit != null && !creditLimit.isEmpty() ? new BigDecimal(creditLimit) : null);
        account.setCurrency("USD");

        accountDAO.createAccount(account);
        resp.sendRedirect(req.getContextPath() + "/accounts?success=created");
    }

    private void handleUpdate(HttpServletRequest req, HttpServletResponse resp, User user)
            throws Exception {
        int id = Integer.parseInt(req.getParameter("id"));
        Account account = accountDAO.findById(id);
        if (account == null || (!user.isAdmin() && account.getUserId() != user.getId())) {
            resp.sendRedirect(req.getContextPath() + "/accounts?error=unauthorized");
            return;
        }
        account.setStatus(req.getParameter("status"));
        String ir = req.getParameter("interestRate");
        String cl = req.getParameter("creditLimit");
        account.setInterestRate(ir != null && !ir.isEmpty() ? new BigDecimal(ir) : null);
        account.setCreditLimit(cl  != null && !cl.isEmpty()  ? new BigDecimal(cl) : null);
        accountDAO.updateAccount(account);
        resp.sendRedirect(req.getContextPath() + "/accounts?success=updated");
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp, User user)
            throws Exception {
        int id = Integer.parseInt(req.getParameter("id"));
        Account account = accountDAO.findById(id);
        if (account == null || (!user.isAdmin() && account.getUserId() != user.getId())) {
            resp.sendRedirect(req.getContextPath() + "/accounts?error=unauthorized");
            return;
        }
        accountDAO.deleteAccount(id);
        resp.sendRedirect(req.getContextPath() + "/accounts?success=deleted");
    }
}

package com.nexabank.filter;

import com.nexabank.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Authentication filter — protects all secured URLs.
 * Redirects unauthenticated requests to the login page.
 */
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login?error=session_expired");
            return;
        }

        // Admin-only routes
        String path = req.getServletPath();
        if ("/users".equals(path) && !user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/dashboard?error=unauthorized");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}

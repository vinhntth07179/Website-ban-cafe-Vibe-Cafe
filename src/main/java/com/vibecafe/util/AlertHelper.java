package com.vibecafe.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public final class AlertHelper {

    private AlertHelper() {
    }

    public static void setSuccess(HttpServletRequest req, String message) {
        HttpSession session = req.getSession(true);
        session.setAttribute("flashSuccess", message);
    }

    public static void setError(HttpServletRequest req, String message) {
        HttpSession session = req.getSession(true);
        session.setAttribute("flashError", message);
    }
}

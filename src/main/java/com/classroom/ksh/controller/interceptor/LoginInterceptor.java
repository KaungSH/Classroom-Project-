package com.classroom.ksh.controller.interceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.servlet.HandlerInterceptor;

import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.service.RememberMeService;

public class LoginInterceptor implements HandlerInterceptor {
	@Autowired
	private RememberMeService rememberMeService;

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
	    HttpSession session = request.getSession(false);
	    // 1. User already has an authenticated session.
	    if (session != null &&
	        session.getAttribute("loggedInUser") != null) {

	        return true;
	    }

	    // 2. No authenticated session. Try Remember Me.
	    LoginModel rememberedUser = rememberMeService.autoLogin(request, response);

	    if (rememberedUser != null) {
	        // 3. Restore the authenticated session.
	        HttpSession newSession = request.getSession(true);
	        newSession.setAttribute("loggedInUser", rememberedUser);
	        return true;
	    }

	    // 4. No valid session or Remember Me token.
	    response.sendRedirect(request.getContextPath() + "/login");
	    return false;
	}
}

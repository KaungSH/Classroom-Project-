package com.classroom.ksh.service.interfaces;

import com.classroom.ksh.model.LoginModel;

public interface LoginServiceInterface {
	public LoginModel findByEmail(String email);
	public LoginModel findByLogin(LoginModel login);
	public boolean validatePassword(String encodedPassword, String inputPassword);

}

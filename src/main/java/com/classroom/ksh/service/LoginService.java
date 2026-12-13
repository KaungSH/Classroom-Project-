package com.classroom.ksh.service;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.repository.interfaces.LoginRepositoryInterface;
import com.classroom.ksh.service.interfaces.LoginServiceInterface;
import com.classroom.ksh.service.mappers.LoginMapper;
import com.classroom.ksh.service.utils.PasswordUtil;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
@Transactional
public class LoginService implements LoginServiceInterface {
	
	private final LoginRepositoryInterface loginRepo;
	private final LoginMapper loginMapper;
	private final PasswordUtil passUtil;

	@Override
	public LoginModel findByEmail(String email) {
	    Users user = loginRepo.findByEmail(email);
	    return user == null ? null : loginMapper.toLogin(user);
	}

	@Override
	public LoginModel findByLogin(LoginModel login) {
	    Users user = loginRepo.findByEmail(login.getEmail());
	    if (user == null) {
	        return null;
	    }
	    // Check the raw password against the BCrypt hash.
	    if (!passUtil.matches(login.getPassword(), user.getPassword())) {
	        return null;
	    }
	    // Reject accounts with unverified email addresses.
	    if (!Boolean.TRUE.equals(user.getEmailVerified())) {
	        return null;
	    }
	    return loginMapper.toLogin(user);
	}

	@Override
	public boolean validatePassword(String encodedPassword, String inputPassword) {
		return passUtil.matches(inputPassword, encodedPassword);
	}

}

package com.classroom.ksh.repository.interfaces;

import com.classroom.ksh.entity.Users;

public interface LoginRepositoryInterface {
	public Users findByEmail(String email);
	public Users findByLogin(String email, String password);

}

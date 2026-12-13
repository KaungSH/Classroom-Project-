package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.repository.interfaces.LoginRepositoryInterface;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class LoginRepository implements LoginRepositoryInterface{

	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}
	
	@Override
	public Users findByEmail(String email) {
		List<Users> list = getSession().createQuery("from Users where email = :email", Users.class).setParameter("email", email).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}

	@Override
	public Users findByLogin(String email, String password) {
		List<Users> list = getSession().createQuery("from Users where email = :email and password = :password", Users.class).setParameter("email", email).setParameter("password", password).getResultList();
		return list.isEmpty() ? null : list.get(0);
	}

}

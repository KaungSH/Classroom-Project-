package com.classroom.ksh.repository;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.classroom.ksh.entity.TestEntity;
import com.classroom.ksh.entity.Users;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class TestRepository {
	
	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}

	@Transactional
	public Integer createTest(TestEntity entity) {
		return (Integer) getSession().save(entity);
	}
	
	@Transactional
	public String createTest2(Users entity) {
		return (String) getSession().save(entity);
	}


}

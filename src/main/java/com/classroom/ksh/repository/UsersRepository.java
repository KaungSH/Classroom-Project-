package com.classroom.ksh.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.AdminStatus;
import com.classroom.ksh.model.UsersSettingsModel;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;
import com.classroom.ksh.viewentity.VUserlist;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class UsersRepository implements UsersRepositoryInterface{

	private final SessionFactory factory;
	
	public Session getSession() {
		return factory.getCurrentSession();
	}
	
	@Override
	public String saveUser(Users user) {
		return (String) getSession().save(user);
	}

	@Override
	public List<Users> getAllUsers() {
		return getSession().createQuery("from Users", Users.class).getResultList();
	}

	@Override
	public List<Users> getAllRemovedUsers() {
	    return getSession().createQuery("from Users where isRemoved = true", Users.class).getResultList();
	}

	@Override
	public List<Users> getAllSuspendedUsers() {
		return getSession().createQuery("from Users where isSuspended = true", Users.class).getResultList();
	}

	@Override
	public String updateUser(Users user) {
		getSession().update(user);
		return user.getUserId();
	}

	@Override
	public Users getByUserId(String userId) {
		return getSession().get(Users.class, userId);
	}

	@Override
	public String removeUser(Users user) {
		getSession().createQuery("update Users set isRemoved = true where userId = :id").setParameter("id", user.getUserId()).executeUpdate();
	    return user.getUserId();
	}

	@Override
	public String suspendUser(Users user) {
		getSession().createQuery("update Users set isSuspended = true, suspensionEndDate = :endDate where userId = :id").setParameter("endDate", user.getSuspensionEndDate()).setParameter("id", user.getUserId()).executeUpdate();
	    return user.getUserId();
	}

	@Override
	public String adminUser(Users user) {
		getSession().createQuery("update Users set adminStatus = :adminStatus where userId = :id").setParameter("adminStatus", user.getAdminStatus()).setParameter("id", user.getUserId()).executeUpdate();
	    return user.getUserId();
	}

	@Override
	public String changePassword(Users user) {
		getSession().createQuery("update Users set password = :password where userId = :id").setParameter("password", user.getPassword()).setParameter("id", user.getUserId()).executeUpdate();
	    return user.getUserId();
	}

	@Override
	public List<Users> getUsersByAdminStatus(AdminStatus status) {
		return getSession().createQuery("from Users where adminStatus = :status", Users.class).setParameter("status", status).getResultList();
	}

	@Override
	public List<VUserlist> getUserListViews() {
		return getSession().createQuery("from VUserlist", VUserlist.class).getResultList();
	}

	@Override
	public VUserlist getUserListViewByMembershipId(String membershipId) {
		return getSession().createQuery("from VUserlist where membershipId = :membershipId", VUserlist.class).setParameter("membershipId", membershipId).getSingleResult();
	}

	@Override
	public String saveSettings(UsersSettingsModel model) {
		System.out.println("In Repository - " + model);
		getSession().createQuery("update Users set username = :username, backgroundPath = :backgroundPath, profileImgPath = :profileImgPath, isLightmode = :isLightmode where userId = :userId").setParameter("username", model.getUsername()).setParameter("profileImgPath", model.getProfileImgPath()).setParameter("backgroundPath", model.getBackgroundPath()).setParameter("isLightmode", model.getIsLightmode()).setParameter("userId", model.getUserId()).executeUpdate();
		return model.getUserId();
	}
	
}

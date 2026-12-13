package com.classroom.ksh.service;

import java.util.ArrayList;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.stereotype.Service;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.AdminStatus;
import com.classroom.ksh.exceptions.ResourceNotFoundException;
import com.classroom.ksh.model.UsersModel;
import com.classroom.ksh.model.UsersSettingsModel;
import com.classroom.ksh.repository.interfaces.UsersRepositoryInterface;
import com.classroom.ksh.service.interfaces.UsersServiceInterface;
import com.classroom.ksh.service.mappers.UsersMapper;
import com.classroom.ksh.service.utils.PasswordUtil;
import com.classroom.ksh.viewentity.VUserlist;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class UsersService implements UsersServiceInterface {
	
	private final UsersRepositoryInterface userRepo;
	private final UsersMapper userMapper;
	private final PasswordUtil passwordUtil;

	@Override
	@Transactional
	public String saveUser(UsersModel user) {
		 Users entity = userMapper.toEntity(user);

		    // Encode the raw password before saving.
		    entity.setPassword(passwordUtil.encode(user.getPassword()));

		    // New registrations must start unverified.
		    entity.setEmailVerified(false);

		    return userRepo.saveUser(entity);
	}

	@Override
	@Transactional
	public List<UsersModel> getAllUsers() {
		return userMapper.toModelList(userRepo.getAllUsers());
	}

	@Override
	@Transactional
	public List<UsersModel> getAllAllUsers() {
		List<UsersModel> models = new ArrayList<UsersModel>();
		models.addAll(userMapper.toModelList(userRepo.getAllUsers()));
		models.addAll(userMapper.toModelList(userRepo.getAllSuspendedUsers()));
		models.addAll(userMapper.toModelList(userRepo.getAllRemovedUsers()));
		return models;
	}

	@Override
	@Transactional
	public List<UsersModel> getAllRemovedUsers() {
		return userMapper.toModelList(userRepo.getAllRemovedUsers());
	}

	@Override
	@Transactional
	public List<UsersModel> getAllSuspendedUsers() {
		return userMapper.toModelList(userRepo.getAllSuspendedUsers());
	}

	@Override
	@Transactional
	public String updateUser(UsersModel user) {
		return userRepo.updateUser(userMapper.toEntity(user));
	}

	@Override
	@Transactional
	public UsersModel getByUserId(String userId) {
		Users entity = userRepo.getByUserId(userId);
		if (entity == null) {
			 throw new ResourceNotFoundException("User");
		}
		return userMapper.toModel(entity);
	}

	@Override
	@Transactional
	public String removeUser(UsersModel user) {
		return userRepo.removeUser(userMapper.toEntity(user));
	}

	@Override
	@Transactional
	public String suspendUser(UsersModel user) {
		return userRepo.suspendUser(userMapper.toEntity(user));
	}

	@Override
	@Transactional
	public String adminUser(UsersModel user) {
		return userRepo.adminUser(userMapper.toEntity(user));
	}

	@Override
	@Transactional
	public String changePassword(UsersModel user) {
		return userRepo.changePassword(userMapper.toEntity(user));
	}

	@Override
	@Transactional
	public List<UsersModel> getUsersByAdminStatus(AdminStatus status) {
		return userMapper.toModelList(userRepo.getUsersByAdminStatus(status));
	}

	@Override
	@Transactional
	public List<VUserlist> getUserListViews() {
		return userRepo.getUserListViews();
	}

	@Override
	@Transactional
	public VUserlist getUserListViewByMembershipId(String membershipId) {
		VUserlist view = userRepo.getUserListViewByMembershipId(membershipId);
		if (view == null) {
			 throw new ResourceNotFoundException("User");
		}
		return view;
	}
	
	@Override
	@Transactional
	public Users getUserEntityById(String userId) {
	    Users user = userRepo.getByUserId(userId);
	    if (user == null) {
	        throw new ResourceNotFoundException("User");
	    }
	    return user;
	}

	@Override
	@Transactional
	public void verifyEmail(String userId) {

	    Users user = getUserEntityById(userId);

	    user.setEmailVerified(true);

	    userRepo.updateUser(user);
	}

	@Override
	@Transactional
	public void resetPassword(String userId, String newPassword) {

	    Users user = getUserEntityById(userId);

	    // Encode the new password.
	    user.setPassword(passwordUtil.encode(newPassword));

	    // Persist the updated entity.
	    userRepo.updateUser(user);
	}

	@Override
	@Transactional
	public UsersSettingsModel getSettingsById(String userId) {
		return userMapper.toSettings(userRepo.getByUserId(userId));
	}

	@Override
	@Transactional
	public String saveSettings(UsersSettingsModel user) {
		System.out.println("In Service - " + user);
		return userRepo.saveSettings(user);
	}

}

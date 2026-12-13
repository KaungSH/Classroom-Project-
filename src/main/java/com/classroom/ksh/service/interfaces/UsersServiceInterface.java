package com.classroom.ksh.service.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.AdminStatus;
import com.classroom.ksh.model.UsersModel;
import com.classroom.ksh.model.UsersSettingsModel;
import com.classroom.ksh.viewentity.VUserlist;

public interface UsersServiceInterface {
	public String saveUser(UsersModel user);
	public List<UsersModel> getAllUsers();
	public List<UsersModel> getAllAllUsers();
	public List<UsersModel> getAllRemovedUsers();
	public List<UsersModel> getAllSuspendedUsers();
	public String updateUser(UsersModel user);
	public UsersModel getByUserId(String userId);
	public String removeUser(UsersModel user);
	public String suspendUser(UsersModel user);
	public String adminUser(UsersModel user);
	public String changePassword(UsersModel user);
	public List<UsersModel> getUsersByAdminStatus(AdminStatus status);
	public List<VUserlist> getUserListViews();
	public VUserlist getUserListViewByMembershipId(String membershipId);
	public Users getUserEntityById(String userId);
	public void verifyEmail(String userId);
	public void resetPassword(String userId, String newPassword);
	public UsersSettingsModel getSettingsById(String userId);
	public String saveSettings(UsersSettingsModel user);

}

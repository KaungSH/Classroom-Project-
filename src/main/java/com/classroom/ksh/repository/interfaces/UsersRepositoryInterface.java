package com.classroom.ksh.repository.interfaces;

import java.util.List;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.AdminStatus;
import com.classroom.ksh.model.UsersSettingsModel;
import com.classroom.ksh.viewentity.VUserlist;

public interface UsersRepositoryInterface {
	public String saveUser(Users user);
	public List<Users> getAllUsers();
	public List<Users> getAllRemovedUsers();
	public List<Users> getAllSuspendedUsers();
	public String updateUser(Users user);
	public Users getByUserId(String userId);
	public String removeUser(Users user);
	public String suspendUser(Users user);
	public String adminUser(Users user);
	public String changePassword(Users user);
	public List<Users> getUsersByAdminStatus(AdminStatus status);
	public List<VUserlist> getUserListViews();
	public VUserlist getUserListViewByMembershipId(String membershipId);
	public String saveSettings(UsersSettingsModel model);

}

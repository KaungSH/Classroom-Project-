package com.classroom.ksh.controller;

import javax.mail.MessagingException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.classroom.ksh.entity.Users;
import com.classroom.ksh.enums.OtpPurpose;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.UsersModel;
import com.classroom.ksh.service.interfaces.LoginServiceInterface;
import com.classroom.ksh.service.interfaces.UsersServiceInterface;
import com.classroom.ksh.service.utils.SaveImgUtil;
import com.classroom.ksh.service.OtpService;
import com.classroom.ksh.service.RememberMeService;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class AuthController {
	
	private final LoginServiceInterface loginService;
	private final UsersServiceInterface userService;
	private static final String PENDING_VERIFICATION_USER = "pendingVerificationUserId";
	private static final String PENDING_PASSWORD_RESET_USER = "pendingPasswordResetUserId";
	private final OtpService otpService;
	private final SaveImgUtil saveImgUtil;
	private final RememberMeService rememberMeService;
	
	@GetMapping("/login")
	public ModelAndView login() {
		return new ModelAndView("users/login", "login", new LoginModel());
	}
	
	@PostMapping("/login") 
	public String login(@ModelAttribute("login")@Validated LoginModel login, BindingResult bindingResult, HttpSession oldsession, HttpServletRequest request, HttpServletResponse response, @RequestParam(value = "rememberMe", defaultValue = "false") boolean rememberMe, Model model) {
		if(bindingResult.hasErrors()) {
			return "users/login";
		}
		LoginModel login2 = loginService.findByEmail(login.getEmail());
		if(login2 == null) {
			model.addAttribute("error", "There is no account with that email.");
			model.addAttribute("login", login);
			return "users/login"; 
		}
		boolean isCorrectPass = loginService.validatePassword(login2.getPassword(), login.getPassword());
		if (isCorrectPass == false) {
			model.addAttribute("error", "Invalid Email or Wrong Password");
			model.addAttribute("login", login);
			return "users/login";
		}
		oldsession.invalidate();
		HttpSession session = request.getSession(true);
		session.setAttribute("loggedInUser", login2);
		// Handle Remember Me.
		rememberMeService.rememberLogin(
		    login2.getUserId(),
		    rememberMe,
		    request,
		    response
		);
		return "redirect:/home";
	}

	@GetMapping("/register")
	public ModelAndView register() {
	    return new ModelAndView("users/register", "user", new UsersModel());
	}

	@PostMapping("/register")
	public String register(@ModelAttribute("user") @Validated UsersModel user, BindingResult bindingResult, Model model, @RequestParam(value = "coverImgPart", required = false) Part imgPart, HttpServletRequest request) {
	    if (bindingResult.hasErrors()) {
	        return "users/register";
	    }
	    if (loginService.findByEmail(user.getEmail()) != null) {
	        model.addAttribute("error", "An account with that E-Mail already exists.");
	        model.addAttribute("user", user);
	        return "users/register";
	    }
	    // Save profile image.
	    user.setProfileImgPath(saveImgUtil.saveImgFile(imgPart));
	    // The service encodes the password and saves the user.
	    String userId = userService.saveUser(user);
	    // Retrieve the persisted Users entity.
	    Users savedUser = userService.getUserEntityById(userId);
	    // Remember the account awaiting verification.
	    request.getSession().setAttribute(PENDING_VERIFICATION_USER, userId);
	    try {
	        // Generate and send the email verification OTP.
	        otpService.generateAndSendOtp(savedUser, OtpPurpose.EMAIL_VERIFICATION);
	        return "redirect:/verify-email";
	    } catch (MessagingException e) {
	        model.addAttribute("error", "Your account was created, but the verification email could not be sent. Please try requesting another code.");
	        return "emailVerification";
	    }
	}
	
	@GetMapping("/verify-email")
	public String showEmailVerification(HttpServletRequest request) {
	    String userId = (String) request.getSession().getAttribute(PENDING_VERIFICATION_USER);
	    if (userId == null) {
	        return "redirect:/register";
	    }
	    return "users/emailVerification";
	}
	
	@PostMapping("/verify-email")
	public String verifyEmail(@RequestParam("otp") String submittedOtp, HttpServletRequest request, Model model) {
	    String userId = (String) request.getSession().getAttribute(PENDING_VERIFICATION_USER);
	    if (userId == null) {
	        return "redirect:/register";
	    }
	    Users user = userService.getUserEntityById(userId);
	    boolean verified = otpService.verifyOtp(user, OtpPurpose.EMAIL_VERIFICATION, submittedOtp);

	    if (!verified) {
	        model.addAttribute("error","Invalid or expired verification code. Please try again.");
	        return "users/emailVerification";
	    }

	    // Mark the account's email as verified.
	    userService.verifyEmail(userId);

	    // Remove the pending verification session attribute.
	    request.getSession().removeAttribute(PENDING_VERIFICATION_USER);
	    model.addAttribute("success", "Your email has been successfully verified. You can now log in.");
	    return "redirect:/login";
	}
	
	@PostMapping("/resend-otp")
	public String resendOtp(HttpServletRequest request, Model model) {
	    String verificationUserId = (String) request.getSession().getAttribute(PENDING_VERIFICATION_USER);
	    String resetUserId = (String) request.getSession().getAttribute(PENDING_PASSWORD_RESET_USER);
	    String userId;
	    OtpPurpose purpose;
	    String redirectPage;
	    if (verificationUserId != null) {
	        userId = verificationUserId;
	        purpose = OtpPurpose.EMAIL_VERIFICATION;
	        redirectPage = "redirect:/verify-email";
	    } else if (resetUserId != null) {
	        userId = resetUserId;
	        purpose = OtpPurpose.PASSWORD_RESET;
	        redirectPage = "redirect:/reset-password";
	    } else {
	        return "redirect:/login";
	    }

	    try {
	        Users user = userService.getUserEntityById(userId);
	        otpService.generateAndSendOtp(user, purpose);
	        return redirectPage;
	    } catch (MessagingException e) {
	        model.addAttribute("error", "Unable to send the verification code. Please try again.");
	        if (purpose == OtpPurpose.EMAIL_VERIFICATION) {
	            return "emailVerification";
	        }
	        return "resetPassword";
	    } catch (IllegalStateException e) {
	        model.addAttribute("error", e.getMessage());
	        if (purpose == OtpPurpose.EMAIL_VERIFICATION) {
	            return "emailVerification";
	        }
	        return "resetPassword";
	    }
	}
	
	@GetMapping("/profile/edit")
	public ModelAndView profileEdit(HttpSession session) {
		LoginModel model = (LoginModel) session.getAttribute("loggedInUser");
		return new ModelAndView("userEdit", "user", userService.getByUserId(model.getUserId()));
	}
	
	@PostMapping("/profile/edit")
	public String profileEdit(@ModelAttribute("user")@Validated UsersModel user, BindingResult bindingResult, Model model, @RequestParam(value ="coverImgPart", required = false) Part imgPart, HttpSession session) {
		if(bindingResult.hasErrors()) {
			return "userEdit";
		}
		if(imgPart != null) {
			user.setProfileImgPath(saveImgUtil.saveImgFile(imgPart));
		}
		userService.updateUser(user);
		return "redirect:/home";
	}
	
	@GetMapping("/password/old")
	public String passwordOld() {
		return "users/pass-old";
	}
	
	@PostMapping("/password/old")
	public String passwordOld(HttpSession session, Model model, @RequestParam(value ="newPassword") String newPass, @RequestParam(value ="newPassword") String newPass2, @RequestParam(value ="oldPass") String oldPass) {
		LoginModel login = (LoginModel) session.getAttribute("loggedInUser");
		UsersModel userModel = userService.getByUserId(login.getUserId());
		if(!newPass.equals(newPass2)) {
			model.addAttribute("error", "Re-Enter your new Password.");
			return "users/pass-old";
		}
		if(loginService.validatePassword(login.getPassword(), oldPass)) {
			userModel.setPassword(newPass);
			userService.changePassword(userModel);
			rememberMeService.revokeAllTokens(userModel.getUserId());
			return "redirect:/home";
		}
		model.addAttribute("error", "Incorrect Old Password.");
		return "users/pass-old";
	}
	
	@GetMapping("/forgot-password")
	public String forgotPassword() {
	    return "users/forgotPassword";
	}
	
	@PostMapping("/forgot-password")
	public String requestPasswordReset(@RequestParam("email") String email, HttpServletRequest request, Model model) {
	    LoginModel account = loginService.findByEmail(email);
	    // Only verified accounts can request a password reset.
	    if (account != null &&
	            Boolean.TRUE.equals(account.getEmailVerified())) {
	        try {
	            Users user = userService.getUserEntityById(account.getUserId());
	            otpService.generateAndSendOtp(user, OtpPurpose.PASSWORD_RESET);
	            request.getSession().setAttribute(PENDING_PASSWORD_RESET_USER, user.getUserId());
	        } catch (MessagingException e) {
	            model.addAttribute("error", "We couldn't send the password-reset email. Please try again later.");
	            return "users/forgotPassword";
	        }
	    }

	    // Use the same response whether the account exists or not.
	    return "redirect:/reset-password";
	}
	
	@GetMapping("/reset-password")
	public String resetPassword() {
	    return "users/resetPassword";
	}
	
	@PostMapping("/reset-password")
	public String resetPassword(@RequestParam("otp") String submittedOtp, @RequestParam("password") String newPassword, @RequestParam("confirmPassword") String confirmPassword, HttpServletRequest request, Model model) {
	    String userId = (String) request.getSession().getAttribute(PENDING_PASSWORD_RESET_USER);
	    if (userId == null) {
	        model.addAttribute("error", "Please request a password-reset code first.");
	        return "users/forgotPassword";
	    }
	    // Validate the new password.
	    if (newPassword == null || newPassword.length() < 8 || newPassword.length() > 25 || !newPassword.matches("^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@#$%^&+=!_]).*$")) {
	        model.addAttribute("error", "Password must be 8-25 characters and contain uppercase, lowercase, numeric and special characters.");
	        return "users/resetPassword";
	    }
	    // Check password confirmation.
	    if (!newPassword.equals(confirmPassword)) {
	        model.addAttribute("error", "The passwords do not match.");
	        return "users/resetPassword";
	    }

	    Users user = userService.getUserEntityById(userId);

	    // Verify the OTP.
	    boolean verified = otpService.verifyOtp(user, OtpPurpose.PASSWORD_RESET, submittedOtp);

	    if (!verified) {
	        model.addAttribute("error", "Invalid or expired verification code. Please try again.");
	        return "users/resetPassword";
	    }

	    // Update the password using BCrypt.
	    userService.resetPassword(userId, newPassword);
	    rememberMeService.revokeAllTokens(userId);

	    // Remove the pending reset session attribute.
	    request.getSession().removeAttribute(PENDING_PASSWORD_RESET_USER);

	    return "redirect:/login?passwordReset=success";
	}
	
	@GetMapping("/logout")
	public String logout(HttpServletRequest request, HttpServletResponse response) {

	    // Revoke this browser's persistent login token.
	    rememberMeService.revokeCurrentToken(request, response);

	    // Destroy the current session.
	    HttpSession session = request.getSession(false);

	    if (session != null) {
	        session.invalidate();
	    }

	    return "redirect:/login";
	}

}

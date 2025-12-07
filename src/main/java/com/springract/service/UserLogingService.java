package com.springract.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.springract.entity.UserInfo;
import com.springract.repository.UserInfoRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor

public class UserLogingService {

	private final UserInfoRepository userInfoRepository;

	public String saveUserLog(String name, String email) {
		UserInfo userInfo = new UserInfo();
		userInfo.setName(name);
		userInfo.setEmail(email);
		userInfoRepository.save(userInfo);
		return "User log saved successfully";
	}

	public List<UserInfo> getAllUsers() {
		return userInfoRepository.findAll();
	}
	
	public void updateUser(Long id, String name, String email) {
	    Optional<UserInfo> userOpt = userInfoRepository.findById(id);
	    if (userOpt.isPresent()) {
	        UserInfo user = userOpt.get();
	        user.setName(name);  // Only update name
	        // email remains unchanged
	        userInfoRepository.save(user);
	    }
	}


}
package com.asif.springboot.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.asif.springboot.repository.AdminRepository;
@Service
public class AdminService {
	@Autowired
	AdminRepository adminRepository;

	public boolean checkAdmin(String username, String password) {
		try {
			password =AESUtil.encrypt(password);
		} catch (Exception e) {
		
			e.printStackTrace();
			return false;
		}
		Long count=adminRepository.validateAdmin(username, password);
		return count==0?false:true;
	}

}

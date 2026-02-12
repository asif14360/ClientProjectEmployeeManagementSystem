package com.asif.springboot.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.asif.springboot.model.Admin;

public interface AdminRepository extends JpaRepository<Admin, String> {


    @Query(value = "SELECT COUNT(*) > 0 FROM admin WHERE username = :username AND password = :password", nativeQuery = true)
    Long validateAdmin(@Param("username") String username,
                          @Param("password") String password);

}

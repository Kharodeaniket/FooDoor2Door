package com.jsp.service;

import com.jsp.entity.User;
import java.util.List;

public interface UserService {
    void saveUser(User user);
    User findByEmail(String email);
    User getUserById(int id);
    List<User> getUsersByRole(String role);
}
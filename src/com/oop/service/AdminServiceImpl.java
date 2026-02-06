package com.oop.service;

import java.util.ArrayList;
import java.util.List;
import com.oop.model.Admin;

public class AdminServiceImpl implements AdminService {
    private List<Admin> admin;

    public AdminServiceImpl() {
        admin = new ArrayList<>();
        // Mock users (replace with database in production)
        admin.add(new Admin("admin", "admin123"));
        admin.add(new Admin("user1", "pass123"));
    }

    @Override
    public boolean validateAdmin(String username, String password) {
        for (Admin admins : admin) {
            if (admins.getUsername().equals(username) && admins.getPassword().equals(password)) {
                return true;
            }
        }
        return false;
    }
}
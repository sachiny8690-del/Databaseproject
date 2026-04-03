package com.aadhaar.controller;

import com.aadhaar.model.User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class AadhaarController {

   
    @RequestMapping("/login")
    public String showLogin(Model model) {

        
        model.addAttribute("user", new User());
        return "login";
    }

  
    @RequestMapping("/loginData")
    public String loginData(@ModelAttribute("user") User user, Model model) {

     
        if (user.getPassword().equals("admin123")) {

            model.addAttribute("aadhaar", user.getAadhaar());
            model.addAttribute("mobile", user.getMobile());

            return "success";   // correct password
        } else {
            model.addAttribute("error", "❌ Wrong Password!");
            return "login";     // wrong password
        }
    }
}

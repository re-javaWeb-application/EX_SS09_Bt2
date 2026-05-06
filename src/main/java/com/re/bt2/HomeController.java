package com.re.bt2;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CookieValue;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.ui.Model;

@Controller
public class HomeController {

    @GetMapping("/home")
    public String homePage(
            @CookieValue(name = "guest_name", required = false, defaultValue = "Khách lạ") String guestName,
            Model model) {
        
        if (guestName == null || guestName.equals("Khách lạ")) {
            model.addAttribute("msg", "Chào khách lạ");
        } else {
            model.addAttribute("msg", "Chào mừng " + guestName + " trở lại!");
        }
        
        return "home-page";
    }
}

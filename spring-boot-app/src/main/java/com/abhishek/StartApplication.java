package com.abhishek;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@SpringBootApplication
@Controller
public class StartApplication {

    @GetMapping("/")
    public String index(final Model model) {
    model.addAttribute("title", "Version 2 - Spring Boot CI/CD Pipeline using Jenkins");
    model.addAttribute("msg", "Application automatically deployed to AWS EKS using ArgoCD GitOps");
    return "index";
}
    public static void main(String[] args) {
        SpringApplication.run(StartApplication.class, args);
    }

}

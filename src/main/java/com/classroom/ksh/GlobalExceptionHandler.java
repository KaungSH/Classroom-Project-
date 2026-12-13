package com.classroom.ksh;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import com.classroom.ksh.exceptions.NotAllowedException;
import com.classroom.ksh.exceptions.ResourceNotFoundException;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(ResourceNotFoundException.class)
    public String handleResourceNotFound(ResourceNotFoundException ex, Model model) {
        model.addAttribute("errorMessage", ex.getMessage());
        model.addAttribute("contentPage", "error/404.jsp");
        return "layout";
    }
    
    @ExceptionHandler(NotAllowedException.class)
    public String handleResourceNotFound(NotAllowedException ex, Model model) {
        model.addAttribute("errorMessage", ex.getMessage());
        model.addAttribute("contentPage", "error/403.jsp");
        return "layout";
    }
}
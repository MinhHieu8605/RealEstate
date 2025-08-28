package com.javaweb.api.web;

import com.javaweb.model.dto.RegisterDTO;
import com.javaweb.service.impl.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.validation.Valid;

@RestController(value = "RegisterAPI")
@RequestMapping("/register")
@Tag(name = "Register")
public class RegisterApi {
    @Autowired
    private UserService userService;
    @Operation(summary = "register")
    @PostMapping
    public ResponseEntity<RegisterDTO> register(@Valid @RequestBody RegisterDTO newUser) {
        return ResponseEntity.ok(userService.register(newUser));
    }
}

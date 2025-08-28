package com.javaweb.model.dto;

import lombok.Getter;
import lombok.Setter;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Positive;

@Getter
@Setter
public class RegisterDTO {
    @NotBlank(message = "firstName is mandatory")
    private String firstName;
    @NotBlank(message = "lastName is mandatory")
    private String lastName;
    private String phone;
    @NotBlank(message = "username is mandatory")
    private String userName;
    private String email;
    @NotBlank(message = "password is mandatory")
    private String password;
    private Long status;
}

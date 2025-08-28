package com.javaweb.converter;

import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.RegisterDTO;
import com.javaweb.repository.RoleRepository;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class RegisterConverter {
    @Autowired
    private ModelMapper modelMapper;
    @Autowired
    private RoleRepository roleRepository;

    public UserEntity convertToEntity(RegisterDTO registerDTO) {
        UserEntity userEntity = modelMapper.map(registerDTO, UserEntity.class);
        userEntity.setFullName(registerDTO.getFirstName() + " " + registerDTO.getLastName());
        return userEntity;
    }
}

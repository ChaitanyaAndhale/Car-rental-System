package lk.ijse.spring.service;/*
    @author Chaitanya
*/

import lk.ijse.spring.dto.DriverDTO;
import lk.ijse.spring.dto.LoginDTO;

public interface LoginService {

    void saveLogin (LoginDTO dto);

    LoginDTO loginToSystem(String username);


}

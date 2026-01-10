package lk.ijse.spring.dto;/*
    @author Chaitanya
*/

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@AllArgsConstructor
@NoArgsConstructor
@Data
@ToString
public class LoginDTO {

    private String role;
    private String username;
    private String password;
}

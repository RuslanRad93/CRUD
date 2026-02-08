package web.DAO;

import org.springframework.stereotype.Repository;
import web.models.User;

import java.util.List;

@Repository
public interface UserDao {
    List<User>getAllUsers();
    void saveUser(User user);
    User getUserById(Long id);
    void deleteUser(Long id);
}

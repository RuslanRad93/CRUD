package web.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import web.DAO.UserDao;
import web.models.User;

import java.util.List;

@Service
public class UserService {

    private final UserDao userDao;

    // Spring 4.3+ автоматически внедряет зависимости через единственный конструктор без @Autowired
    public UserService(UserDao userDao){
        this.userDao=userDao;
    }

    @Transactional(readOnly=true)
    public List<User> getAllUsers() {
    return userDao.getAllUsers();
    }

    @Transactional
    public void saveUser(User user){
        userDao.saveUser(user);
    }

    @Transactional
    public void deleteUser(Long id){
        userDao.deleteUser(id);
    }

    @Transactional
    public User getUserById(Long id){
        return userDao.getUserById(id);
    }

    public UserDao getUserDao() {
        return userDao;
    }
}

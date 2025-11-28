package vn.Duc.services.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import vn.Duc.entity.User;
import vn.Duc.repository.UserRepository;
import vn.Duc.services.UserService;
@Service

public class UserServiceImpl  implements UserService {
	@Autowired
	UserRepository userRepo;
	public UserServiceImpl(UserRepository uerRepo) {
		super();
		this.userRepo = uerRepo;
	}

	@Override
	public User findByUsername(String username) {
		return userRepo.findByUsername(username);
	}

	@Override
	public User findByUsernameAndPassword(String username, String password) {
		return userRepo.findByUsernameAndPassword(username, password);
	}

	@Override
	public User findByUsernameAndEmail(String username, String email) {
		return userRepo.findByUsernameAndEmail(username, email);
	}

	@Override
	public boolean existsById(String username) {
		return userRepo.existsByUsername(username);
	}

	@Override
	public void save(User user) {
		userRepo.save(user);
		
	}

}

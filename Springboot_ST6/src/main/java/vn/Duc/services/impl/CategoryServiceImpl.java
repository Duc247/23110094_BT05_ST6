package vn.Duc.services.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import vn.Duc.entity.Category;
import vn.Duc.repository.CategoryRepository;
import vn.Duc.services.CategoryService;


@Service
public class CategoryServiceImpl implements CategoryService{
	@Autowired
	CategoryRepository categoryRepo;

	public CategoryServiceImpl(CategoryRepository categoryRepo) {
		super();
		this.categoryRepo = categoryRepo;
	}

	@Override
	public void deleteById(Integer id) {
		categoryRepo.deleteById(id);
	}
	@Override
	public List<Category> findAll() {
		return categoryRepo.findAll();
	}

	@Override
	public Page<Category> findAll(Pageable pageable) {
		return categoryRepo.findAll(pageable);
	}

	@Override
	public List<Category> findByCategoryNameContaining(String name) {
		return categoryRepo.findByCategoryNameContaining(name);
	}

	@Override
	public Page<Category> findByCategoryNameContaining(String name, Pageable pageable) {
		return categoryRepo.findByCategoryNameContaining(name, pageable);
	}

	@Override
	public Optional<Category> findById(Integer id) {
		return categoryRepo.findById(id);
	}

	@Override
	public <S extends Category> S save(S entity) {
		return categoryRepo.save(entity);
	}
	
	

}

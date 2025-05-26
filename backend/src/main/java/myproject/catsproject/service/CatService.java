package myproject.catsproject.service;

import myproject.catsproject.domain.Cat;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public interface CatService {
    public Cat save(Cat cat);
    List<Cat> findAll();
    Cat findById(Long id);
    void deleteCatById(Long id);
}

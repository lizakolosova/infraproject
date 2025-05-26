package myproject.catsproject.service.implementation;

import myproject.catsproject.domain.Cat;
import myproject.catsproject.repository.CatRepository;
import myproject.catsproject.service.CatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CatServiceImpl implements CatService {

    private final CatRepository catRepository;

    @Autowired
    public CatServiceImpl(CatRepository catRepository) {
        this.catRepository = catRepository;
    }
    @Override
    public List<Cat> findAll() {
        return catRepository.findAll();
    }

    @Override
    public Cat findById(Long id) {
        Optional<Cat> cat = catRepository.findById(id);
        if (cat.isPresent()) {
         return cat.get();
        }
        else throw new NullPointerException();
    }

    @Override
    public void deleteCatById(Long id) {
        catRepository.deleteById(id);
    }

    @Override
    public Cat save(Cat cat) {
        catRepository.save(cat);
        return cat;
    }
}

package myproject.catsproject.controller;

import myproject.catsproject.domain.Cat;
import myproject.catsproject.service.CatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@CrossOrigin(origins = "http://localhost")
@RequestMapping("/api/cats")
public class CatApiController {

    private final CatService catService;

    @Autowired
    public CatApiController(CatService catService) {
        this.catService = catService;
    }

    @GetMapping
    public List<Cat> getAllCats() {
        return catService.findAll();
    }

    @GetMapping("/{id}")
    public Cat getCatById(@PathVariable Long id) {
        return catService.findById(id);
    }

    @DeleteMapping("/{id}")
    public void deleteCat(@PathVariable Long id) {
        catService.deleteCatById(id);
    }

    @PostMapping
    public Cat addCat(@RequestBody Cat cat) {
        return catService.save(cat);
    }
}


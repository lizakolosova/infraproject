package myproject.catsproject.domain;


import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.Getter;

import java.util.List;


@Setter
@Getter
@NoArgsConstructor
@AllArgsConstructor
@Entity
public class Cat {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private int age;
    private String breed;
    private String color;
    private String favouriteToy;
    private String image;
    private String personalityTraits;

    @ManyToMany
    @JsonBackReference
    private List<Food> foods;

    @Override
    public String toString() {
        return "Cat{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", breed='" + breed + '\'' +
                ", color='" + color + '\'' +
                ", image='" + image + '\'' +
                ", favouriteToy='" + favouriteToy + '\'' +
                ", personalityTraits='" + personalityTraits + '\'' +
                '}';
    }
}

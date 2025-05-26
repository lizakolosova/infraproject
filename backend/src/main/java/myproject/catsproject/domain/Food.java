package myproject.catsproject.domain;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
public class Food {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;

    @Enumerated(EnumType.STRING)
    private FoodType type;

    private String brand;
    private String suitableForBreeds;
    private double price;
    private int stock;

    @ManyToMany(mappedBy = "foods")
    private List<Cat> cats;

    @Override
    public String toString() {
        return "Food{" +
                "type=" + type +
                ", brand='" + brand + '\'' +
                ", suitableForBreeds='" + suitableForBreeds + '\'' +
                ", price=" + price +
                ", stock=" + stock +
                ", name='" + name + '\'' +
                '}';
    }
}

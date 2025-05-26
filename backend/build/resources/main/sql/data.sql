INSERT INTO cat (age, breed, color, favourite_toy, image, name, personality_traits)
VALUES
    (4, 'Stray', 'Ginger with white spots', 'Yarn Ball', 'cat1.jpg', 'Rudolf', 'Playful, Affectionate'),
    (2, 'Persian', 'White', 'Yarn Ball', 'whiskers.jpg', 'Whiskers', 'Playful, Affectionate'),
    (1, 'Maine Coon', 'Grey', 'Feather Wand', 'bella.jpg', 'Bella', 'Adventurous, Curious'),
    (3, 'British Shorthair', 'Blue', 'Catnip Mouse', 'oliver.jpg', 'Oliver', 'Chill, Independent'),
    (1, 'Ragdoll', 'Blue Bicolor', 'Soft Blanket', 'luna.jpg', 'Luna', 'Sweet, Affectionate'),
    (4, 'Bengal', 'Spotted Brown', 'Laser Pointer', 'momo.jpg', 'Momo', 'Energetic, Playful'),
    (5, 'Siamese', 'Seal Point', 'Interactive Ball', 'simba.jpg', 'Simba', 'Curious, Talkative'),
    (3, 'Sphynx', 'Pinkish (Hairless)', 'Heated Bed', 'snowball.jpg', 'Snowball', 'Playful, Cuddly');


-- Stray
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('MeowMix', 'Tasty Treats', 10.99, 50, 'All Breeds', 'TREAT');

-- Persian
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Royal Canin', 'Persian Adult', 20.49, 30, 'Persian', 'DRY');

-- Maine Coon
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Blue Buffalo', 'Indoor Health', 18.99, 25, 'Maine Coon', 'DRY');

-- British Shorthair
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Purina', 'Pro Plan Focus', 16.99, 40, 'British Shorthair', 'DRY');

-- Ragdoll
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Hills Science Diet', 'Ragdoll Formula', 19.49, 35, 'Ragdoll', 'WET');

INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Wellness', 'Core RawRev', 24.99, 20, 'Bengal', 'DRY');

-- Siamese
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Sheba', 'Perfect Portions', 12.99, 60, 'Siamese', 'WET');

-- Sphynx
INSERT INTO food (brand, name, price, stock, suitable_for_breeds, type)
VALUES ('Natural Balance', 'Skin & Coat Formula', 22.99, 15, 'Sphynx', 'TREAT');


INSERT INTO cat_foods (cats_id, foods_id) VALUES
                                              (1, 1), -- Rudolf eats MeowMix Tasty Treats
                                              (2, 2), -- Whiskers eats Whiskas Salmon Dinner
                                              (3, 3), -- Bella eats Blue Wilderness Salmon
                                              (4, 4), -- Oliver eats Royal Canin British Shorthair
                                              (5, 5), -- Luna eats Fancy Feast Classic Tuna
                                              (6, 6), -- Momo eats Hill's Science Diet
                                              (7, 7), -- Simba eats Iams Healthy Naturals
                                              (8, 8);-- Snowball eats Natural Balance Ultra Premium
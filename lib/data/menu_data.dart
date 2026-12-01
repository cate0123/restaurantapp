
import '../services/cart_services.dart';

/// Menu per category. Category names must match the home page exactly.
/// Prices are in Rand. Each food item has its own image URL.

const Map<String, List<FoodItem>> menuData = {
  'Specials': [
    FoodItem(
      name: 'Family Combo',
      description: '2 large pizzas, 4 drinks and chips',
      price: 349.00,
      image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Burger & Chips Deal',
      description: 'Beef burger, chips and a cold drink',
      price: 89.00,
      image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Lunch Special',
      description: 'Chicken, pap and gravy with a side salad',
      price: 75.00,
      image: 'https://images.unsplash.com/photo-1532550907401-a500c9a57435?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Breakfast': [
    FoodItem(
      name: 'Full English Breakfast',
      description: 'Eggs, bacon, sausage, grilled tomato and toast',
      price: 85.00,
      image: 'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Omelette',
      description: 'Three-egg omelette with cheese and mushrooms',
      price: 62.00,
      image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Pancakes',
      description: 'Stack of pancakes with syrup and butter',
      price: 55.00,
      image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Lunch': [
    FoodItem(
      name: 'Chicken & Pap',
      description: 'Grilled chicken, pap and tomato gravy',
      price: 79.00,
      image: 'https://images.unsplash.com/photo-1532550907401-a500c9a57435?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Beef Stew & Rice',
      description: 'Slow-cooked beef stew served with rice',
      price: 89.00,
      image: 'https://images.unsplash.com/photo-1534939561126-855b8675edd7?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Chicken Wrap',
      description: 'Grilled chicken wrap with chips',
      price: 68.00,
      image: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Supper': [
    FoodItem(
      name: 'Rump Steak',
      description: '300g rump with chips and salad',
      price: 145.00,
      image: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Lamb Chops',
      description: 'Grilled lamb chops with roast veg and mash',
      price: 165.00,
      image: 'https://images.unsplash.com/photo-1603360946369-dc9bb6258143?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Grilled Hake',
      description: 'Hake fillet with rice and steamed veg',
      price: 120.00,
      image: 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Pizza': [
    FoodItem(
      name: 'Margherita',
      description: 'Tomato, mozzarella and basil',
      price: 79.00,
      image: 'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Pepperoni',
      description: 'Pepperoni and mozzarella',
      price: 99.00,
      image: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'BBQ Chicken',
      description: 'Chicken, onion and BBQ sauce',
      price: 109.00,
      image: 'https://images.unsplash.com/photo-1594007654729-407eedc4be65?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Burgers': [
    FoodItem(
      name: 'Classic Beef Burger',
      description: 'Beef patty, lettuce, tomato and cheese',
      price: 69.00,
      image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Chicken Burger',
      description: 'Crumbed chicken fillet with mayo',
      price: 65.00,
      image: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Double Cheese Burger',
      description: 'Two patties, double cheese',
      price: 89.00,
      image: 'https://images.unsplash.com/photo-1553979459-d2229ba7433a?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Drinks': [
    FoodItem(
      name: 'Coca-Cola 440ml',
      description: 'Ice cold can',
      price: 18.00,
      image: 'https://images.unsplash.com/photo-1554866585-cd94860890b7?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Fresh Orange Juice',
      description: 'Freshly squeezed, 350ml',
      price: 32.00,
      image: 'https://images.unsplash.com/photo-1600271886742-f049cd451bba?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Milkshake',
      description: 'Vanilla, chocolate or strawberry',
      price: 45.00,
      image: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Desserts': [
    FoodItem(
      name: 'Chocolate Cake',
      description: 'Rich chocolate cake slice',
      price: 48.00,
      image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Malva Pudding',
      description: 'Warm malva pudding with custard',
      price: 45.00,
      image: 'https://images.unsplash.com/photo-1519676867240-f03562e64548?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Ice Cream Sundae',
      description: 'Vanilla ice cream with chocolate sauce',
      price: 38.00,
      image: 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=900&q=80',
    ),
  ],

  'Pasta': [
    FoodItem(
      name: 'Spaghetti Bolognese',
      description: 'Beef mince in rich tomato sauce',
      price: 79.00,
      image: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Creamy Chicken Alfredo',
      description: 'Fettuccine, chicken and cream sauce',
      price: 89.00,
      image: 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?auto=format&fit=crop&w=900&q=80',
    ),
    FoodItem(
      name: 'Macaroni Cheese',
      description: 'Baked macaroni in cheese sauce',
      price: 65.00,
      image: 'https://images.unsplash.com/photo-1543339494-b4cd4f7ba686?auto=format&fit=crop&w=900&q=80',
    ),
  ],
};

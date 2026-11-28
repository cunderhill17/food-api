# Technical Choices 

1. In order to create a number of the data entries (measurements, variants, ingredients, dietary restrictions, etc.) I had AI help me come up with them and then I entered them manually into the database using `PHPMyAdmin`. 
- Rather than use Seeders / Factories, it was easier to create these one column entries myself by having a chat open that created the data and then I could manually enter them as it was only 1-2 words per entry, and they were real data rather than fake generated words 
- However, this was ristricted to the generic entries
- I didn't have AI help me create recipes, exact ingredient measures, or instructions, as there was no way to verify the authenticity without directly finding a correct recipe anyway. 

2. I chose to use the repository pattern in order to create a separation of resposibilities that would make it easier to update functions in the future as well as easier to test functionality with fake data
- for the intended size of my application, it may be a more robust solution than necessary, causing overhead where it wasn't needed. However, I had talked about the idea of the 'repository pattern' with my professor and decided to try implementing it on a smaller scale as I was learning about how the pieces fit together rather than being overwhelmed by it for the first time with a larger project 

3. I have a lot of foreign key relationships within my databases, which is could for connecting tables together, but when retrieving the table, the id doesn't exactly tell you what it is you're looking at. I need a way to replace the foreign keys with the data that they represent, in this case the names of a `cuisine` and a `food type`. My first try was: 

```php
public function getAllMeals() 
{
    return Meal::with(['mealType', 'cuisine'])->paginate(2);
}
```

However, what this did was return it as added objects within each meal, such as below: 

```json
 {
    "id": 1,
    "cuisine_id": 41,
    "meal_type_id": 41,
    "name": "Traditional Hummus",
    "prep_time": null,
    "cook_time": null,
    "portions": "Yields 3 1/4 cups, Serving Size: 2 tablespoons",
    "image": null,
    "slug": "traditional-hummus",
    "created_at": null,
    "updated_at": null,
    "meal_type": {
        "id": 41,
        "name": "Dip",
        "created_at": null,
        "updated_at": null
    },
    "cuisine": {
        "id": 41,
        "name": "Middle Eastern",
        "created_at": null,
        "updated_at": null
    }
}
```

To stream line the process as I'm getting used to reading the documentation, I submitted this 'question' to AI: 

```
right now, I'm getting the meal type and cuisine for each meal being returned, but I want is so that rather than the foreign keys within meal, it says the name of the meal type and cuisine

public function getAllMeals() 
{
    return Meal::with(['mealType', 'cuisine'])->paginate(2);
}
```

It returned back with results that gave me the solution I needed, but rather than simply accept that result, I asked for the part of the Laravel documentation that would provide an explanation for what it was suggesting. 

It suggested this: 

[**Database Pagination**](https://laravel.com/framework/docs/13.x/pagination?utm_source=chatgpt.com#paginator-instance-methods)
- specifically the section that mentions: `$paginator->through($callback)`
    - which to be frank was mentioned once, with no examples

I tried for another 30 minutes or so, but still couldn't find the documentation I was looking for, and was getting a bit frustrated, so I decided to set it aside for the day. 
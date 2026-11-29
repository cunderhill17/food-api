# Food API


## Table of Contents


## API Routes: 

### **`Get All Recipes`**

Retrieve a list of all available recipes

**End Point:**

```
GET /meals
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| per_page | integer | no |  15 | Number of recipes to return per page. Accepts values between 1 and 100 |

**Behaviour**

Users select between 1 and 100 to determine the max number of results returned on a single page

- if omitted, the results default to 15 per page
- if a value outside of the range 1-100 or a non-integer value is provided, it will default to 15

**Example Request**

```
GET {{domain}}/meals?per_page=3
```

**Example Response**

```json
{
    "current_page": 1,
    "data": [
        {
            "id": 1,
            "name": "Traditional Hummus",
            "meal_type": "Dip",
            "cuisine": "Middle Eastern",
            "portion": "Yields 3 1/4 cups, Serving Size: 2 tablespoons"
        },
        {
            "id": 2,
            "name": "Classic Pesto",
            "meal_type": "Sauce",
            "cuisine": "Italian",
            "portion": "Yields 3/4 Cup, serving size: 1 tablespoon"
        },
        {
            "id": 3,
            "name": "Strawberries Romanoff",
            "meal_type": "Fruit Dessert",
            "cuisine": "French",
            "portion": "Yield: 4 Servings, serving size: about 3/4 cup strawberry mixture and 3 tablespoons whipped cream mixture"
        }
    ],
    "first_page_url": "{{domain}}/meals?page=1",
    "from": 1,
    "last_page": 2,
    "last_page_url": "{{domain}}/meals?page=2",
    "links": [
        {
            "url": null,
            "label": "&laquo; Previous",
            "page": null,
            "active": false
        },
        {
            "url": "{{domain}}/meals?page=1",
            "label": "1",
            "page": 1,
            "active": true
        },
        {
            "url": "{{domain}}/meals?page=2",
            "label": "2",
            "page": 2,
            "active": false
        },
        {
            "url": "{{domain}}/meals?page=2",
            "label": "Next &raquo;",
            "page": 2,
            "active": false
        }
    ],
    "next_page_url": "{{domain}}/meals?page=2",
    "path": "{{domain}}/meals",
    "per_page": 3,
    "prev_page_url": null,
    "to": 3,
    "total": 5
}
```

### **`Get Single Meal`**

Retrieve a specific meal using the corresponding `slug`

**End Point:**

```
GET /meals/{slug}
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| {slug} | string | yes |  n/a | Use the meals corresponding slug line to retrieve more detailed information about the meal |


**Behaviour**

Users can use the meals corresponding slug line to retrieve more detailed information about a specific meal

- if omitted, the results will default to the `get all meals` route which is the same route without the `slug` appended to the end


**Example Request**

```
GET {{domain}}/meals/classic-pesto
```

**Example Response**

```json
{
    "id": 2,
    "name": "Classic Pesto",
    "meal_type": "Sauce",
    "cuisine": "Italian",
    "portion": "Yields 3/4 Cup, serving size: 1 tablespoon",
    "slug": "classic-pesto",
    "instructions": [
        {
            "id": 4,
            "order": 1,
            "instruction": "Drop nuts and garlic through food chute with food processor on; process until minced"
        },
        {
            "id": 5,
            "order": 2,
            "instruction": "Add oil; pulse 3 times. Add basil cheese, and salt; process until finely minced, scraping sides of bowl once"
        }
    ],
    "meal_ingredients": [
        {
            "id": 10,
            "quantity": "2.00",
            "measurement": "Tablespoon (tbsp)",
            "ingredient_variant": "Chopped",
            "ingredient": "Walnuts"
        },
        {
            "id": 11,
            "quantity": "2.00",
            "measurement": "Clove",
            "ingredient_variant": "Peeled",
            "ingredient": "Garlic"
        },
        {
            "id": 12,
            "quantity": "3.00",
            "measurement": "Tablespoon (tbsp)",
            "ingredient_variant": "Extra-Virgin",
            "ingredient": "Olive Oil"
        },
        {
            "id": 13,
            "quantity": "4.00",
            "measurement": "Cup (c)",
            "ingredient_variant": "Fresh",
            "ingredient": "Basil"
        },
        {
            "id": 14,
            "quantity": "0.50",
            "measurement": "Cup (c)",
            "ingredient_variant": "Grated",
            "ingredient": "Parmesan"
        },
        {
            "id": 15,
            "quantity": "0.25",
            "measurement": "Teaspoon (tsp)",
            "ingredient_variant": "plain",
            "ingredient": "Salt"
        }
    ]
}
```

### **`Search For A Meal`**

Retrieves a list of meals that include the given search string

**End Point:**

```
GET /search-meals
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| search | string | yes |  n/a | Use the search parameter to filter down meals based on name |


**Behaviour**

Use a piece of the name of the meal you're searching for in the search parameter of the URL

- if the search parameter isn't included, a 422 error will be generated with the following response

```json
{
    "message": "The search field is required.",
    "errors": {
        "search": [
            "The search field is required."
        ]
    }
}
```

- If the search parameter doesn't find any matching results, a pagination object will be returned but the data array inside of it will be empty

**Example Request**

```
GET {{domain}}/search-meals?search=clas
```

Or, you can also use multiple words by separating them with `%`

```
GET {{domain}}/search-meals?search=classic%pe
```

**Example Response**

```json
{
    "current_page": 1,
    "data": [
        {
            "id": 2,
            "name": "Classic Pesto",
            "meal_type": "Sauce",
            "cuisine": "Italian",
            "portion": "Yields 3/4 Cup, serving size: 1 tablespoon",
            "slug": "classic-pesto"
        }
    ],
    "first_page_url": "{{domain}}/search-meals?page=1",
    "from": 1,
    "last_page": 1,
    "last_page_url": "{{domain}}/search-meals?page=1",
    "links": [
        {
            "url": null,
            "label": "&laquo; Previous",
            "page": null,
            "active": false
        },
        {
            "url": "{{domain}}/search-meals?page=1",
            "label": "1",
            "page": 1,
            "active": true
        },
        {
            "url": null,
            "label": "Next &raquo;",
            "page": null,
            "active": false
        }
    ],
    "next_page_url": null,
    "path": "{{domain}}/search-meals",
    "per_page": 15,
    "prev_page_url": null,
    "to": 1,
    "total": 1
}
```
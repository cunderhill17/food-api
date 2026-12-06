# Food API

The `Food API` provides endpoints that allow users to retrieve a list of meals, filter meals based on specific criteria, search for meals by name, and access detailed information about individual meals.

## Table of Contents

1. [Application Requirements](#Application-Requirements)
2. [Languages Used](#Languages-Used)
3. [Installation](#Installation)
4. [Usage](#Usage)
5. [API Routes](#API-Routes)
    - [Get All Meals](#Get-All-Meals)
    - [Get A Single Meal](#Get-Single-Meal)
    - [Search Meals](#Search-For-A-Meal)
    - [Filter Meals](#Filter-Meals)
    - [Get All Cuisines](#Get-All-Cuisines)
    - [Get All Meal Types](#Get-All-Meal-Types)


## Application Requirements

- Composer
- Xampp
- Visual Studio Code (IDE)
- Postman (Testing Routes)


## Languages Used

- PHP (Laravel)
- MySQL


## Installation 

1. download or clone the project from GitHub to your local machine 
2. In order to run the project (the way it was set up) please ensure you have all software installed according to the above section tech / spec requirements. 
    - You can check if you have php and composer installed using the following commands in the terminal 
    - `php -v` and `composer -v`
    - If you're using XAMPP, MAMP or WAMP, PHP is included as part of the installation. However, you may need to add the PHP installation directory to your system's PATH environment variable before you can run PHP commands directly from the terminal 
    - to install composer you can use `https://getcomposer.org/Composer-Setup.exe` and follow the setup instructions
    - You may have to set up the path for PHP in your `environment variables`
        - `C:\xampp\php`
3. Once everything is properly installed, you can open the project in visual studio code 
4. Open a `terminal` on your computer and navigate to the backend folder within the project. Then run the command `composer install`
5. Afterward, create a copy of the `.env.example` file and rename it `.env` using the command:
    - `copy .env.example .env`
6. In the newly created `.env` file, you'll need to set up the database
    - if you want it to match with the `.sql` import, the database should be called `food_api`

```
DB_CONNECTION=mysql
DB_HOST=[you need to fill in this]
DB_PORT=[you need to fill in this]
DB_DATABASE=food_api
DB_USERNAME=[you need to fill in this]
DB_PASSWORD=[you need to fill in this]
```

7. You'll also need to generate the `APP_KEY` using `php artisan key:generate`
8. After all the dependencies have been installed, you'll want to import the `.sql` file into database in `phpMyAdmin` accessible through either xampp/wamp/mamp server that you're using. The most recent .sql file has been included in under `docs/database`

Then it's time to run the project. 

## Usage

1. Ensure that MySQL is running 
2. Navigate to the backend folder in your computer terminal and run the command `php artisan serve`
3. You can then test the various routes documented below in `Postman`
    - the `{{domain}}` is a combination of the URL returned after running `php artisan serve` and `/api`


## API Routes 

### **`Get All Meals`**

Retrieve a paginated list of available meals

**End Point:**

```
GET /meals
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| per_page | integer | no |  15 | Number of meals to return per page. Accepts values between 1 and 100 |

**Behaviour**

Users can specify how many meals they'd like to view per page with a minimum of 1 and a maximum of 100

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

Retrieve a single meal using its unique `slug`

**End Point:**

```
GET /meals/{slug}
```

**Path Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| {slug} | string | yes |  n/a | Use the meals corresponding slug to retrieve more detailed information about the meal |


**Behaviour**

Users can use the meals corresponding slug line to retrieve more detailed information about a specific meal

- if omitted, the corresponding URL will match the `get all meals` route and that end point will be fetched instead
- If a number or a non-matching slug is provided, a 404 error will be returned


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

Retrieves a paginated list of meals whose names match the provided search term

**End Point:**

```
GET /search-meals
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| search | string | yes |  n/a | Use the search parameter to filter down meals based on name |


**Behaviour**

Provide a search term containing part of or the entire name of the meal you're searching for in the search query parameter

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

- If no matching meals are found, a pagination object will still be returned but it's data array will be empty
- While this returns a paginated object similar to `get all meals` it doesn't accept the parameter `per_page`

**Example Request**

```
GET {{domain}}/search-meals?search=clas
```

Multi-word names can be provided by separating them with `%`. The `%` character can be supplied directly or URL-encoded as `%25`

```
GET {{domain}}/search-meals?search=classic%pe
```

```
GET {{domain}}/search-meals?search=classic%25pe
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

### **`Filter Meals`**

Retrieve a paginated list of available meals filtered by cuisine, meal type, or both

**End Point:**

```
GET /filter-meals
```

**Query Parameters**

| Parameter | Type | Required | Default | Description |
| --- | --- | :---: | :---: | --- |
| cuisine | string | no |  none | Filters available meals by provided query term |
| mealType | string | no |  none | Filters available meals by provided query term |

**Behaviour**

Users can filter meals by specifying a cuisine, meal type or both in the query parameters

- if both filters are omitted, the response defaults to a paginated list of all meals, still with a maximum of 15 items per page
- if a query parameter is provided that is neither `cuisine` or `mealType`, it will default to no parameters and again provide a paginated list of all meals.
- While this returns a paginated object similar to `get all meals` it doesn't accept the parameter `per_page`

**Example Request**

```
GET {{domain}}/filter-meals?cuisine=Italian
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
    "first_page_url": "{{domain}}/filter-meals?page=1",
    "from": 1,
    "last_page": 1,
    "last_page_url": "{{domain}}/filter-meals?page=1",
    "links": [
        {
            "url": null,
            "label": "&laquo; Previous",
            "page": null,
            "active": false
        },
        {
            "url": "{{domain}}/filter-meals?page=1",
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
    "path": "{{domain}}/filter-meals",
    "per_page": 15,
    "prev_page_url": null,
    "to": 1,
    "total": 1
}
```

### **`Get All Cuisines`**

Retrieve a list of all available cuisines

**End Point:**

```
GET /cuisines
```

**Query Parameters**

Not Applicable

**Behaviour**

Not Applicable

**Example Request**

```
GET {{domain}}/cuisines
```

**Example Response**

```json
[
    {
        "id": 1,
        "cuisine": "Polish"
    },
    {
        "id": 2,
        "cuisine": "Italian"
    },
    {
        "id": 3,
        "cuisine": "Chinese"
    },
    {
        "id": 4,
        "cuisine": "Japanese"
    },
    {
        "id": 5,
        "cuisine": "Korean"
    },
    {
        "id": 6,
        "cuisine": "Thai"
    },
    {
        "id": 7,
        "cuisine": "Vietnamese"
    },
    {
        "id": 8,
        "cuisine": "Indian"
    },
    {
        "id": 9,
        "cuisine": "Pakistani"
    },
    {
        "id": 10,
        "cuisine": "Lebanese"
    }
]
```

**Use Case**

`Cuisine` is one of the ways that meals can be filtered. By using the data returned by the `cuisines` endpoint, you guarantee that any cuisine you filter by is spelled properly and uses the proper capitalization. 


### **`Get All Meal Types`**

Retrieve a list of all available meal types

**End Point:**

```
GET /meal-types
```

**Query Parameters**

Not Applicable

**Behaviour**

Not Applicable

**Example Request**

```
GET {{domain}}/meal-types
```

**Example Response**

```json
[
    {
        "id": 1,
        "meal_type": "Pasta"
    },
    {
        "id": 2,
        "meal_type": "Seafood"
    },
    {
        "id": 3,
        "meal_type": "Salad"
    },
    {
        "id": 4,
        "meal_type": "Sandwich"
    },
    {
        "id": 5,
        "meal_type": "Burger"
    },
    {
        "id": 6,
        "meal_type": "Pizza"
    },
    {
        "id": 7,
        "meal_type": "Soup"
    },
    {
        "id": 8,
        "meal_type": "Stew"
    },
    {
        "id": 9,
        "meal_type": "Stir-Fry"
    },
    {
        "id": 10,
        "meal_type": "Casserole"
    }
]
```

**Use Case**

`Meal types` is one of the ways that meals can be filtered. By using the data returned by the `meal-types` endpoint, you guarantee that any meal type you filter by is spelled properly and uses the proper capitalization. 
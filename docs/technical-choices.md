# Technical Choices 

1. In order to create a number of the data entries (measurements, variants, ingredients, dietary restrictions, etc.) I had AI help me come up with them and then I entered them manually into the database using `PHPMyAdmin`. 
- Rather than use Seeders / Factories, it was easier to create these one column entries myself by having a chat open that created the data and then I could manually enter them as it was only 1-2 words per entry, and they were real data rather than fake generated words 
- However, this was ristricted to the generic entries
- I didn't have AI help me create recipes, exact ingredient measures, or instructions, as there was no way to verify the authenticity without directly finding a correct recipe anyway. 
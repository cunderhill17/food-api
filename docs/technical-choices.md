# Technical Choices 

1. In order to create a number of the data entries (measurements, variants, ingredients, dietary restrictions, etc.) I had AI help me come up with them and then I entered them manually into the database using `PHPMyAdmin`. 
- Rather than use Seeders / Factories, it was easier to create these one column entries myself by having a chat open that created the data and then I could manually enter them as it was only 1-2 words per entry, and they were real data rather than fake generated words 
- However, this was ristricted to the generic entries
- I didn't have AI help me create recipes, exact ingredient measures, or instructions, as there was no way to verify the authenticity without directly finding a correct recipe anyway. 

2. I chose to use the repository pattern in order to create a separation of resposibilities that would make it easier to update functions in the future as well as easier to test functionality with fake data
- for the intended size of my application, it may be a more robust solution than necessary, causing overhead where it wasn't needed. However, I had talked about the idea of the 'repository pattern' with my professor and decided to try implementing it on a smaller scale as I was learning about how the pieces fit together rather than being overwhelmed by it for the first time with a larger project 


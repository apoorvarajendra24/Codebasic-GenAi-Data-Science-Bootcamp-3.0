select * ,
concat(variant_name, "-", name) as item_name,
(price + variant_price) as total_price
from food_db.items
cross join food_db.variants;
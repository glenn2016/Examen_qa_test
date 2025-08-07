from pymongo import MongoClient
from bson import ObjectId
import json  
from robot.api.deco import keyword

class MongoDBLibrary:
    def __init__(self):
        self.client = None
        self.db = None

    @keyword
    def connect_to_mongo(self, uri, db_name):
        self.client = MongoClient(uri)
        self.db = self.client[db_name]

    @keyword
    def insert_product(self, data):
        # Si data est une string (passée depuis .robot), on la convertit en dict
        if isinstance(data, str):
            data = json.loads(data)

        # Validation manuelle

        # Vérifie que le champ 'title' est présent
        if "title" not in data or not data["title"]:
            raise ValueError("Le champ 'title' est obligatoire.")

        # Vérifie que le champ 'price' est bien un nombre (int ou float)
        if "price" in data and not isinstance(data["price"], (int, float)):
            raise ValueError("Le champ 'price' doit être un nombre (int ou float).")

        # Insertion si tout est valide
        result = self.db.products.insert_one(data)
        return str(result.inserted_id)
    
    @keyword
    def get_product_by_id(self, product_id):
        return self.db.products.find_one({"_id": ObjectId(product_id)})

    @keyword
    def update_product_price(self, product_id, new_price):
        result = self.db.products.update_one({"_id": ObjectId(product_id)}, {"$set": {"price": new_price}})
        return result.modified_count

    @keyword
    def delete_product(self, product_id):
        result = self.db.products.delete_one({"_id": ObjectId(product_id)})
        return result.deleted_count

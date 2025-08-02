from pymongo import MongoClient
from robot.api.deco import keyword, library

@library
class MongoLibrary:
    def __init__(self):
        self.client = None
        self.db = None

    @keyword("Connect To Mongo")
    def connect_to_mongo(self, uri, db_name):
        """Connect to MongoDB with URI and Database Name"""
        self.client = MongoClient(uri)
        self.db = self.client[db_name]

    @keyword("Disconnect From Mongo")
    def disconnect_from_mongo(self):
        """Disconnect from MongoDB"""
        if self.client:
            self.client.close()

    @keyword("Insert Document To Collection")
    def insert_document_to_collection(self, collection_name, document):
        """Insert a document into the specified collection"""
        return str(self.db[collection_name].insert_one(document).inserted_id)

    @keyword("Find Document From Collection")
    def find_document_from_collection(self, collection_name, query):
        """Find one document matching the query"""
        return self.db[collection_name].find_one(query)

    @keyword("Update Document In Collection")
    def update_document_in_collection(self, collection_name, query, new_values):
        """Update document(s) matching query with new values"""
        return self.db[collection_name].update_one(query, {'$set': new_values}).modified_count

    @keyword("Delete Document From Collection")
    def delete_document_from_collection(self, collection_name, query):
        """Delete document(s) matching query"""
        return self.db[collection_name].delete_one(query).deleted_count

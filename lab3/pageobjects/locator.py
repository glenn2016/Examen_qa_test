# locator.py
class Locator:
    BASE_URL = "https://api.ebay.com/sell/fulfillment/v1"
    CREATE = "/shipping_fulfillment"
    GET_ONE = "/shipping_fulfillment/{fulfillment_id}"
    GET_ALL = "/shipping_fulfillment"
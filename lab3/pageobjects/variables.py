# variables.py
import os

class Variables:
    EBAY_OAUTH_TOKEN = os.getenv('EBAY_OAUTH_TOKEN', '')
    TEST_ORDER_ID = "1234567890"
    INVALID_ORDER_ID = "INVALID_ORDER"
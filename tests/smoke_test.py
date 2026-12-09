import unittest
from payments.config import Config

class TestConfig(unittest.TestCase):
    def test_no_usdt_usdc_tether(self):
        config = Config()
        self.assertNotIn('USDT', config.get_all_values())
        self.assertNotIn('USDC', config.get_all_values())
        self.assertNotIn('Tether', config.get_all_values())

if __name__ == '__main__':
    unittest.main()
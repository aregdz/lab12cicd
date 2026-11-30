import os
import unittest
from app.main import home, health

class AppTests(unittest.TestCase):
    def setUp(self):
        os.environ["APP_VERSION"] = "test"
    def test_home(self):
        self.assertEqual(home()["message"], "Blue-Green Deployment")
    def test_health(self):
        self.assertEqual(health()["status"], "ok")
    def test_version(self):
        self.assertEqual(health()["version"], "test")

if __name__ == "__main__":
    unittest.main()

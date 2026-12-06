from django.test import TestCase

class BlogTests(TestCase):

    def test_homepage(self):
        response = self.client.get('/')
        self.assertEqual(response.status_code, 200)

    def test_admin_login(self):
        response = self.client.get('/admin/login/')
        self.assertEqual(response.status_code, 200)

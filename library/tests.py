from django.contrib.auth.models import Permission, User
from django.test import TestCase
from django.urls import reverse

from .models import Book


class BookAccessTests(TestCase):
    def setUp(self):
        self.book = Book.objects.create(title='T', author='A', description='D', price=1, isbn='123')
        self.reader = User.objects.create_user('lecteur', password='x')
        self.manager = User.objects.create_user('gestionnaire', password='x')
        self.manager.user_permissions.add(
            *Permission.objects.filter(codename__in=['change_book', 'delete_book']))

    def url(self, name):
        return reverse(f'library:{name}', args=[self.book.pk])

    def test_anonymous_is_redirected_to_login(self):
        response = self.client.get(reverse('library:book_list'))
        self.assertEqual(response.status_code, 302)

    def test_reader_can_read_but_not_modify(self):
        self.client.force_login(self.reader)
        self.assertEqual(self.client.get(self.url('book_detail')).status_code, 200)
        self.assertEqual(self.client.get(self.url('book_update')).status_code, 403)
        self.assertEqual(self.client.post(self.url('book_delete')).status_code, 403)
        self.assertEqual(Book.objects.count(), 1)

    def test_manager_can_delete(self):
        self.client.force_login(self.manager)
        self.assertEqual(self.client.get(self.url('book_update')).status_code, 200)
        self.assertEqual(self.client.post(self.url('book_delete')).status_code, 302)
        self.assertEqual(Book.objects.count(), 0)

from django.db import models
from django.urls import reverse

class Book(models.Model):
    title = models.CharField(max_length=255, verbose_name="Titre")
    author = models.CharField(max_length=255, verbose_name="Auteur")
    description = models.TextField(verbose_name="Description")
    cover = models.ImageField(upload_to='book_covers/', blank=True, null=True, verbose_name="Couverture")
    price = models.DecimalField(max_digits=5, decimal_places=2, verbose_name="Prix")
    isbn = models.CharField(max_length=13, unique=True, verbose_name="ISBN")
    
    class Meta:
        verbose_name = "Livre"
        verbose_name_plural = "Livres"

    def __str__(self):
        return self.title

    def get_absolute_url(self):
        return reverse('library:book_detail', args=[str(self.id)])

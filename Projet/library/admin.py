from django.contrib import admin
from .models import Book

@admin.register(Book)
class BookAdmin(admin.ModelAdmin):
    list_display = ['title', 'author', 'price', 'isbn']
    search_fields = ['title', 'author', 'isbn']
    list_filter = ['author']
    ordering = ['title']
    
    fieldsets = (
        ('Informations générales', {
            'fields': ('title', 'author', 'description')
        }),
        ('Détails', {
            'fields': ('price', 'isbn', 'cover')
        }),
    )

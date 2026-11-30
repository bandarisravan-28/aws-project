from django.db import models
from django.utils.text import slugify


class Post(models.Model):
    title = models.CharField(max_length=200)
    slug = models.SlugField(max_length=220, unique=True, blank=True)
    author = models.CharField(max_length=100, default="Admin")
    content = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)
    published = models.BooleanField(default=True)

    class Meta:
        ordering = ["-created_at"]

    def save(self, *args, **kwargs):
        if not self.slug:
            base_slug = slugify(self.title) or "post"
            candidate = base_slug
            number = 1
            while Post.objects.filter(slug=candidate).exclude(pk=self.pk).exists():
                number += 1
                candidate = f"{base_slug}-{number}"
            self.slug = candidate
        super().save(*args, **kwargs)

    def __str__(self):
        return self.title

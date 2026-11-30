from django.shortcuts import get_object_or_404, render
from .models import Post


def home(request):
    posts = Post.objects.filter(published=True)
    return render(request, "blog/home.html", {"posts": posts})


def post_detail(request, slug):
    post = get_object_or_404(Post, slug=slug, published=True)
    return render(request, "blog/post_detail.html", {"post": post})

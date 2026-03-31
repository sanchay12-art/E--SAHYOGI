"""
eSahyogi URL Configuration - Government Citizen Complaint Portal
"""
from django.contrib import admin
from django.urls import path, include
from django.conf import settings
from django.conf.urls.static import static
from django.views.static import serve
from django.http import HttpResponse

def serve_index(request):
    index_path = settings.PUBLIC_DIR / 'index.html'
    if not index_path.exists():
        return HttpResponse('<h1>Not Found</h1>', status=404)
    with open(index_path, 'r', encoding='utf-8') as f:
        return HttpResponse(f.read(), content_type='text/html')

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include('complaints.urls')),
    path('js/<path:path>', serve, {'document_root': str(settings.PUBLIC_DIR)}),
    path('locales/<path:path>', serve, {'document_root': str(settings.PUBLIC_DIR)}),
    path('', serve_index),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)

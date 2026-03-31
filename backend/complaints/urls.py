from django.urls import path
from . import views

urlpatterns = [
    path('departments/', views.api_departments),
    path('stats/', views.api_stats),
    path('complaints/', views.api_complaint_create),
    path('complaints/<str:code>/', views.api_complaint_by_code),
]

from django.contrib import admin
from .models import Department, Complaint, Attachment


@admin.register(Department)
class DepartmentAdmin(admin.ModelAdmin):
    list_display = ['name', 'email', 'is_active']


class AttachmentInline(admin.TabularInline):
    model = Attachment
    extra = 0


@admin.register(Complaint)
class ComplaintAdmin(admin.ModelAdmin):
    list_display = ['code', 'title', 'department', 'status', 'created_at']
    list_filter = ['status', 'department', 'priority']
    search_fields = ['code', 'title', 'name', 'email']
    inlines = [AttachmentInline]


@admin.register(Attachment)
class AttachmentAdmin(admin.ModelAdmin):
    list_display = ['complaint', 'original_name', 'uploaded_at']

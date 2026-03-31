"""
eSahyogi API - Complaint create, track, departments, stats
"""
import json
import os
import random
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
from django.views.decorators.http import require_http_methods
from .models import Department, Complaint, Attachment


def _json(data, status=200):
    return JsonResponse(data, status=status, safe=False)


@require_http_methods(["GET"])
def api_departments(request):
    depts = list(Department.objects.filter(is_active=True).values('id', 'name', 'description', 'email', 'phone'))
    return _json({'departments': depts})


@require_http_methods(["GET"])
def api_stats(request):
    total = Complaint.objects.count()
    pending = Complaint.objects.filter(status='Pending').count() + Complaint.objects.filter(status='In Progress').count()
    resolved = Complaint.objects.filter(status='Resolved').count()
    return _json({
        'total': total,
        'pending': pending,
        'resolved': resolved,
        'departments': Department.objects.filter(is_active=True).count(),
    })


@require_http_methods(["GET"])
def api_complaint_by_code(request, code):
    try:
        c = Complaint.objects.select_related('department').prefetch_related('attachments').get(code=code.upper())
    except Complaint.DoesNotExist:
        return _json({'error': 'Complaint not found'}, 404)
    updates = [{'date': c.created_at.strftime('%Y-%m-%d'), 'status': c.status, 'description': f'Status: {c.status}'}]
    if c.updated_at != c.created_at:
        updates.append({'date': c.updated_at.strftime('%Y-%m-%d'), 'status': 'Updated', 'description': 'Details updated'})
    return _json({
        'id': c.code,
        'code': c.code,
        'title': c.title,
        'description': c.description,
        'category': c.category,
        'department': c.department.name,
        'priority': c.priority,
        'status': c.status,
        'progress': c.progress,
        'location': c.location,
        'name': c.name,
        'email': c.email,
        'phone': c.phone,
        'state': c.state,
        'city': c.city,
        'pincode': c.pincode,
        'area': c.area,
        'created': c.created_at.isoformat(),
        'updated': c.updated_at.isoformat(),
        'updates': updates,
        'files': [request.build_absolute_uri(a.file.url) for a in c.attachments.all()],
    })


@csrf_exempt
@require_http_methods(["POST"])
def api_complaint_create(request):
    if request.content_type and 'multipart/form-data' in request.content_type:
        name = request.POST.get('name', '').strip()
        email = request.POST.get('email', '').strip()
        phone = request.POST.get('phone', '').strip()
        state = request.POST.get('state', '')
        city = request.POST.get('city', '')
        pincode = request.POST.get('pincode', '').strip()
        area = request.POST.get('area', '').strip()
        title = request.POST.get('title', '').strip()
        description = request.POST.get('description', '').strip()
        category = request.POST.get('category', '')
        priority = request.POST.get('priority', '')
        department_name = request.POST.get('department', '').strip()
        location = request.POST.get('location', '').strip() or 'Location not specified'
    else:
        try:
            body = json.loads(request.body)
        except Exception:
            return _json({'error': 'Invalid JSON'}, 400)
        name = body.get('name', '').strip()
        email = body.get('email', '').strip()
        phone = body.get('phone', '').strip()
        state = body.get('state', '')
        city = body.get('city', '')
        pincode = body.get('pincode', '').strip()
        area = body.get('area', '').strip()
        title = body.get('title', '').strip()
        description = body.get('description', '').strip()
        category = body.get('category', '')
        priority = body.get('priority', '')
        department_name = body.get('department', '').strip()
        location = body.get('location', '').strip() or 'Location not specified'

    if not name or len(name) < 2:
        return _json({'error': 'Valid name required'}, 400)
    if not email or '@' not in email:
        return _json({'error': 'Valid email required'}, 400)
    if not phone or len(phone) != 10:
        return _json({'error': 'Valid 10-digit phone required'}, 400)
    if not state or not city:
        return _json({'error': 'State and city required'}, 400)
    if not pincode or len(pincode) != 6:
        return _json({'error': 'Valid 6-digit pincode required'}, 400)
    if not title or len(title) < 5:
        return _json({'error': 'Title minimum 5 characters'}, 400)
    if not description or len(description) < 10:
        return _json({'error': 'Description minimum 10 characters'}, 400)
    if not department_name:
        return _json({'error': 'Department required'}, 400)

    dept = Department.objects.filter(name__icontains=department_name).first()
    if not dept:
        dept = Department.objects.filter(is_active=True).first()
    if not dept:
        return _json({'error': 'Department not found. Please run seed.'}, 400)

    code = f"CMP-{random.randint(1000, 9999)}"
    while Complaint.objects.filter(code=code).exists():
        code = f"CMP-{random.randint(1000, 9999)}"

    complaint = Complaint.objects.create(
        code=code,
        name=name,
        email=email,
        phone=phone,
        state=state,
        city=city,
        pincode=pincode,
        area=area,
        title=title,
        description=description,
        category=category,
        priority=priority,
        department=dept,
        location=location,
        status='Pending',
        progress=10,
    )

    if request.content_type and 'multipart/form-data' in request.content_type and request.FILES:
        for key in request.FILES:
            for f in request.FILES.getlist(key):
                if f.size > 10 * 1024 * 1024:
                    continue
                Attachment.objects.create(complaint=complaint, file=f, original_name=getattr(f, 'name', '') or '')

    return JsonResponse({
        'id': complaint.code,
        'code': complaint.code,
        'title': complaint.title,
        'status': 'Pending',
        'message': 'Complaint submitted successfully',
    }, status=201)

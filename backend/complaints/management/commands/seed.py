from django.core.management.base import BaseCommand
from complaints.models import Department


class Command(BaseCommand):
    help = 'Seed departments for eSahyogi'

    def handle(self, *args, **options):
        depts = [
            {'name': 'Municipal Corporation', 'description': 'Roads, garbage, streetlights', 'email': 'municipal@esahyogi.gov.in', 'phone': '+91-1800-111-001'},
            {'name': 'Public Works Department', 'description': 'Infrastructure, bridges', 'email': 'pwd@esahyogi.gov.in', 'phone': '+91-1800-111-002'},
            {'name': 'Water Department', 'description': 'Water supply, sanitation', 'email': 'water@esahyogi.gov.in', 'phone': '+91-1800-111-003'},
            {'name': 'Electricity Board', 'description': 'Power supply, outages', 'email': 'electricity@esahyogi.gov.in', 'phone': '+91-1800-111-004'},
            {'name': 'Police Department', 'description': 'Public safety, traffic', 'email': 'police@esahyogi.gov.in', 'phone': '+91-1800-111-005'},
            {'name': 'Health Department', 'description': 'Public health, medical', 'email': 'health@esahyogi.gov.in', 'phone': '+91-1800-111-006'},
            {'name': 'Education Department', 'description': 'Schools, education', 'email': 'education@esahyogi.gov.in', 'phone': '+91-1800-111-007'},
            {'name': 'Anti-Corruption Bureau', 'description': 'Corruption complaints', 'email': 'acb@esahyogi.gov.in', 'phone': '+91-1800-111-008'},
        ]
        for d in depts:
            Department.objects.get_or_create(name=d['name'], defaults=d)
        self.stdout.write(self.style.SUCCESS(f'Created {len(depts)} departments.'))

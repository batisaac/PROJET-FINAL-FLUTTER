import json
from pathlib import Path
from django.conf import settings
from django.http import JsonResponse
from django.views.decorators.http import require_GET
from django.views.decorators.csrf import csrf_exempt

DATA_DIR = settings.DATA_DIR


def _load_json(filename):
    path = Path(DATA_DIR) / filename
    if not path.exists():
        return {} if filename == 'statistiques.json' else []
    with open(path, 'r', encoding='utf-8') as f:
        try:
            return json.load(f)
        except json.JSONDecodeError as e:
            print(f"Erreur décodage {filename}: {e}")
            return {} if filename == 'statistiques.json' else []


# ─── Auth ───────────────────────────────────────────────────────────────────

@csrf_exempt
def login(request):
    if request.method == 'POST':
        return JsonResponse({
            'success': True,
            'message': 'Code OTP envoyé',
            'otp_simule': '1234',
        })
    return JsonResponse({'error': 'Méthode non autorisée'}, status=405)


@csrf_exempt
def verify_otp(request):
    if request.method == 'POST':
        return JsonResponse({
            'success': True,
            'token': 'demo-token-sira-2024',
            'user': {
                'id': 1,
                'nom': 'Koné Ibrahim',
                'email': 'kone.ibrahim@email.ci',
                'telephone': '+225 01 01 02 03 04',
                'roles': ['acheteur', 'fournisseur', 'admin'],
            },
        })
    return JsonResponse({'error': 'Méthode non autorisée'}, status=405)


# ─── Produits ───────────────────────────────────────────────────────────────

@csrf_exempt
@require_GET
def product_list(request):
    produits = _load_json('produits.json')
    categorie = request.GET.get('categorie')
    query = request.GET.get('q', '').lower()
    if categorie:
        produits = [p for p in produits if p.get('categorie') == categorie]
    if query:
        produits = [p for p in produits if query in (p.get('nom', '') or '').lower()]
    return JsonResponse(produits, safe=False)


@csrf_exempt
@require_GET
def product_detail(request, pk):
    produits = _load_json('produits.json')
    produit = next((p for p in produits if p.get('id') == pk), None)
    if not produit:
        return JsonResponse({'error': 'Produit non trouvé'}, status=404)
    return JsonResponse(produit)


# ─── Fournisseurs ───────────────────────────────────────────────────────────

@csrf_exempt
@require_GET
def provider_list(request):
    return JsonResponse(_load_json('fournisseurs.json'), safe=False)


@csrf_exempt
@require_GET
def provider_detail(request, pk):
    providers = _load_json('fournisseurs.json')
    provider = next((p for p in providers if p.get('id') == pk), None)
    if not provider:
        return JsonResponse({'error': 'Fournisseur non trouvé'}, status=404)
    return JsonResponse(provider)


# ─── Commandes ──────────────────────────────────────────────────────────────

@csrf_exempt
@require_GET
def order_list(request):
    return JsonResponse(_load_json('commandes.json'), safe=False)


@csrf_exempt
@require_GET
def order_detail(request, pk):
    orders = _load_json('commandes.json')
    order = next((o for o in orders if o.get('id') == pk), None)
    if not order:
        return JsonResponse({'error': 'Commande non trouvée'}, status=404)
    return JsonResponse(order)


# ─── Transporteurs ──────────────────────────────────────────────────────────

@csrf_exempt
@require_GET
def carrier_list(request):
    return JsonResponse(_load_json('transporteurs.json'), safe=False)


# ─── Abonnements ────────────────────────────────────────────────────────────

@csrf_exempt
@require_GET
def subscription_list(request):
    return JsonResponse(_load_json('abonnements.json'), safe=False)


# ─── Statistiques / Dashboard ───────────────────────────────────────────────

@csrf_exempt
@require_GET
def stats(request):
    return JsonResponse(_load_json('statistiques.json'))


@csrf_exempt
@require_GET
def dashboard(request):
    stats_data = _load_json('statistiques.json')
    produits = _load_json('produits.json')
    commandes = _load_json('commandes.json')
    fournisseurs = _load_json('fournisseurs.json')
    transporteurs = _load_json('transporteurs.json')

    return JsonResponse({
        'statistiques': stats_data,
        'produits': produits[:5],
        'commandes': commandes[:5],
        'fournisseurs': fournisseurs,
        'transporteurs': transporteurs,
    })

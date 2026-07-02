from django.urls import path
from . import views

urlpatterns = [
    path('auth/login/', views.login, name='api-login'),
    path('auth/otp/', views.verify_otp, name='api-otp'),
    path('products/', views.product_list, name='api-products'),
    path('products/<int:pk>/', views.product_detail, name='api-product'),
    path('providers/', views.provider_list, name='api-providers'),
    path('providers/<int:pk>/', views.provider_detail, name='api-provider'),
    path('orders/', views.order_list, name='api-orders'),
    path('orders/<str:pk>/', views.order_detail, name='api-order'),
    path('carriers/', views.carrier_list, name='api-carriers'),
    path('subscriptions/', views.subscription_list, name='api-subscriptions'),
    path('stats/', views.stats, name='api-stats'),
    path('dashboard/', views.dashboard, name='api-dashboard'),
]

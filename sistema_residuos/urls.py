from django.urls import path
from . import views

urlpatterns = [
    path('', views.portal_inicio, name='portal_inicio'),
    path('login/', views.login_view, name='login'),
    path('logout/', views.logout_view, name='logout'),
    path('rutas/', views.mis_rutas_view, name='mis_rutas'),
    path('rutas/<int:retiro_id>/completar/', views.completar_retiro_view, name='completar_retiro',),
    path('retiros/editar/<int:id>/', views.editar_retiro, name='editar_retiro'),

    #rutas API RESTful
    path('api/retiros/', views.RetiroListCreateAPIView.as_view(), name='api_retiro_list_create',),
    path('api/retiros/<int:pk>/', views.RetiroDetailAPIView.as_view(), name='api_retiro_detail',),

]


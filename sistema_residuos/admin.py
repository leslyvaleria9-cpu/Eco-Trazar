from django.contrib import admin
from .models import (
    Cobro, Conductor, DestinoFinal, EmpresaCliente, Retiro, TipoResiduo, Vehiculo
)

admin.site.site_header = 'EcoTrazar Spa - Administración central Ley REP'
admin.site.site_title = 'Portal EcoTrazar'
admin.site.index_title = 'Gestión operativa y Trazabilidad'


@admin.register(EmpresaCliente)
class EmpresaClienteAdmin(admin.ModelAdmin):
    list_display = ('rut_empresa', 'razon_social','telefono', 'correo', 'direccion')
    search_fields = ('rut_empresa', 'razon_social')
    list_per_page = 10


@admin.register(TipoResiduo)
class TipoResiduoAdmin(admin.ModelAdmin):
    list_display = ('nombre', 'codigo_rep', 'tarifa_kg')
    list_filter = ('codigo_rep',)
    search_fields = ('nombre',)

@admin.register(Conductor)
class ConductorAdmin(admin.ModelAdmin):
    list_display = ('rut', 'nombre_completo', 'telefono', 'licencia', 'user')
    search_fields = ('rut', 'nombre_completo')

@admin.register(Vehiculo)
class VehiculoAdmin(admin.ModelAdmin):
    list_display = (
        'patente',
        'modelo',
        'capacidad_max_kg',
        'revision_tecnica_vencimiento',
    )
    list_filter= ('revision_tecnica_vencimiento', 'modelo')
    search_fields = ('patente',)

@admin.register(DestinoFinal)
class DestinoFinalAdmin(admin.ModelAdmin):
    list_display = (
        'nombre',
        'tipo_destino',
        'direccion'
    )


@admin.register(Retiro)
class RetiroAdmin(admin.ModelAdmin):
    list_display=(
        'id',
        'fecha_retiro',
        'empresa',
        'tipo_residuo',
        'conductor',
        'vehiculo',
        'peso_kg',
        'estado',
    )
    list_filter = ('estado', 'tipo_residuo', 'fecha_retiro')
    search_fields  = ('empresa__razon_social','conductor__nombre_completo', 'vehiculo_patente,')
    list_per_page = 15
    fields = (
        'empresa',
        'tipo_residuo',
        'fecha_retiro',
        'conductor',
        'vehiculo',
        'estado',
    )

@admin.register(Cobro)
class CobroAdmin(admin.ModelAdmin):
    list_display = (
        'id',
        'retiro',
        'monto_neto',
        'iva',
        'total',
        'estado_pago',
        'metodo_pago',
        'fecha_pago',
    )
    list_filter = ('estado_pago', 'metodo_pago')
    search_fields = ('retiro__empresa__razon_social', 'retiro__id')
    readonly_fields = ('monto_neto', 'iva', 'total')
    
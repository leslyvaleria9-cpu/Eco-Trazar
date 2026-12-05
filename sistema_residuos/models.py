import re
from django.core.exceptions import ValidationError
from django.db import models
from decimal import Decimal
from django.contrib.auth.models import User

#tipo de residuos (con su tarifa por kg)
class TipoResiduo(models.Model):
    nombre = models.CharField(max_length=100)
    codigo_rep = models.CharField(max_length=50)
    tarifa_kg = models.DecimalField(max_digits=8, decimal_places=2)

    def __str__(self):
        return self.nombre


#transporte
class Vehiculo(models.Model):
    patente = models.CharField(max_length=10)
    modelo = models.CharField(max_length=100)
    capacidad_max_kg = models.DecimalField(max_digits=10, decimal_places=2)
    anio_fabricacion = models.PositiveIntegerField(verbose_name= 'Año de Fabricación')
    revision_tecnica_vencimiento = models.DateField(verbose_name='Fecha de vencimiento de revisión técnica')

    def __str__(self):
        return f'{self.patente} - {self.modelo} ({self.anio_fabricacion})'


#conductor
class Conductor(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE)
    rut = models.CharField(max_length=12)
    nombre_completo = models.CharField(max_length=150)
    correo = models.EmailField()
    licencia = models.CharField(max_length=50)
    licencia_vencimiento = models.DateField( verbose_name='Fecha de vencimiento de licencia de conducir')
    telefono = models.CharField(max_length=20)

    def clean(self):
        super().clean()
        rut_limpio = self.rut.strip().upper()

        patron = r'^(\d{1,2}\.?\d{3}\.?\d{3}-[\dKk])$'
        if not re.match(patron, rut_limpio):
            raise ValidationError({
                'rut': ({
                    'El rut ingresado no es válido. Debe tener el formato'
                    '12.345.678-9 o 12345678-K'
                })
            })

    def __str__(self):
        return self.nombre_completo


#empresa generadora
class EmpresaCliente(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE,null= True, blank= True)
    rut_empresa = models.CharField(max_length=12)
    razon_social = models.CharField(max_length=150)
    correo = models.EmailField()
    direccion = models.CharField(max_length=200)
    telefono = models.CharField(max_length=20)

    def __str__(self):
        return self.razon_social



#proceso final
class DestinoFinal(models.Model):
    nombre = models.CharField(max_length=150)
    tipo_destino = models.CharField(max_length=100)
    direccion = models.CharField(max_length=200)

    def __str__(self):
        return f'{self.nombre} ({self.tipo_destino})'

#operacion central
class Retiro(models.Model):
    empresa = models.ForeignKey(EmpresaCliente, on_delete=models.CASCADE)
    tipo_residuo = models.ForeignKey(TipoResiduo, on_delete=models.CASCADE)
    conductor = models.ForeignKey(Conductor, on_delete=models.CASCADE)
    vehiculo = models.ForeignKey(Vehiculo, on_delete=models.CASCADE)
    fecha_retiro = models.DateField()
    estado = models.CharField(max_length=20, default='Pendiente')
    peso_kg = models.DecimalField(max_digits=10, decimal_places=2, default=0, null=True, blank=True)
    foto_comprobante_pesaje = models.ImageField(upload_to='comprobantes/', null=True, blank=True)
    destino = models.ForeignKey(DestinoFinal, on_delete=models.CASCADE, null=True,blank=True)

    def __str__(self):
        return f'Retiro #{self.id} - {self.empresa.razon_social}'


#negocio=cobro
class Cobro(models.Model):
    retiro = models.OneToOneField(Retiro, on_delete=models.CASCADE)
    monto_neto = models.DecimalField(max_digits=10, decimal_places=2, editable=False)
    iva = models.DecimalField(max_digits=10, decimal_places=2, editable=False)
    total = models.DecimalField(max_digits=10, decimal_places=2, editable=False)
    estado_pago = models.CharField(max_length=20, default='Pendiente')
    metodo_pago = models.CharField(max_length=50, blank=True, null=True)
    fecha_pago = models.DateTimeField(null=True, blank=True)

    def save(self, *args, **kwargs):
        tarifa = self.retiro.tipo_residuo.tarifa_kg
        self.monto_neto = Decimal(self.retiro.peso_kg)* Decimal(tarifa)
        self.iva = self.monto_neto * Decimal('0.19')
        self.total = self.monto_neto +self.iva
        super().save(*args, **kwargs)

    def __str__(self):
        return f'Cobro retiro #{self.retiro.id} -${self.total} ({self.estado_pago})'



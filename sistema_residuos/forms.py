import os
from django import forms
from django.core.exceptions import ValidationError
from .models import Retiro


class CompletarRetiroForm(forms.ModelForm):

  class Meta:
    model = Retiro
    fields = [
        'peso_kg',
        'foto_comprobante_pesaje',
        'destino',
    ]

    widgets = {
        'peso_kg': forms.NumberInput(
            attrs={
                'class': 'form-control',
                'placeholder': 'Ej: 4250 o 4250.50',
                'step': 'any',
            }
        ),
        'foto_comprobante_pesaje': forms.ClearableFileInput(
            attrs={'class': 'form-control'}
        ),
        'destino': forms.Select(attrs={'class': 'form-select'}),
    }
    labels = {
        'peso_kg': 'Peso Certificado en Báscula / Romana (Kg)',
        'foto_comprobante_pesaje': 'Fotografía comprobante de pesaje oficial',
        'destino': 'Planta de destino final / Reciclaje',
    }

  def __init__(self, *args, **kwargs):
    super().__init__(*args, **kwargs)

    self.fields['peso_kg'].required = True
    self.fields['destino'].required = True
    self.fields['destino'].empty_label = 'Seleccione la Planta de Destino...'
 
    if self.instance and self.instance.pk and self.instance.foto_comprobante_pesaje:
      self.fields['foto_comprobante_pesaje'].required = False
    else:
      self.fields['foto_comprobante_pesaje'].required = True


  def clean_peso_kg(self):
    peso = self.cleaned_data.get('peso_kg')
    if peso is not None and peso <= 0:
      raise ValidationError('El peso certificado debe ser mayor a 0 kg.')
    return peso


  def clean_foto_comprobante_pesaje(self):
    foto = self.cleaned_data.get('foto_comprobante_pesaje')


    if not foto and self.instance and self.instance.foto_comprobante_pesaje:
      return self.instance.foto_comprobante_pesaje

    if not foto:
      raise ValidationError(
          'La fotografía del comprobante de pesaje es obligatoria según la Ley'
          ' REP.'
      )

    nombre_archivo = foto.name
    extension = os.path.splitext(nombre_archivo)[1].lower()
    extensiones_permitidas = ['.jpg', '.jpeg', '.png']

    if extension not in extensiones_permitidas:
      raise ValidationError(
          f'Formato de archivo ({extension}) no permitido. Debe adjuntar una'
          ' imagen JPG o PNG.'
      )

    return foto
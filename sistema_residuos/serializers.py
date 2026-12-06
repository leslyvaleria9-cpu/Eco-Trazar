import os
from rest_framework import serializers
from .models import (
    Conductor,
    DestinoFinal,
    EmpresaCliente,
    Retiro,
    TipoResiduo,
    Vehiculo,
)


class EmpresaClienteSerializer(serializers.ModelSerializer):
    class Meta:
        model = EmpresaCliente
        fields = "__all__"


class ConductorSerializer(serializers.ModelSerializer):
    class Meta:
        model = Conductor
        fields = "__all__"


class VehiculoSerializer(serializers.ModelSerializer):
    class Meta:
        model = Vehiculo
        fields = "__all__"


class DestinoFinalSerializer(serializers.ModelSerializer):
    class Meta:
        model = DestinoFinal
        fields = "__all__"


class TipoResiduoSerializer(serializers.ModelSerializer):
    class Meta:
        model = TipoResiduo
        fields = "__all__"


# Serializador principal
class RetiroSerializer(serializers.ModelSerializer):
    class Meta:
        model = Retiro
        fields = "__all__"

    # 1. Validación peso mayor a 0 kg
    def validate_peso_kg(self, value):
        if value is not None and value <= 0:
            raise serializers.ValidationError(
                "El peso certificado debe ser obligatoriamente un número mayor a cero (0 KG)."
            )
        return value

    # 2. Formato imagen permitida (.jpg, .jpeg, .png)
    def validate_foto_comprobante_pesaje(self, value):
        if value:
            extension = os.path.splitext(value.name)[1].lower()
            extensiones_validas = [".jpg", ".jpeg", ".png"]

            if extension not in extensiones_validas:
                raise serializers.ValidationError(
                    "Formato no permitido. La fotografía del comprobante debe ser de tipo .jpg, .jpeg o .png."
                )
        return value
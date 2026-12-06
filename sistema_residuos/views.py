from rest_framework import status
from rest_framework.parsers import FormParser, MultiPartParser
from rest_framework.response import Response
from rest_framework.views import APIView
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import AuthenticationForm
from django.shortcuts import get_object_or_404, redirect, render
from .forms import CompletarRetiroForm
from .models import Cobro, Conductor, Retiro
from decimal import Decimal
from .serializers import RetiroSerializer

#vista de inicio
def login_view(request):
    if request.user.is_authenticated:
        return redirect('mis_rutas')

    if request.method == 'POST':
        form = AuthenticationForm(request, data=request.POST)
        if form.is_valid():
            user = form.get_user()
            login(request,user)
            return redirect('mis_rutas')
        else:
            messages.error( request, 'Usuario o contraseña incorrectos.Intente nuevamente')
    else:
        form = AuthenticationForm()

    return render(request, 'login.html',{'form':form})   

#vista cierre de sesion
def logout_view(request):
  logout(request)
  return redirect('portal_inicio')


#vista conductor
@login_required
def mis_rutas_view(request):
  
  try:
    conductor = request.user.conductor
    
    rutas_pendientes = Retiro.objects.filter(
        conductor=conductor, estado__in=['Pendiente', 'En Ruta']
    ).order_by('fecha_retiro')
    rutas_completadas = Retiro.objects.filter(
        conductor=conductor, estado='Completado'
    ).order_by('-fecha_retiro')
  except Conductor.DoesNotExist:
    
    conductor = None
    rutas_pendientes = Retiro.objects.filter(
        estado__in=['Pendiente', 'En Ruta']
    ).order_by('fecha_retiro')
    rutas_completadas = Retiro.objects.filter(estado='Completado').order_by(
        '-fecha_retiro'
    )

  return render(
      request,
      'conductor/mis_rutas.html',
      {
          'conductor': conductor,
          'rutas_pendientes': rutas_pendientes,
          'rutas_completadas': rutas_completadas,
      },
  )
@login_required
def editar_retiro(request, id):
  
  retiro = get_object_or_404(Retiro, id=id)

  if request.method == 'POST':
    
    form = CompletarRetiroForm(request.POST, request.FILES, instance=retiro)
    if form.is_valid():
      retiro_actualizado = form.save()

      
      tarifa_kg = retiro_actualizado.tipo_residuo.tarifa_kg
      kilos = Decimal(str(retiro_actualizado.peso_kg))
      monto_neto = kilos * tarifa_kg
      monto_iva = monto_neto * Decimal('0.19')
      total_facturar = monto_neto + monto_iva

      
      Cobro.objects.update_or_create(
          retiro=retiro_actualizado,
          defaults={
              'subtotal': monto_neto,
              'iva': monto_iva,
              'total': total_facturar,
          },
      )

      messages.success(
          request,
          f'¡Retiro #{retiro.id} modificado con éxito! Nuevo peso: {kilos} Kg'
          f' — Total: ${total_facturar:,.0f} CLP.',
      )
      return redirect('mis_rutas')
  else:
    
    form = CompletarRetiroForm(instance=retiro)

  return render(
      request, 'conductor/editar_retiro.html', {'form': form, 'retiro': retiro}
  )

#regitro pesaje y foto
@login_required
def completar_retiro_view(request, retiro_id):
  retiro = get_object_or_404(Retiro, id=retiro_id)

  if request.method == 'POST':
    form = CompletarRetiroForm(request.POST, request.FILES, instance=retiro)
    if form.is_valid():
      retiro_guardado = form.save(commit=False)
      retiro_guardado.estado = 'Completado'
      retiro_guardado.save()

      
      cobro, created = Cobro.objects.get_or_create(retiro=retiro_guardado)
      cobro.save()  

      messages.success(
          request,
          f'¡Retiro #{retiro.id} completado con éxito! Se ha generado el cobro'
          f' por ${cobro.total:,.0f} CLP.',
      )
      return redirect('mis_rutas')
  else:
    form = CompletarRetiroForm(instance=retiro)

  return render(
      request,
      'conductor/completar_retiro.html',
      {'form': form, 'retiro': retiro},
  )


def portal_inicio(request):
   return render(request, 'sistema_residuos/portal_inicio.html')


class RetiroListCreateAPIView(APIView):
  parser_classes = (MultiPartParser, FormParser)

  def get(self, request):
    retiros = Retiro.objects.all()
    serializer = RetiroSerializer(
        retiros, many=True, context={'request': request}
    )
    return Response(serializer.data, status=status.HTTP_200_OK)

  def post(self, request):
    serializer = RetiroSerializer(
        data=request.data, context={'request': request}
    )
    if serializer.is_valid():
      serializer.save()
      return Response(serializer.data, status=status.HTTP_201_CREATED)
    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)



class RetiroDetailAPIView(APIView):
   parser_classes = (MultiPartParser, FormParser)

   def get_object(self,pk):
      return get_object_or_404(Retiro, pk=pk)

   def get(self, request, pk):
      retiro = self.get_object(pk)
      serializer = RetiroSerializer(retiro, context={'request': request})
      return Response(serializer.data, status=status.HTTP_200_OK)

   def put(self, request, pk):
      retiro = self.get_object(pk)
      serializer = RetiroSerializer(retiro, data=request.data, partial= True, context= {'request':request})

      if serializer.is_valid():
         serializer.save()
         return Response(serializer.data, status=status.HTTP_200_OK)
      return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
   

   def delete(self, request, pk):
      retiro = self.get_object(pk)
      retiro.delete()
      return Response({'mensaje': f'El retiro con ID {pk} ha sido eliminado correctamete.'}, status=status.HTTP_204_NO_CONTENT,)
      










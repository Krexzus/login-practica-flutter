# 📱 Configuración de Iconos y Splash Screen

## 🎯 Instrucciones para configurar iconos personalizados

### 📋 Pasos para descargar la imagen:

1. **Ve a Flaticon.com**
2. **Busca**: "smartphone chat" o "phone message" 
3. **Descarga**: imagen de **512x512 píxeles**
4. **Formato**: PNG recomendado
5. **Guárdala** en tu computadora

### 📂 Para colocar la imagen:

1. **Ve a la carpeta del proyecto**: `assets\icons\`
2. **Coloca tu imagen** ahí con el nombre **`app_icon.png`**
3. **Ejecuta el script** `setup_icons.bat`

### ⚠️ Requisitos importantes:

- ✅ La imagen debe ser **exactamente 512x512 píxeles**
- ✅ **Formato PNG** recomendado
- ✅ **Verificar** que la imagen se coloque correctamente
- ✅ El script creará automáticamente `splash_icon.png`

### 🚀 Comandos para ejecutar:

```bash
# Instalar dependencias
flutter pub get

# Generar iconos
dart run flutter_launcher_icons

# Generar splash screen
dart run flutter_native_splash:create

# Probar la aplicación
flutter run
```

### 📱 Resultado esperado:

- ✅ Iconos personalizados en Android e iOS
- ✅ Splash screen naranja (#FF5722) con el icono personalizado
- ✅ Configuración completa para todas las plataformas
- ✅ Soporte para Android 12+

---

**Nota**: Si hay errores, verificar que la imagen sea válida y esté en la ubicación correcta.
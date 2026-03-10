##Variables y tipos de datos 

## EJERCICIO 1

# 1. Definición variables
nombre_estacion <- "Páramo de Santurbán"
latitud         <- 7.2514
longitud        <- -72.9069
elevacion       <- 3350
esta_activa     <- TRUE

# Ver en la terminal las variables creadas 
print(nombre_estacion)
print(latitud)
print(longitud)
print(elevacion)
print(esta_activa)

## 2.Crear una estructura de colección 
coordenadas <- c(latitud, longitud)
print (coordenadas)

## 3.Crear diccionario 
metadatos_estacion <- list (nombre= "Páramo de Santurban", latitud= -7.2514, longitud= -72.9069, elevacion= 3350, esta_activa= TRUE, coordenadas= c(latitud, longitud))
print(metadatos_estacion)

#Tipo de dato 
class(metadatos_estacion)

##4. Extracciones en una lista o diccioanrio 
longitud_extraccion <- metadatos_estacion$coordenadas[2]
#Visualizar resultado
print(longitud_paramo)

##5. Operador de incremento
elevacion_real <- elevacion + 12.5
cat(elevacion_real)

##6.Impresión de mensajes
mensaje <- paste("La estación",nombre_estacion,"se encuentra operativa en la longitud",longitud,"a una altura actualizada de",elevacion_real,"msnm")
cat(mensaje)

## EJERCICIO 2

##1. Crear variable 
registro_crudo <- "   sAnTuaRio de fAuna Y flora iGuaQue   "

##2. Quitar espacios 
registro_limpio <- trimws(registro_crudo)

##3.Convertir a formato Título 
#Convertir todo a minúsculas 
registro_limpio <- tolower(registro_limpio)
registro_final1 <- tools::toTitleCase(registro_limpio)

## 4.Remplazar texto 
registro_final2 <- gsub("Y", "y", registro_final1)
cat(registro_final2)

## 5. Imprimir reporte 
cat("Reporte de Limpieza Toponímica:\n","\tRegistro Original:\"", registro_crudo, "\"\n","\tRegistro Limpio:\"", registro_final2, "\"\n","Estado:Listo para cruce espacial.\n")

## Estructuras de datos 
#Ejercicio 1- Rutas de monitoreo (Tupls y Listas)
#1.Definir Tuplas 
punto_1 <- c(11.1198, -74.0321)
punto_2 <- c(11.1250, -74.0280)
punto_3 <- c(11.1302, -74.0215)
#2.Crear una colección secuencial
ruta_avistamiento <- list(punto_1, punto_2, punto_3)

#3.Agregar 
ultimo_reporte <- append(ruta_avistamiento, list(c(11.1355, -74.0150)))
print(ultimo_reporte)

#4. Extraer el último punto y guardarlo en una variable 
ultimo_reporte2 <- ultimo_reporte[[length(ultimo_reporte)]]
print(ultimo_reporte2)

#5.Crear nueva lista/vector 
elevaciones <- c(850.5, 920.0, 1050.2, 1180.8)

#6.Calcular e imprimir la elevación maxíma 
elevacion_max <- max(elevaciones)
##Imprimir 
cat("Elevación máxima:", elevacion_max, "metros\n")
 ##Calcular número total de puntos visitados 
num_total_puntos <- length(ultimo_reporte)
##Imprimir 
cat("Número total de puntos visitados:", num_total_puntos, "\n")

#Ejercicio 2- Metadatos y Ecosistemas (Diccionarios y Conjuntos)

#1.Crear un diccionario 
pnn_tayrona <- list ("nombre"="PNN Tayrona", "area_hectareas"= 15000, "abierto_turismo"= TRUE, "ecosistemas"= c("Melgar", "Bosque seco", "Coral"))
##Mostrar 
str(pnn_tayrona)

#2. Extraer clave, e imprimir resultado 
fecha_creacion <- if (is.null(pnn_tayrona$fecha_creacion)) "Dato no disponible" else pnn_tayrona$fecha_creacion
cat(sprintf("Fecha de creación: %s\n", fecha_creacion))

#3.Actualizar diccionario
pnn_tayrona$departamento <- "Magdalena"
cat("Información actualizada:\n"); print(pnn_tayrona)

#4. Convertir colección a conjunto, eliminar duplicados y gurdarlo
observaciones_crudas <- c("Manglar", "Coral", "Bosque Seco", "Manglar", "Coral", "Matorral")
observaciones_unicas <- unique(observaciones_crudas)
print(observaciones_unicas)

#5. Operación lógica de conjuntos 
ecosistemas_oficiales <- pnn_tayrona$ecosistemas
print(ecosistemas_oficiales)
ecosistemas_observados <- observaciones_unicas
print(ecosistemas_observados)
##Intersección 
ecosistemas_finales <- union(ecosistemas_observados, ecosistemas_oficiales)
print (ecosistemas_finales)
##Imprimir 
cat("Ecosistemas oficiales avistados hoy:", paste(ecosistemas_finales, collapse = ", "),"\n")

## Operaciones con Cadenas de Texto (Strings)
#Ejercicio 1:
#Definir variable 
registro_crudo1 <- "   pnn  seRRania de la mACaRena   "
#Eliminar espacios en blanco 
texto_sin_espacios <- trimws(registro_crudo1)
texto_sin_espacios
#Convertir a formato título 
texto_titulo <- tolower(texto_sin_espacios)
texto_titulo <- tools::toTitleCase(texto_titulo)
texto_titulo
#Función reemplazo para cambiar "Pnn" por "PNN"
registro_oficial <- gsub("Pnn", "PNN", texto_titulo)
registro_oficial
#Calcular la longitud 
longitud<- nchar(registro_oficial)
#Imprimir reporte 
mensaje<- sprintf("El área protegida limpia es: %s y su nombre tiene %d caracteres.", registro_oficial,longitud)
cat(mensaje, "\n")

# Ejercicio 2: Parseo de coordenadas y WKT (Volcán Galeras)
#Definir variable
mensaje_sensor <- "ALERTA_SISMICA:1.221,-77.359:PROFUNDIDAD_5KM"
#Función separación (Split)
partes1 <- strsplit(mensaje_sensor, ":")[[1]]
partes1
partes2 <- unlist(strsplit(mensaje_sensor, ":"))
partes2
bloque_coords <- partes1[[2]]
bloque_coords
#Función separación (Split)
coordenadas <- strsplit(bloque_coords, ",")[[1]]
latitud <- coordenadas[1]
latitud
longitud <- coordenadas[2]
longitud 
# Convertir a formato numérico 
latitud <- as.numeric(latitud)
latitud
longitud <- as.numeric(longitud)
longitud
# Cadena de texto en formato WKT 
punto_WKT <- sprintf("PONIT(%.4f %.4f)", longitud, latitud)
punto_WKT
#Formatear 
anomalia_area <- 1250000
area_formateada <- format(anomalia_area, big.mark= ",", scientific = FALSE )
area_formateada
#Imprimir 
cat("WKT generado:", punto_WKT, ".\n")
cat("Área afectada:", area_formateada, "metros cuadrados.\n")

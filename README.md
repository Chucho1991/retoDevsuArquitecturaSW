# retoDevsuArquitecturaSW

# 🧱 Structurizr Lite – Levantar Workspace desde GitHub

Este repositorio contiene un archivo `workspace.dsl` que permite visualizar diagramas de arquitectura usando **Structurizr Lite** en un entorno local con **Docker**.

---

## 📌 Requisitos

Antes de comenzar, asegúrate de tener:

- **Docker Desktop** instalado  
- **Git** instalado  
- Navegador web  

Verifica con:

```bash
docker --version
git --version
```

---

## 📥 Clonar el repositorio

```bash
git clone https://github.com/Chucho1991/retoDevsuArquitecturaSW.git
cd retoDevsuArquitecturaSW
```

---

## 🚀 Levantar Structurizr Lite

### En Windows (PowerShell o CMD)

```bash
docker run -it --rm -p 8080:8080 -v "%cd%":/usr/local/structurizr structurizr/lite
```

### En Linux / Mac

```bash
docker run -it --rm -p 8080:8080 -v $(pwd):/usr/local/structurizr structurizr/lite
```

---

## 🌐 Abrir el workspace

En tu navegador:

```
http://localhost:8080
```

Structurizr Lite cargará automáticamente el archivo:

```
workspace.dsl
```

---

## ⛔ Detener el servicio

Presiona:

```
CTRL + C
```


## 📌 Tecnologías

- Structurizr Lite  
- Docker  
- DSL C4  

---

## ✅ Estado

Repositorio listo para visualización de arquitectura.

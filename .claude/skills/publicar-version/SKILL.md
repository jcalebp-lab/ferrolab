---
name: publicar-version
description: Publica una versión de FERROLAB de principio a fin — pruebas, documentos, git, despliegue en Render, verificación de la página pública y APK. Uso: /publicar-version 0.9.1
disable-model-invocation: true
---

# Publicar una versión de FERROLAB

Versión pedida: `$ARGUMENTS` (si falta, sube el último número de la versión actual de `pubspec.yaml`).

Sigue los pasos en orden. Si uno falla, **detente**, arréglalo y repite; nunca publiques con pruebas fallando.
Al final, informa al propietario en español sencillo qué cambió y el resultado de cada paso (sin inventar).

## 1. Versión
- `apps/flutter_client/pubspec.yaml`: `version: <versión>+<código anterior + 1>`.
- `apps/flutter_client/lib/core/config.dart`: `appVersion = '<versión>'`.

## 2. Generados al día
```bash
uv run python scripts/build_catalog_seed.py
uv run python scripts/gen_contracts.py
```
y, desde `apps/flutter_client`, `flutter gen-l10n`.

## 3. Pruebas (todas deben pasar)
```bash
uv run ruff check .
uv run pytest tests
```
Desde `apps/flutter_client`: `flutter analyze` y `flutter test`.
E2E local: compila la web (`flutter build web --release --no-web-resources-cdn --dart-define=API_BASE_URL=http://127.0.0.1:8000`),
arranca API (:8000) y web (:8080) y ejecuta `node tests/e2e/student_flow.mjs`.

## 4. Documentos
- `docs/PROGRESO.md`: fecha, versión de la app, nombre del APK y totales reales de pruebas.
- `docs/DECISIONS.md`: una entrada D-NN si hubo decisiones nuevas.

## 5. Git
Commit con mensaje en español que resuma el cambio y `git push -u origin main` (reintenta si falla la red).
No subas `.env`, claves, `dist/` ni capturas.

## 6. Render
- Lanza el despliegue manual del servicio `ferrolab` (herramienta de Render `trigger_deploy`; busca el servicio con
  `list_services` si no tienes el id) y espera a que quede `live`.
- Comprueba la página pública: `https://ferrolab-ckzk.onrender.com/api/v1/health/ready` y ejecuta
  `node tests/e2e/student_flow.mjs https://ferrolab-ckzk.onrender.com`.

## 7. APK
Desde `apps/flutter_client`:
```bash
flutter build apk --release --dart-define=API_BASE_URL=https://ferrolab-ckzk.onrender.com
```
Copia `build/app/outputs/flutter-apk/app-release.apk` a `dist/FERROLAB-<versión>.apk` y envíaselo al propietario.
Se firma siempre con la misma clave para que se instale encima de la anterior sin borrar datos.

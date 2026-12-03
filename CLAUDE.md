# FERROLAB — instrucciones para Claude Code

Laboratorio virtual educativo y gratuito de tratamientos térmicos (ES/EN). Flutter (web y Android) + FastAPI +
motor científico determinista en Python (FSE) + Supabase/PostgreSQL. Publicado en Render.

## Con el propietario
- Es estudiante de ingeniería mecánica y **no programa**: explica en **español sencillo**, sin jerga innecesaria.
- No hagas preguntas innecesarias; decide con criterio y explica lo que hiciste.
- **Nunca afirmes algo que no probaste.** Si una prueba falla u omitiste un paso, dilo.
- Presupuesto cero: solo servicios y fuentes gratuitos.

## Reglas científicas (las más importantes)
- **Nunca inventes datos metalúrgicos** (temperaturas, durezas, composiciones, constantes, fracciones). Cada cifra
  nueva necesita una fuente verificable con cita en `scripts/build_catalog_seed.py` / `scripts/protocol_library.py`
  y se documenta en `docs/FUENTES_MODELOS.md`. Si no hay fuente, el resultado se declara como no disponible.
- Solo normas **ASTM** y designaciones **AISI** (D-39). Artículos: solo de acceso libre y verificados (D-40).
- El motor (`packages/fse`) es **determinista**: no importa `random`, `time`, `datetime` ni red (GATE-C7).
- Para revisar un cambio con cifras usa el agente `revisor-cientifico`.

## Seguridad
- Nunca expongas secretos, contraseñas ni claves privadas en Flutter ni en el repositorio. `.env` no se edita
  ni se sube (un hook lo bloquea). El admin va autenticado y las tablas tienen RLS.

## Base de datos
- **Nunca edites una migración ya aplicada** (`database/migrations/000N_*.sql` en git): `scripts/db_setup.py`
  comprueba su checksum y el despliegue falla. Crea una migración nueva con el número siguiente (un hook lo bloquea).
- El catálogo se genera con `scripts/build_catalog_seed.py` → `database/seeds/catalog_seed.json`.

## Comandos (desde la raíz)
- Python: `uv run ruff check .` y `uv run pytest tests` (en la nube: `.venv/bin/python -m pytest tests`).
  Las 25 pruebas de PostgreSQL necesitan `TEST_DATABASE_URL` (base desechable).
- Tras cambiar la API: `uv run python scripts/gen_contracts.py` (OpenAPI y enums de Flutter).
- Tras cambiar el catálogo: `uv run python scripts/build_catalog_seed.py` y `scripts/gen_protocol_matrix.py`.
- Flutter (`apps/flutter_client`): `flutter gen-l10n` tras tocar `lib/app/localization/app_*.arb` (ES y EN
  siempre juntos), luego `flutter analyze` y `flutter test`.
- E2E: API en :8000 y web en :8080 (`scripts/dev_start.sh`), luego `node tests/e2e/student_flow.mjs [url]`.

## Convenciones
- Decisiones en `docs/DECISIONS.md` (D-NN) y estado en `docs/PROGRESO.md`.
- Versión de la app en `apps/flutter_client/pubspec.yaml` (`x.y.z+código`, el código siempre sube) y en
  `lib/core/config.dart` (`appVersion`).
- Textos visibles siempre localizados (ES/EN); nada de textos sueltos en el código Flutter.
- Para publicar una versión completa usa `/publicar-version x.y.z`.

## Habilidades oficiales instaladas (skills.sh, `skills-lock.json`)
- `supabase` y `supabase-postgres-best-practices`: cárgalas antes de tocar la base de datos, RLS o migraciones.
- `fastapi`: convenciones de la API. `flutter-add-widget-test`, `flutter-fix-layout-issues`,
  `flutter-build-responsive-layout`, `flutter-setup-localization`: trabajo en la app Flutter.
- Actualizar: `npx skills update -p -y` (revisa el cambio antes de guardarlo).

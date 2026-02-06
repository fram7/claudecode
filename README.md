# Claude Code Boilerplate

Repositorio base con configuraciones y buenas prácticas para trabajar con Claude Code.

## 🚀 Quick Start

1. Clona este repositorio como base para tu proyecto
2. Ejecuta `/init` en Claude Code para generar tu CLAUDE.md
3. Configura tus variables de entorno copiando `.env.example` a `.env.local`
4. Personaliza los agentes en `.claude/agents/` según tu proyecto

## 📁 Estructura

```
.claude/
├── settings.json          # Permisos y spinners personalizados
├── settings.local.json    # Permisos locales (gitignore)
├── agents/                # Sub-agentes especializados
└── commands/              # Slash commands

docs/
├── architecture.md        # Diseño del sistema
├── changelog.md           # Historial de cambios
└── project_status.md      # Estado del proyecto
```

## ✨ Features Incluidos

### Agentes Especializados

- **changelog-updater** - Documenta cambios automáticamente
- **development-retrospective** - Análisis de mejoras en desarrollo
- **playwright-test-runner** - Ejecuta tests E2E

### Slash Commands

- `/update-docs-and-commit` - Actualiza docs y hace commit en un solo paso

### Permisos Pre-configurados

- Operaciones de lectura/escritura permitidas
- Git commands habilitados
- Operaciones destructivas requieren confirmación

## 🛠️ Setup Checklist

Basado en el workshop de Claude Code:

1. [ ] GitHub repo creado
2. [ ] `.env.example` configurado
3. [ ] `CLAUDE.md` inicializado con `/init`
4. [ ] Documentación automática configurada
5. [ ] Agentes personalizados según necesidad
6. [ ] MCP Servers conectados (opcional)

## 📚 Comandos Útiles

| Comando         | Descripción              |
| --------------- | ------------------------ |
| `/init`         | Genera CLAUDE.md inicial |
| `Shift + Tab`   | Alterna Plan Mode        |
| `Escape`        | Detiene respuesta actual |
| `#`             | Agrega memoria rápida    |
| `Double Escape` | Rewind                   |
| `Ctrl+V`        | Pegar imágenes           |
| `/compact`      | Compacta contexto        |
| `/clear`        | Limpia conversación      |
| `/model`        | Ver/cambiar modelo       |
| `/cost`         | Ver costos de sesión     |

## 🔒 Seguridad

Reglas incluidas en CLAUDE.md:

- No exponer API keys al cliente
- Usar variables de entorno para secretos
- No commitear `.env.local`
- Validar y sanitizar inputs

## 🌿 Git Workflow

Este boilerplate promueve el uso de **Git Worktrees**:

```bash
# Crear worktree para feature
git worktree add ../feature-name feature/feature-name

# Desarrollar en el worktree
cd ../feature-name

# Cleanup después del merge
git worktree remove ../feature-name
```

## 📖 Documentación

- [Project Spec](project_spec.md) - Especificación del proyecto
- [Workshop Notes](workshop.md) - Notas del workshop original
- [CLAUDE.md](CLAUDE.md) - Instrucciones para Claude

## 🖥️ Setup de Terminal Recomendado

Para trabajar cómodamente con Claude Code, recomendamos tener varias terminales:

- **Terminal 1:** Claude Code corriendo
- **Terminal 2:** Para comandos manuales (git, npm, etc.)

**Opciones:**

- **VS Code:** Usa [tmux](https://github.com/tmux/tmux) para dividir el terminal integrado
- **[Ghostty](https://ghostty.org/):** Usa pestañas nativas (`Cmd+T`)

## ⚙️ Configuración Global (~/.claude)

El repo incluye un ejemplo de `settings.json` que puedes copiar a `~/.claude/` con:

- **Spinner verbs personalizados** - Mensajes de carga con sabor caleño 🇨🇴
- **Statusline personalizado** - Script que muestra modelo, branch, costo y contexto

```bash
# Copiar configuración global
cp .claude/settings.json ~/.claude/settings.json
cp .claude/statusline-command.sh ~/.claude/statusline-command.sh
chmod +x ~/.claude/statusline-command.sh
```

## 🎯 MCP Servers Recomendados

```bash
# Playwright para testing
claude mcp add playwright npx '@playwright/mcp@latest'
```

Otros: Vercel, Shadcn, Supabase

---

_Creado con las buenas prácticas aprendidas usando Claude Code_ 🤖

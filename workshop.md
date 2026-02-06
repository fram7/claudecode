# Parte 1:

## Todo empieza por una especificacion

1. What are you actually trying to do? (What is the goal fo your project?)
2. What are the milestones of funcitonality you want?

- Quiero crear el proyecto descrito en @project_spec.md, Cuales son las 3 preguntas mas importnates que necesito responder para construirlo satisfactoriamente? actualiza ese mismo documento con mis respuestas NO CAMBIES NADA MAS

## Project Spec Doc project_spec.md

### Definition

What you want to build and how you want to build it

### Key Components

- Part 1: Product requirements
- Part 2: Technical design

**DE GEMINI a CLAUDE CODE**

# Parte 2:

# Setup Checklist

1. GitHub repo
2. .env file --Create a sample .env file called ".env.example" for me to fill in based on @project_spec.md)
3. Claude.md /init - CLAUDE.md
4. Automated documentation (architecture.md, changelog,md, project_status.md) custom comand /update-docs-and-commit
5. Plugins /plugins (Frontend-desing, feature-dev, compounding-engineering)
6. MCP Servers (vercel, shadcn, supabase - Playwright)
7. Slash commands and sub-agents (.claude/agents NO COME CONTEXTO)

### Bonus:

8. Pre-config permissions (.claude/settings.json)
9. Hooks (Notification - ping me on slack, Stop - check test)

## Chancuco

- /init
- CLAUDE.md
- Shift + tab (Plan Mode / )
- Escape to stop current response
- ´#´ shortcut to add a memory
- Rewind Double Escape
- Ctrl+v (pegar imagenes)
- /compact y /clear
- Custom Comands (.claude/commands/xxx.md) $ARGUMENTS
- MCP (Vercel)
- /model
- /cost - /usage
- /resume
- /skills
- /stats
- /tasks
- /todos

# Parte 3:

###

- MCP Playwright
  claude mcp add playwright npx '@playwright/mcp@latest'

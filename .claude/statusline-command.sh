#!/usr/bin/env bash

# Lee el JSON desde stdin
input=$(cat)

# Extrae información del JSON usando jq
model_name=$(echo "$input" | jq -r '.model.display_name // "Unknown"')
current_dir=$(echo "$input" | jq -r '.workspace.current_dir // "~"')
dir_name=$(basename "$current_dir")
context_percentage=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
total_input_tokens=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
total_output_tokens=$(echo "$input" | jq -r '.context_window.total_output_tokens // 0')

# Construye el status line comenzando con modelo y directorio
status_line="[$model_name] 📁 $dir_name"

# Obtiene git branch si estamos en un repositorio
if cd "$current_dir" 2>/dev/null; then
    git_branch=$(git --no-optional-locks branch --show-current 2>/dev/null)
    if [ -n "$git_branch" ]; then
        status_line="$status_line | 🌿 $git_branch"
    fi
fi

# Intenta obtener el costo total directamente del JSON
total_cost=$(echo "$input" | jq -r '.cost.total_cost_usd // empty' 2>/dev/null)

# Si no está disponible, calcula manualmente
if [ -z "$total_cost" ]; then
    # Input: $3.00 por millón de tokens
    # Output: $15.00 por millón de tokens
    input_cost=$(echo "scale=4; $total_input_tokens * 3.00 / 1000000" | bc)
    output_cost=$(echo "scale=4; $total_output_tokens * 15.00 / 1000000" | bc)
    total_cost=$(echo "scale=2; $input_cost + $output_cost" | bc)

    # Asegura que el costo tenga el formato correcto (0.00 si es 0)
    if [ -z "$total_cost" ] || [ "$total_cost" = "0" ]; then
        total_cost="0.00"
    fi
else
    # Formatea el costo a 2 decimales
    total_cost=$(printf "%.2f" "$total_cost")
fi

status_line="$status_line | 💰 \$$total_cost"

# Agrega el porcentaje de contexto (solo si está disponible)
if [ -n "$context_percentage" ] && [ "$context_percentage" != "null" ]; then
    status_line="$status_line | Context: ${context_percentage}%"
fi

# Obtiene git diff stats si estamos en un repositorio
if cd "$current_dir" 2>/dev/null; then
    git_diff=$(git --no-optional-locks diff --shortstat 2>/dev/null)
    if [ -n "$git_diff" ]; then
        # Extrae números de líneas agregadas y removidas
        insertions=$(echo "$git_diff" | grep -oE '[0-9]+ insertion' | grep -oE '[0-9]+')
        deletions=$(echo "$git_diff" | grep -oE '[0-9]+ deletion' | grep -oE '[0-9]+')

        # Construye el string de diff
        if [ -n "$insertions" ] || [ -n "$deletions" ]; then
            diff_str=""
            [ -n "$insertions" ] && diff_str="+$insertions"
            [ -n "$deletions" ] && diff_str="$diff_str -$deletions"
            status_line="$status_line | $diff_str líneas"
        fi
    fi
fi

echo "$status_line"

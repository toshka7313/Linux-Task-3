#!/bin/bash

# Завдання 2: Обробка вмісту цільової директорії
# Для кожної папки — вивести, що це директорія
# Для кожного файлу — створити папку <ім’я_файлу>_dir і перемістити туди файл

# Перевіряємо, чи передано шлях до директорії
if [ $# -ne 1 ]; then
    echo "Використання: $0 <шлях_до_директорії>"
    exit 1
fi

TARGET_DIR="$1"

if [ ! -d "$TARGET_DIR" ]; then
    echo "Помилка: директорія '$TARGET_DIR' не існує!"
    exit 1
fi


cd "$TARGET_DIR" || exit 1

echo "Обробляємо директорію: $TARGET_DIR"
echo "----------------------------------------"

for item in *; do
    [[ "$item" == .* ]] && continue

    if [ -d "$item" ]; then

        echo "*current_dirname* = $item є директорією."

    elif [ -f "$item" ]; then

        filename=$(basename "$item")
        name_without_ext="${filename%.*}"

        new_dir="${name_without_ext}_dir"
        mkdir -p "$new_dir"

        mv "$item" "$new_dir/"

        echo "*current_filename* = $filename переміщений."
        echo "    → у папку: $new_dir"
    fi
done

echo "----------------------------------------"
echo "Обробку завершено!"

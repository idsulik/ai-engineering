"""Запуск трёх примеров из выбранной главы после установки зависимостей."""
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("chapter", type=int, choices=range(16, 32))
parser.add_argument("--python", type=Path, help="Свой путь к интерпретатору с библиотеками")
args = parser.parse_args()
chapter = args.chapter
folder = Path(__file__).parent.resolve() / str(chapter)
js = chapter in (20, 27)
ext = ".mjs" if js else ".py"
if js:
    exe = shutil.which("node")
elif args.python:
    exe = args.python.absolute()
elif chapter >= 29:
    exe = sys.executable
else:
    exe = folder / ".venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
if not exe or not Path(exe).is_file():
    sys.exit("Нет интерпретатора. Сначала пройдите установку из первого урока главы.")

failed = []
for number in ["01", "02", "03"]:
    filename = number + ext
    expected = (folder / (number + ".txt")).read_text(encoding="utf-8").splitlines()
    result = subprocess.run(
        [str(exe), filename], cwd=folder, capture_output=True,
        encoding="utf-8", errors="replace", timeout=300,
        env={**os.environ,"PYTHONUTF8":"1","NO_COLOR":"1"},
    )
    # Допускаем произвольные служебные баннеры и проверяем значимые строки по порядку.
    actual = iter(s.strip() for s in result.stdout.splitlines())
    match = result.returncode == 0 and all(line.strip() in actual for line in expected if line.strip())
    print(filename, "✓" if match else "×", flush=True)
    if not match:
        failed.append(filename)
        print("Ожидалось", *expected, sep="\n")
        print("Получено", result.stdout, result.stderr, sep="\n")
if failed:
    sys.exit("Проверьте файлы " + ", ".join(failed))
print("Совпали все три результата главы", chapter)

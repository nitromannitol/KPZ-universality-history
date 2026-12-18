"""Check local targets and formula delimiters in selected Markdown files."""
from pathlib import Path
import re
import sys

errors = []
tags = {}
for name in sys.argv[1:]:
    path = Path(name)
    content = path.read_text()
    for link in re.findall(r'\]\(([^)\s]+)\)', content):
        if link.startswith(('https://', 'http://', '#')):
            continue
        target = path.parent / link.split('#')[0]
        if not target.exists():
            errors.append((path, 'missing link', link))
    for tag in re.findall(r'\\tag\{([^}]+)\}', content):
        if tag in tags:
            errors.append((path, 'repeated tag', tag))
        tags[tag] = path
    if content.count('$$') % 2:
        errors.append((path, 'display markers'))
    parts = content.split('$$')
    for number, part in enumerate(parts):
        if number % 2:
            if part.count('{') != part.count('}'):
                errors.append((path, 'display braces', number // 2 + 1))
            continue
        for line in part.splitlines():
            if line.count('$') % 2:
                errors.append((path, 'inline markers', line[:80]))
    print(f'{name}  {len(content.split())} words, {len(parts)//2} displays')
for e in errors:
    print(*e)
if errors:
    sys.exit(1)
print(f'No missing local targets, duplicate equation tags or unpaired delimiters across {len(tags)} labelled displays.')

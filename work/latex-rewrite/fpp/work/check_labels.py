"""Check that labels named st:X, eq:X, sec:X, fig:X receive the number X."""
import re, sys
aux = open(sys.argv[1], encoding='latin-1').read()

def group(s, i):
    """Return the brace group starting at s[i] == '{' and the index after it."""
    depth = 0
    for j in range(i, len(s)):
        if s[j] == '{':
            depth += 1
        elif s[j] == '}':
            depth -= 1
            if depth == 0:
                return s[i + 1:j], j + 1
    return s[i + 1:], len(s)

bad, n, other = [], 0, []
for m in re.finditer(r'\\newlabel\{([^}]*)\}', aux):
    name = m.group(1)
    body, _ = group(aux, m.end())
    num, _ = group(body, 0) if body.startswith('{') else (body, 0)
    num = num.strip()
    while num.startswith('{') and num.endswith('}'):
        num = num[1:-1].strip()
    mm = re.match(r'(st|eq|sec|fig):(.*)', name)
    if not mm:
        if not name.startswith('tocindent'):
            other.append(name)
        continue
    n += 1
    if mm.group(2) != num:
        bad.append(f'{name} -> {num}')
print(f'{n} labels checked; {len(bad)} mismatches')
for b in bad:
    print('  MISMATCH', b)
if other:
    print('  labels outside the scheme:', ' '.join(other))

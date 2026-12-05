from pathlib import Path
import re
import sys

root = Path(__file__).parent
for name in sys.argv[1:]:
    text = (root / name).read_text(encoding='utf-8')
    print('\nFILE', name)
    if '--' in name:
        continue
    strings = re.findall(r'"([^"\\]*(?:\\.[^"\\]*)*)"', text)
    print('\n'.join(s for s in strings if not s.startswith(('M', 'm')) or ' ' in s))

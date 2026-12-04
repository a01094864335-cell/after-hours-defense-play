"""Apply reversible Godot import limits in a staging project; original images stay untouched.
Usage: python3 optimize_web_imports.py STAGING_PROJECT
Motion sheets keep their dimensions because animation frame coordinates are absolute.
"""
import json
import re
import sys
from pathlib import Path

project = Path(sys.argv[1]).resolve()
limits = {
    'castle-stories': 1024, 'hiring-stories': 1024, 'comic': 1024,
    'comic-ui': 1536, 'character-portraits': 512, 'rank5': 512,
    'combat-comic': 768, 'bosses': 512, 'moonlight': 1024,
}
changes = []
for folder, limit in limits.items():
    for path in sorted((project / 'assets' / folder).rglob('*.import')):
        before = path.read_text()
        if 'importer="texture"' not in before:
            continue
        after = re.sub(r'^process/size_limit=.*$', f'process/size_limit={limit}', before, flags=re.M)
        # Do not convert pixel art or transparent UI to a new compression format.
        if folder in ['castle-stories', 'hiring-stories', 'comic']:
            after = re.sub(r'^compress/mode=.*$', 'compress/mode=1', after, flags=re.M)
            after = re.sub(r'^compress/lossy_quality=.*$', 'compress/lossy_quality=0.82', after, flags=re.M)
        if after != before:
            path.write_text(after)
            cached = re.search(r'path="res://([^"\n]+)"', after)
            if cached:
                target = project / cached[1]
                target.unlink(missing_ok=True)
                target.with_suffix(".md5").unlink(missing_ok=True)
            changes.append({'path': str(path.relative_to(project)), 'max_dimension': limit})
(project / 'web-import-optimization.json').write_text(json.dumps(changes, indent=2) + '\n')
print(f'Updated {len(changes)} imports; source pixels and motion sheets preserved.')

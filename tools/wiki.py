import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DOCS = ROOT / 'docs'
REPO = 'https://github.com/Dhyanam-Joshiara/StrideLift'
RAW = 'https://raw.githubusercontent.com/Dhyanam-Joshiara/StrideLift/main'

GROUPS = [
    ('Training', ['WORKOUT_FLOW', 'USUAL_WORKOUT', 'WEIGHT_HINTS', 'MACHINES', 'BAR_WEIGHT', 'MUSCLE_PARTS', 'STRENGTH_LEVELS']),
    ('Running and races', ['RUNNING_PLANS', 'RACES', 'AUTO_PAUSE', 'MAPS', 'RUN_LINE']),
    ('Food', ['FOOD_LOGGING', 'FOOD_PAGE', 'ONE_LINE_MEALS', 'BARCODES', 'CALORIE_PLAN', 'FASTING_DAYS']),
    ('Body and mind', ['MOOD_AND_SLEEP', 'RECOVERY', 'BREATHING', 'YOGA', 'READY', 'CYCLE', 'LIFESTYLE']),
    ('Staying with it', ['GOALS', 'MISSIONS', 'REPORTS']),
    ('Your data', ['BACKUPS']),
    ('Behind the app', ['CHANGELOG', 'PROJECT', 'DESIGN', 'RESEARCH', 'RELEASING', 'DRIVE_SETUP', 'FRIENDS_SETUP']),
]


def title_of(stem):
    first = (DOCS / f'{stem}.md').read_text(encoding='utf-8').split('\n', 1)[0]
    return first.removeprefix('# ').split(':')[0].strip()


def page_of(stem):
    return re.sub(r'[^A-Za-z0-9]+', '-', title_of(stem)).strip('-')


def rewrite(text, pages):
    def link(m):
        target, _, anchor = m[1].partition('#')
        tail = f'#{anchor}' if anchor else ''
        if not target or re.match(r'[a-z]+:', target):
            return m[0]
        if target.endswith('.md') and target[:-3] in pages:
            return f']({pages[target[:-3]]}{tail})'
        path = (DOCS / target).resolve().relative_to(ROOT).as_posix()
        if re.search(r'\.(png|jpe?g|gif|svg|webp)$', path):
            return f']({RAW}/{path})'
        return f']({REPO}/blob/main/{path}{tail})'

    return re.sub(r'\]\(([^)\s]+)\)', link, text)


def main(out):
    listed = [s for _, stems in GROUPS for s in stems]
    found = {p.stem for p in DOCS.glob('*.md')} - {'README'}
    if set(listed) != found or len(listed) != len(set(listed)):
        sys.exit(f'Add or remove in GROUPS: {sorted(set(listed) ^ found)}')
    pages = {s: page_of(s) for s in listed}
    if len(set(pages.values())) != len(pages):
        sys.exit('Two guides have the same title')
    pages['README'] = 'Home'
    for old in out.glob('*.md'):
        old.unlink()
    for stem in listed:
        text = (DOCS / f'{stem}.md').read_text(encoding='utf-8').split('\n', 1)[1].lstrip('\n')
        (out / f'{pages[stem]}.md').write_text(rewrite(text, pages), encoding='utf-8')
    lists = '\n\n'.join(
        f'## {name}\n\n' + '\n'.join(f'- [{title_of(s)}]({pages[s]})' for s in stems) for name, stems in GROUPS)
    home = (f'How StrideLift works, page by page. New here? [Download the app]({REPO}/releases/latest) or read the '
            f'[introduction]({REPO}#readme). Something wrong or missing? [Open an issue]({REPO}/issues).\n\n{lists}\n')
    (out / 'Home.md').write_text(home, encoding='utf-8')
    side = '**[Home](Home)**\n\n' + '\n\n'.join(
        f'**{name}**\n\n' + '\n'.join(f'- [{title_of(s)}]({pages[s]})' for s in stems) for name, stems in GROUPS)
    (out / '_Sidebar.md').write_text(side + '\n', encoding='utf-8')
    (out / '_Footer.md').write_text(
        f'These pages are copied from [docs]({REPO}/tree/main/docs). Changes made here are replaced, so please change them there.\n',
        encoding='utf-8')
    print(f'{len(listed)} guides')


if __name__ == '__main__':
    main(Path(sys.argv[1]))

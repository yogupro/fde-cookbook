import re, os, shutil, glob, hashlib, subprocess
from concurrent.futures import ThreadPoolExecutor
WORK = os.environ.get("FDE_PDF_WORK", "/tmp/fde-pdf")
IMGDIR = f"{WORK}/img"; os.makedirs(IMGDIR, exist_ok=True)
jobs = {}
def jpeg_for(p):
    # xdvipdfmx re-encodes PNGs slowly (~4.5s each); JPEG is embedded as-is.
    dst = f"{IMGDIR}/{hashlib.md5(p.encode()).hexdigest()[:12]}.jpg"
    jobs[dst] = p
    return dst
SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "zh-CN")
SRC = os.path.normpath(SRC)
OUT = f"{WORK}/stage"
shutil.rmtree(OUT, ignore_errors=True); os.makedirs(OUT)

recipes = sorted(glob.glob(f"{SRC}/02-engineering/recipes/*/*/README.md"),
                 key=lambda p: int(re.search(r"/(\d\d)-[^/]+/README.md$", p).group(1)))
order = [
  "01-what-is-an-fde/README.md",
  "02-engineering/README.md",
  "02-engineering/seven-step-answer.md",
  "02-engineering/recipes/README.md",
] + [os.path.relpath(p, SRC) for p in recipes] + [
  "03-soft-skills/README.md",
  "03-soft-skills/crazy-method.md",
  "03-soft-skills/five-skills.md",
  "03-soft-skills/templates/problem-statement.md",
  "03-soft-skills/templates/one-page-scope.md",
  "03-soft-skills/templates/stakeholder-map.md",
  "03-soft-skills/templates/readout.md",
  "04-interview-prep/README.md",
  "05-roadmap/README.md",
]
# Any md not listed would be silently dropped; fail loudly instead.
all_md = {os.path.relpath(p, SRC) for p in glob.glob(f"{SRC}/**/*.md", recursive=True)}
missing = all_md - set(order) - {"README.md"}
assert not missing, missing

EMOJI = re.compile("[\U0001F000-\U0001FAFF\u2600-\u27BF\u2B50\u2B06\u2B07\uFE0F\u200D\u25B6\u2190-\u21FF\u2300-\u23FF]")
IMG = re.compile(r"!\[([^\]]*)\]\(([^)\s]+)((?:\s+\"[^\"]*\")?)\)")
LINK = re.compile(r"(?<!!)\[([^\]]+)\]\(([^)\s]+)((?:\s+\"[^\"]*\")?)\)")

def fix(text, base):
    def img(m):
        alt, url, t = m.groups()
        if re.match(r"^(https?:|data:)", url): return ""
        p = os.path.normpath(os.path.join(base, url))
        assert os.path.exists(p), (base, url)
        return f"![{alt}]({jpeg_for(p)})"
    text = IMG.sub(img, text)
    def link(m):
        label, url, t = m.groups()
        if re.match(r"^(https?:|mailto:|#)", url): return m.group(0)
        return label  # relative links point at files that are not in the PDF
    text = LINK.sub(link, text)
    text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
    text = re.sub(r"^\*\*(?:下一章|上一章)：\*\*.*\n?", "", text, flags=re.M)
    text = re.sub(r"<a\s+id=\"[^\"]*\"\s*></a>\s*", "", text)
    text = re.sub(r"(?:" + EMOJI.pattern + r")+[ \t]*", "", text)
    return text

for i, rel in enumerate(order):
    src = os.path.join(SRC, rel)
    t = open(src, encoding="utf-8").read()
    t = fix(t, os.path.dirname(src))
    t = re.sub(r"^\s*>\s*\[English\].*\n", "", t)
    open(f"{OUT}/{i:02d}.md", "w", encoding="utf-8").write(t.strip() + "\n\n")
def conv(item):
    dst, src = item
    if not os.path.exists(dst):
        subprocess.run(["magick", src, "-background", "white", "-alpha", "remove", "-alpha", "off", "-strip", "-quality", "90", dst], check=True)
with ThreadPoolExecutor(12) as ex: list(ex.map(conv, jobs.items()))
print(len(order), "files staged,", len(jobs), "images converted")

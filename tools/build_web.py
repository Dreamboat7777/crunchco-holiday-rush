"""Build every CSP page from its maintained HTML source, or check for drift."""

import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PAGES = {
    "warehouse.html": "Warehouse",
    "dashboard.html": "Dashboard",
}


def render(html, class_name):
    lines = []
    for line in html.splitlines():
        escaped = line.replace('"', '""')
        if len(escaped.encode("utf-8")) > 30000:
            raise ValueError(
                f"Split the long HTML line in {class_name} before generating ObjectScript"
            )
        lines.append('    write "' + escaped + '",!')
    header = (
        """Class CrunchCo.%s Extends %%CSP.Page
{

Parameter CONTENTTYPE = "text/html";
Parameter CHARSET = "utf-8";

ClassMethod OnPreHTTP() As %%Boolean
{
    set %%response.ContentType="text/html",%%response.CharSet="utf-8"
    do %%response.SetHeader("Cache-Control","no-store")
    do %%response.SetHeader("X-Content-Type-Options","nosniff")
    quit 1
}

ClassMethod OnPage() As %%Status
{
"""
        % class_name
    )
    return header + "\n".join(lines) + "\n    quit 1\n}\n\n}\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    version = (ROOT / "VERSION").read_text().strip()
    for source, class_name in PAGES.items():
        html = (ROOT / "web" / source).read_text(encoding="utf-8")
        if f'name="crunchco-release" content="{version}"' not in html:
            raise SystemExit(f"Release in {source} does not match VERSION")
        path = ROOT / "src" / (class_name + ".cls")
        generated = render(html, class_name)
        if args.check:
            if not path.is_file() or path.read_text(encoding="utf-8") != generated:
                raise SystemExit(f"{path.name} is out of date. Run python3 tools/build_web.py")
        else:
            path.write_text(generated, encoding="utf-8")


if __name__ == "__main__":
    main()

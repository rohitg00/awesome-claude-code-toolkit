import json
import os
import shutil
import sys
from pathlib import Path
from tempfile import NamedTemporaryFile


TOOLKIT = Path(__file__).resolve().parents[1]
SCRIPT_DIR = Path("hooks/claude-code-toolkit")
PLUGIN_ROOT = "${CLAUDE_PLUGIN_ROOT}"


def install(scope):
    if scope == "project":
        config = Path.cwd() / ".claude"
    else:
        user_config = os.environ.get("CLAUDE_CONFIG_DIR")
        config = Path(user_config).resolve() if user_config else Path.home() / ".claude"
    scripts = config / SCRIPT_DIR
    settings = (config / "settings.json").resolve()
    original = json.loads(settings.read_text()) if settings.exists() else {}
    if not isinstance(original, dict):
        raise ValueError("settings.json must contain a JSON object")
    hooks = original.setdefault("hooks", {})
    if not isinstance(hooks, dict) or any(not isinstance(groups, list) for groups in hooks.values()):
        raise ValueError("settings.json hooks must map events to arrays")

    preset = json.loads((TOOLKIT / "hooks/hooks.json").read_text())["hooks"]
    script_paths = set()
    changed = False
    for event, groups in preset.items():
        installed = hooks.setdefault(event, [])
        for group in groups:
            for hook in group["hooks"]:
                src = TOOLKIT / Path(hook["args"][0]).relative_to(PLUGIN_ROOT)
                script_paths.add(src)
                if scope == "project":
                    hook["args"][0] = f"${{CLAUDE_PROJECT_DIR}}/.claude/{SCRIPT_DIR.as_posix()}/{src.name}"
                else:
                    hook["args"][0] = str(scripts / src.name)
            if group not in installed:
                installed.append(group)
                changed = True

    scripts.mkdir(parents=True, exist_ok=True)
    package_file = scripts / "package.json"
    package = json.loads(package_file.read_text()) if package_file.exists() else {}
    if not isinstance(package, dict):
        raise ValueError("hook package.json must contain a JSON object")
    if package.get("type") != "commonjs":
        package["type"] = "commonjs"
        package_file.write_text(json.dumps(package) + "\n")
    for src in sorted(script_paths):
        shutil.copy2(src, scripts / src.name)
    if changed:
        with NamedTemporaryFile(mode="w", dir=settings.parent, delete=False) as tmp:
            staged = Path(tmp.name)
            try:
                json.dump(original, tmp, indent=2)
                tmp.write("\n")
                tmp.close()
                os.replace(staged, settings)
            finally:
                staged.unlink(missing_ok=True)
    print(f"Installed {len(script_paths)} hook scripts in {scripts}")
    print(f"{'Merged toolkit hooks into' if changed else 'Toolkit hooks already present in'} {settings}")


if __name__ == "__main__":
    try:
        install(sys.argv[1])
    except (OSError, ValueError) as error:
        print(f"Could not install hooks: {error}", file=sys.stderr)
        sys.exit(1)

import re
import subprocess
import sys
from pathlib import Path


def run_dart(path: Path) -> tuple[bool, str]:
    try:
        result = subprocess.run(
            ["dart", "run", str(path)],
            capture_output=True,
            text=True,
            timeout=30,
        )
        return result.returncode == 0, (result.stdout + result.stderr).strip()
    except (FileNotFoundError, subprocess.TimeoutExpired) as exc:
        return False, str(exc)


def score_activity_3(text: str, executed: bool) -> tuple[int, list[str]]:
    points = 0
    feedback = []
    checks = [
        (r"\bString\s+\w+", "String type"),
        (r"\bint\s+\w+", "Integer type"),
        (r"\b(?:studentName|name)\b", "student name"),
        (r"\b(?:age|course|yearLevel|university)\b", "required personal information fields"),
        (r"\bprint\s*\(", "print output"),
    ]
    weights = [8, 8, 8, 18, 8]
    for pattern, label, weight in zip((c[0] for c in checks), (c[1] for c in checks), weights):
        if re.search(pattern, text, re.IGNORECASE):
            points += weight
        else:
            feedback.append(f"Missing or invalid {label}.")
    if not executed:
        feedback.append("The program did not execute successfully.")
        points = 0
    return points, feedback


def score_activity_4(text: str, executed: bool) -> tuple[int, list[str]]:
    points = 0
    feedback = []
    checks = [
        (r"(\bvar\b|\bList\b)\s+\w+\s*=", "number list declaration"),
        (r"\bfor\s*\(", "for loop"),
        (r"%\s*2", "even/odd modulo check"),
        (r"\bif\s*\(", "conditional statement"),
        (r"\belse\b", "else branch"),
        (r"\bprint\s*\(", "print output"),
    ]
    weights = [8, 8, 10, 8, 8, 8]
    for pattern, label, weight in zip((c[0] for c in checks), (c[1] for c in checks), weights):
        if re.search(pattern, text, re.IGNORECASE):
            points += weight
        else:
            feedback.append(f"Missing or invalid {label}.")
    if not executed:
        feedback.append("The program did not execute successfully.")
        points = 0
    return points, feedback


def changed_files() -> list[str]:
    try:
        diff = subprocess.run(
            ["git", "diff", "--name-only", "origin/main...HEAD"],
            capture_output=True,
            text=True,
            check=True,
        )
        return [line for line in diff.stdout.splitlines() if line]
    except subprocess.CalledProcessError:
        return []


def find_activity_files(files: list[str], activity: str) -> list[Path]:
    pattern = re.compile(rf"(?:^|/)activity[-_]?{re.escape(activity)}(?:\b|[-_.])", re.I)
    return [Path(path) for path in files if pattern.search(path) and path.endswith(".dart")]


def main() -> int:
    student_id = sys.argv[1]
    files = changed_files()
    total = 0
    sections = []

    for activity, scorer in (
        ("3", score_activity_3),
        ("4", score_activity_4),
    ):
        activity_files = find_activity_files(files, activity)
        if not activity_files:
            sections.append((activity, 0, ["No matching Dart submission file was modified."]))
            continue

        file_scores = []
        for path in activity_files:
            if not path.exists():
                file_scores.append((0, ["Submitted file was not found in the checkout."]))
                continue
            text = path.read_text(errors="replace")
            executed, output = run_dart(path)
            score, feedback = scorer(text, executed)
            if executed:
                feedback.append(f"Execution passed. Output: `{output.replace(chr(10), ' | ')}`")
            file_scores.append((score, feedback))

        score = max(item[0] for item in file_scores)
        feedback = next(item[1] for item in file_scores if item[0] == score)
        sections.append((activity, score, feedback))
        total += score

    lines = [
        f"# Automatic Dart Activity Grading",
        "",
        f"**Student:** `{student_id}`",
        f"**Score:** **{total}/100**",
        "",
    ]
    for activity, score, feedback in sections:
        lines.append(f"## Activity {activity}: {score}/50")
        lines.extend(f"- {item}" for item in feedback)
        lines.append("")

    report = "\n".join(lines)
    print(report)
    Path("grading-report.md").write_text(report)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

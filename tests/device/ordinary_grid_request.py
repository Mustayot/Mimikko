"""Gate one opted-in hosted ordinary witness before SDK or emulator work."""

import json
import os
from pathlib import Path
import re
import subprocess
import sys

PINNED_PRODUCT = "df71790842244e8b6ff329a1231c12dad6e5cd5c"
RECEIPT = "tests/device/ordinary-grid-request.json"
WORKFLOW = ".github/workflows/ordinary-grid-witness.yml"
BRANCH = re.compile(r"refs/heads/test/ordinary-grid-run-(r[a-z0-9-]{7,31})")
SHA = re.compile(r"[0-9a-f]{40}")


def require(value, message):
    if not value:
        raise ValueError(message)


def git(*args):
    p = subprocess.run(["git", *args], capture_output=True, text=True, timeout=25)
    require(p.returncode == 0, "git verification failed")
    return p.stdout.strip()


def decode(text):
    def object_items(items):
        result = dict(items)
        require(len(result) == len(items), "duplicate JSON key")
        return result
    return json.loads(text, object_pairs_hook=object_items)


def validate(event, receipt, env, git_command):
    ref = env.get("GITHUB_REF", "")
    match = BRANCH.fullmatch(ref)
    require(env.get("GITHUB_ACTIONS") == "true" and env.get("RUNNER_ENVIRONMENT") == "github-hosted"
            and env.get("GITHUB_EVENT_NAME") == "push" and env.get("GITHUB_RUN_ATTEMPT") == "1"
            and env.get("GITHUB_WORKFLOW_REF") == f"Mustayot/Mimikko/{WORKFLOW}@{ref}"
            and match is not None and event.get("ref") == ref,
            "not the intended hosted first-attempt push workflow/ref")
    require(all(event.get(state) is False for state in ("created", "deleted", "forced")),
            "branch creation, deletion or non-fast-forward is ineligible")
    before, after = event.get("before", ""), event.get("after", "")
    require(SHA.fullmatch(before) and SHA.fullmatch(after) and env.get("GITHUB_SHA") == after
            and before != after and before != "0" * 40,
            "missing or invalid pushed commits")
    require(type(receipt) is dict and receipt == {"schema":"mimikko-ordinary-grid/v1",
                                                  "request_id":match.group(1),
                                                  "product_commit":PINNED_PRODUCT},
            "receipt identity or product baseline did not match")
    require(git_command("rev-parse", "HEAD") == after and
            git_command("show", "-s", "--format=%P", "HEAD") == before,
            "push must advance the exact checked-out ref by one non-merge commit")
    status = git_command("diff-tree", "--no-commit-id", "--name-status", "-r", before, after)
    require(status == f"A\t{RECEIPT}", "push must add one new receipt and change nothing else")
    git_command("merge-base", "--is-ancestor", PINNED_PRODUCT, after)
    git_command("diff", "--quiet", PINNED_PRODUCT, after, "--", "app", "gradle", "gradle.properties",
                "gradlew", "gradlew.bat", "settings.gradle", "tools/build", "experiments/launcher3")
    return match.group(1)


def self_test():
    ref = "refs/heads/test/ordinary-grid-run-r20261218-test"
    before, after = "a" * 40, "b" * 40
    env = {"GITHUB_REF":ref, "GITHUB_ACTIONS":"true", "RUNNER_ENVIRONMENT":"github-hosted",
           "GITHUB_EVENT_NAME":"push", "GITHUB_RUN_ATTEMPT":"1", "GITHUB_SHA":after,
           "GITHUB_WORKFLOW_REF":f"Mustayot/Mimikko/{WORKFLOW}@{ref}"}
    evt = {"ref":ref, "created":False, "deleted":False, "forced":False, "before":before, "after":after}
    request = {"schema":"mimikko-ordinary-grid/v1", "request_id":"r20261218-test", "product_commit":PINNED_PRODUCT}
    def fake(*args):
        return {"rev-parse":after, "show":before, "diff-tree":f"A\t{RECEIPT}", "merge-base":"", "diff":""}[args[0]]
    assert validate(evt, request, env, fake) == "r20261218-test"
    def denied(*args):
        try:
            validate(*args)
        except ValueError:
            return
        raise AssertionError("invalid request accepted")
    for edit in ({"created":True}, {"deleted":True}, {"forced":True}, {"after":before}):
        denied(evt | edit, request, env, fake)
    for edit in ({"GITHUB_RUN_ATTEMPT":"2"}, {"GITHUB_REF":"refs/heads/main"},
                 {"GITHUB_EVENT_NAME":"workflow_dispatch"}, {"RUNNER_ENVIRONMENT":"self-hosted"}):
        denied(evt, request, env | edit, fake)
    denied(evt, request | {"request_id":"rwrong-ref"}, env, fake)
    denied(evt, request | {"product_commit":"c"*40}, env, fake)
    for status in (f"M\t{RECEIPT}", f"A\t{RECEIPT}\nM\tapp/build.gradle", ""):
        denied(evt, request, env, lambda *args: status if args[0] == "diff-tree" else fake(*args))
    try:
        decode('{"request_id":"a","request_id":"b"}')
    except ValueError:
        pass
    else:
        raise AssertionError("ambiguous duplicate JSON key was accepted")
    print("PASS exact first-attempt receipt; rejects invalid branch, replay, changed or duplicate receipt")


if __name__ == "__main__":
    try:
        if sys.argv[1:] == ["--self-test"]:
            self_test()
        else:
            require(sys.argv[1:] == [], "unsupported arguments")
            event = decode(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())
            receipt = decode(Path(RECEIPT).read_text())
            request = validate(event, receipt, os.environ, git)
            print(f"authorized_receipt={request} revision={os.environ['GITHUB_SHA']} product={PINNED_PRODUCT}")
    except (OSError, ValueError, TypeError, KeyError, subprocess.TimeoutExpired) as exc:
        print(f"BLOCKED receipt gate: {exc}" if type(exc) is ValueError else "BLOCKED invalid receipt context",
              file=sys.stderr)
        sys.exit(1)

"""Advisory surface labels for an already-validated Classic replay hierarchy."""

import re

BUTTON = "android.widget.Button"
TEXT = "android.widget.TextView"
FRAME = "android.widget.FrameLayout"
COLUMN = "android.widget.LinearLayout"
PAGER = "android.support.v4.view.ViewPager"

# b0 and ez: guide pager and its welcome logo. az: the separate preparation pager,
# indicator and action band. The archived public names are only matched if L1 emits them.
OFFICIAL = {
    "aej": (PAGER, "com.mimikko.mimikkoui.toolkit.widget.NoScrollableViewPager"),
    "sm": ("android.widget.ImageView", "android.support.v7.widget.AppCompatImageView"),
    "ne": (PAGER,),
    "nu": (COLUMN, "me.relex.circleindicator.CircleIndicator"),
    "vj": (COLUMN,),
}
SETUP = {"home_status": (TEXT,), "home_action": (BUTTON,), "home_settings": (BUTTON,)}
WORKSPACE = {
    "launcher": ("android.widget.FrameLayout", "com.android.launcher3.LauncherRootView"),
    "workspace": ("android.view.ViewGroup", "com.android.launcher3.Workspace"),
}
PREPARATION = {
    "preparation_checking": (TEXT,), "preparation_notice": (TEXT,),
    "preparation_bar": ("android.widget.ProgressBar",),
    "preparation_enter": (BUTTON,), "preparation_retry": (BUTTON,),
}
CANDIDATE = {
    **SETUP, **WORKSPACE, **PREPARATION,
    "first_run_offline_exit": (BUTTON,), "first_run_welcome_title": (TEXT, FRAME),
    "first_run_welcome_next": (FRAME,),
}
BOUNDS = re.compile(r"\[([0-9]{1,5}),([0-9]{1,5})\]\[([0-9]{1,5}),([0-9]{1,5})\]")


def in_viewport(node, size):
    bounds = BOUNDS.fullmatch(node.get("bounds", ""))
    if bounds is None:
        return False
    x, y, right, bottom = map(int, bounds.groups())
    return x < right <= size[0] and y < bottom <= size[1]


def markers(window, package, allowed, size):
    by_resource = {f"{package}:id/{name}": name for name in allowed}
    seen = {}
    todo = [(window, True, ())]
    while todo:
        node, owned_path, ancestors = todo.pop()
        owned_path = owned_path and node.get("package") == package
        name = by_resource.get(node.get("resource-id"))
        if name:
            if (not owned_path or name in seen or node.get("class") not in allowed[name]
                    or not in_viewport(node, size)):
                return None
            seen[name] = ancestors
            ancestors += (name,)
        todo.extend((child, owned_path, ancestors) for child in node)
    return seen


def classify(window, track, package, size):
    """Use exact resource IDs/classes, never text, intent, stage order or a guessed foreground."""
    owner = window.get("package")
    if not owner:
        return "UNKNOWN"
    if owner != package:
        return "EXTERNAL"
    seen = markers(window, package, OFFICIAL if track == "l1" else CANDIDATE, size)
    if not seen:
        return "UNKNOWN"

    names = seen.keys()
    if track == "l1":
        guide = {"aej", "sm"} & names
        preparation = {"ne", "nu", "vj"} & names
        if guide and not preparation and "aej" in guide:
            if "sm" not in guide:
                return "GUIDE"
            if "aej" in seen["sm"]:
                return "WELCOME"
        if preparation and not guide and "ne" in preparation and len(preparation) >= 2:
            return "PREPARATION"
        return "UNKNOWN"

    setup = SETUP.keys() & names
    workspace = WORKSPACE.keys() & names
    preparation = PREPARATION.keys() & names
    welcome = "first_run_welcome_title" in names
    offline = "first_run_offline_exit" in names
    if sum(map(bool, (setup, workspace, preparation, welcome))) != 1:
        return "UNKNOWN"
    if not offline and setup == SETUP.keys():
        return "SETUP"
    if not offline and "launcher" in seen.get("workspace", ()):
        return "WORKSPACE"
    if welcome:
        title = next(node for node in window.iter("node")
                     if node.get("resource-id") == package + ":id/first_run_welcome_title")
        image_next = "first_run_welcome_next" in names
        if (offline and not image_next and title.get("class") == TEXT
                or not offline and image_next and title.get("class") == FRAME):
            return "WELCOME"
    if offline and preparation:
        active = preparation - {"preparation_notice"}
        if len(active) <= 1 and ("preparation_notice" not in preparation
                                 or not active or active == {"preparation_retry"}):
            return "PREPARATION"
    return "UNKNOWN"

"""Manual pin boundary for the ordinary existing-widget source-extraction probes."""

import re

from test_classic_foreground_input import method


def manual_pin_peer(source: str, owner: str) -> str:
    """Use the real classifier, never manufacture a successful manual token.

    Existing-widget probes have no genuine PinItemRequest owner. Their ordinary
    result/abandon paths must not enter the manual controller. The dedicated
    native widget-pin probe executes that actual controller and its callbacks.
    """
    codes = re.findall(
        r"^    private static final int (?:FIRST_CODE|LAST_CODE)\s*=\s*[^;]+;",
        source,
        re.M,
    )
    if len(codes) != 2:
        raise AssertionError("Manual widget result-code declaration changed")
    methods = [method(source, "static boolean handles(")]
    for name in ("result", "abandon"):
        declaration = method(source, f"static void {name}(").split("{", 1)[0]
        if declaration.count("Launcher home") != 1:
            raise AssertionError("Manual widget result owner changed")
        declaration = declaration.replace("Launcher home", f"{owner} home")
        methods.append(declaration + '{ throw new AssertionError("ordinary probe entered manual '
                       + name + ' owner"); }')
    return "\n".join([
        "static final class ManualWidgetPinConsent {",
        *codes,
        *methods,
        "    static void assertSeparate() {",
        "        boolean separate = true;",
        "        for (int code = -1; code <= 0x10000; code++) {",
        "            boolean manual = code >= 0x4000 && code <= 0x4fff;",
        "            boolean ordinary = code == 5 || code == 11 || code == 12 || code == 13;",
        f"            separate &= handles(code) == manual && {owner}.handles(code) == (manual || ordinary);",
        "        }",
        '        check(separate, "manual and ordinary widget result namespaces overlap or drift");',
        "    }",
        "}",
    ])

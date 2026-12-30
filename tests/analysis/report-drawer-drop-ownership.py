#!/usr/bin/env python3
"""Report pinned native ordinary Drawer drag ownership; run existing probes."""
import argparse
import re
import subprocess
import sys
from pathlib import Path

# Preserve offsets and newlines; braces in comments/literals are not control flow.
NON_CODE = re.compile(r"""//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'""", re.S)


def mask(source):
    return NON_CODE.sub(lambda m: ''.join('\n' if c == '\n' else ' ' for c in m.group()), source)


def close(code, opening, left, right):
    depth = 0
    for end in range(opening, len(code)):
        if code[end] == left:
            depth += 1
        elif code[end] == right:
            depth -= 1
            if depth == 0:
                return end
    raise AssertionError('unbalanced native method')


def methods(source, name):
    code = mask(source)
    decl = re.compile(
        r'^[ \t]*(?:(?:public|protected|private|static|final|synchronized)[ \t]+)*'
        r'[\w.$<>?\[\],]+[ \t]+' + re.escape(name) + r'[ \t]*\(', re.M)
    for match in decl.finditer(code):
        end_args = close(code, match.end() - 1, '(', ')')
        brace = code.find('{', end_args)
        semi = code.find(';', end_args)
        if brace < 0 or 0 <= semi < brace:
            continue
        yield match.start(), brace, close(code, brace, '{', '}'), code


CONTROLLER = re.compile(
    r'\b(?:isDragging|mDragObject|mDragDriver|mIsInPreDrag|dragComplete|cancelled|'
    r'acceptDrop|onDrop|onDropCompleted|endDrag|callOnDragStart|callOnDragEnd|'
    r'onDeferredEndDrag|mLastDropTarget|mDragListeners|deferDragViewCleanupPostAnimation)\b')
WORKSPACE = re.compile(
    r'\b(?:alreadyPinned|dragSource|transitionStateShouldAllowDrop|isSwitchingState|'
    r'isPageInTransition|mDropToLayout|mDragTargetLayout|setDropLayoutForDragObject|'
    r'mapPointFromSelfToChild|getVisualCenter|mDragViewVisualCenter|performReorder|'
    r'findNearestArea|findNearestVacantArea|isRegionVacant|createUserFolderIfNecessary|'
    r'addToExistingFolderIfNecessary|createShortcut|makeShortcut|editPlacement|'
    r'addItemToDatabase|addInScreen|onDropExternal|placeDrop|exitSpringLoadedDragModeDelayed|'
    r'deferDragViewCleanupPostAnimation|animateViewIntoPosition|getCurrentPage|'
    r'getNextPage|mTargetCell|isHotseatLayout)\b')
DRAWER = re.compile(
    r'\b(?:dragSource|dragInfo|dragComplete|cancelled|isDragging|onDropCompleted|'
    r'onDragStart|onDragEnd|retire|isAttachedToWindow|exitSpringLoadedDragModeDelayed|'
    r'hideDrawing|mDrawerDragOrigin|deferDragViewCleanupPostAnimation)\b')


def report(root, path, required, optional, events):
    source = (root / path).read_text(encoding='utf-8')
    for name in required + optional:
        found = list(methods(source, name))
        if name in required and not found:
            raise AssertionError(f'exact native method absent: {path}:{name}')
        for start, opening, end, code in found:
            first = source.count('\n', 0, start) + 1
            header = ' '.join(source[start:opening].split())
            print(f'{path}:{first} {header[:180]}', flush=True)
            body = source[opening:end + 1].splitlines()
            masked = code[opening:end + 1].splitlines()
            line = source.count('\n', 0, opening) + 1
            depth = 0
            for offset, (original, clean) in enumerate(zip(body, masked)):
                if events.search(clean):
                    statement = ' '.join(original.split())
                    print(f'  L{line + offset} d{depth}: {statement[:180]}', flush=True)
                depth += clean.count('{') - clean.count('}')
            print('  END', flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('native', type=Path)
    root = parser.parse_args().native.resolve(strict=True)
    here = Path(__file__).resolve().parent
    for runner in ('run-native-shortcut-target-fence-probe.py', 'run-drawer-drag-source-probe.py'):
        subprocess.run([sys.executable, '-B', str(here / runner), str(root)], check=True, timeout=90)
    report(root, 'dragndrop/DragController.java',
           ('drop', 'endDrag', 'isDragging', 'callOnDragStart', 'callOnDragEnd'),
           ('cancelDrag', 'onDriverDragEnd', 'onDeferredEndDrag'), CONTROLLER)
    report(root, 'Workspace.java',
           ('acceptDrop', 'onDragOver', 'onDrop', 'placeDrop', 'onDropExternal'),
           ('setDropLayoutForDragObject',), WORKSPACE)
    report(root, 'allapps/AllAppsContainerView.java',
           ('onDropCompleted', 'onDragStart', 'onDragEnd'), (), DRAWER)
    print('Pinned native Drawer ownership report complete; existing host controls passed. '
          'Installed drag behavior NOT_RUN.', flush=True)


if __name__ == '__main__':
    main()

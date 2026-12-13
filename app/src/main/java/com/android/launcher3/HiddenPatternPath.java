package com.android.launcher3;

import java.util.Arrays;

/** L3 adds an unused intervening target on straight horizontal, vertical or diagonal moves. */
final class HiddenPatternPath {
    private HiddenPatternPath() {}

    static int append(char[] path, int size, char next) {
        if (next < '1' || next > '9' || contains(path, size, next)) return size;
        if (size > 0) {
            int from = path[size - 1] - '1';
            int to = next - '1';
            int rows = Math.abs(from / 3 - to / 3);
            int columns = Math.abs(from % 3 - to % 3);
            if (rows != 1 && columns != 1) {
                char midpoint = (char) ('1' + (from + to) / 2);
                if (!contains(path, size, midpoint)) path[size++] = midpoint;
            }
        }
        path[size++] = next;
        return size;
    }

    private static boolean contains(char[] path, int size, char cell) {
        for (int i = 0; i < size; i++) if (path[i] == cell) return true;
        return false;
    }

    static char[] canonical(char[] input) {
        if (input.length > 9) return new char[0];
        char[] path = new char[9];
        int size = 0;
        try {
            for (char cell : input) {
                if (cell < '1' || cell > '9') return new char[0];
                size = append(path, size, cell);
            }
            return Arrays.copyOf(path, size);
        } finally {
            Arrays.fill(path, '\0');
        }
    }
}

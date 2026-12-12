package org.mimikko.launcher;

/** A stale icon must never be retargeted to a package default or the foreground user. */
final class ExactLaunch {
    interface Host<C, U> {
        boolean available(U user);
        boolean listed(C component, U user);
        void start(C component, U user);
    }

    static <C, U> boolean tryStart(Host<C, U> host, C component, U user) {
        if (component == null || user == null) return false;
        try {
            if (!host.available(user) || !host.listed(component, user)) return false;
            host.start(component, user);
            return true;
        } catch (SecurityException | IllegalArgumentException | IllegalStateException unavailable) {
            // Profile access can change between enumeration and dispatch.
            return false;
        }
    }
}

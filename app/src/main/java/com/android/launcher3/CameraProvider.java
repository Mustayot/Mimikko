package com.android.launcher3;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.support.v4.content.FileProvider;

import java.io.File;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ForkJoinPool;

/** Private FileProvider with one cache subdirectory. No persistent or prefix grant. */
public final class CameraProvider extends FileProvider {
    static final String AUTHORITY = BuildConfig.APPLICATION_ID + ".capture";
    private static final int GRANTS = Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;
    private static final long DAY = 86400000L;

    // All lease transitions and deletion decisions share the same monitor.
    // A live capture is owned by its exact Activity (not by the basename alone).
    private static final Map<String, Lease> ACTIVE = new HashMap<>();

    private static final class Lease {
        final WeakReference<Context> owner;
        final File file;
        final long expires;

        Lease(Context context, File file) {
            owner = new WeakReference<>(context);
            this.file = file;
            expires = 0;
        }

        Lease(File file, long expires) {
            this.file = file;
            owner = null; // Destruction handed off the saved basename, not the Activity.
            this.expires = expires;
        }

        boolean ownedBy(Context context) { return context != null && owner != null && owner.get() == context; }

        boolean protectedAt(long now) {
            return owner == null ? now < expires : owner.get() != null;
        }
    }

    private static Uri uri(String name) {
        return new Uri.Builder().scheme("content").authority(AUTHORITY)
                .appendPath("shot").appendPath(name).build();
    }

    private static boolean owns(Context owner, File file) {
        if (file == null) return false;
        Lease lease = ACTIVE.get(file.getName());
        return lease != null && lease.file.equals(file) && lease.ownedBy(owner);
    }

    static synchronized Intent request(Context context, File file) throws IOException {
        if (file == null || !CaptureFile.validStill(file.getName())) throw new IOException();
        return request(context, file, false);
    }

    static synchronized Intent requestVideo(Context context, File file) throws IOException {
        if (file == null || !CaptureFile.validVideo(file.getName())) throw new IOException();
        return request(context, file, true);
    }

    private static Intent request(Context context, File file, boolean video) throws IOException {
        if (!file.equals(CaptureFile.find(context.getCacheDir(), file.getName()))
                || ACTIVE.containsKey(file.getName())) throw new IOException();
        ACTIVE.put(file.getName(), new Lease(context, file));
        Uri output = getUriForFile(context, AUTHORITY, file);
        if (!output.equals(uri(file.getName()))) throw new IllegalArgumentException();
        Intent intent = new Intent(video ? MediaStore.ACTION_VIDEO_CAPTURE : MediaStore.ACTION_IMAGE_CAPTURE)
                .putExtra(MediaStore.EXTRA_OUTPUT, output).addFlags(GRANTS);
        if (video) {
            // Camera apps may ignore hints; the returned file has independent hard admission limits.
            intent.putExtra(MediaStore.EXTRA_DURATION_LIMIT, CaptureFile.MAX_VIDEO_SECONDS)
                    .putExtra(MediaStore.EXTRA_SIZE_LIMIT, CaptureFile.MAX_VIDEO_BYTES);
        }
        intent.setClipData(ClipData.newRawUri("", output));
        return intent;
    }

    /** Only Photo studio has a saved-instance-state camera handoff. */
    static synchronized void handoff(Context context, File file) {
        if (owns(context, file) && CaptureFile.validStill(file.getName())) ACTIVE.put(file.getName(),
                new Lease(file, SystemClock.elapsedRealtime() + DAY));
    }

    /** Check the actual private output and adopt it under the reaper lock. */
    static synchronized File restore(Context context, String name) throws IOException {
        if (!CaptureFile.validStill(name)) return null;
        File file = CaptureFile.find(context.getCacheDir(), name);
        if (file == null) return null;
        Lease lease = ACTIVE.get(name);
        if (lease != null && lease.owner != null && lease.protectedAt(SystemClock.elapsedRealtime())
                && !lease.ownedBy(context)) return null;
        // A process restart has no in-memory reservation. A surviving valid file remains usable.
        ACTIVE.put(name, new Lease(context, file));
        return file;
    }

    private static boolean revokeUri(Context context, String name) {
        if (!CaptureFile.valid(name)) return false;
        try {
            context.revokeUriPermission(uri(name), GRANTS);
            return true;
        } catch (RuntimeException denied) {
            return false;
        }
    }

    static synchronized boolean revoke(Context context, String name) {
        Lease lease = ACTIVE.get(name);
        return lease != null && lease.ownedBy(context) && revokeUri(context, name);
    }

    /** A missing restore must not revoke a different live owner's output. */
    static synchronized void revokeMissing(Context context, String name) {
        if (!CaptureFile.validStill(name)) return;
        Lease lease = ACTIVE.get(name);
        if (lease != null && lease.protectedAt(SystemClock.elapsedRealtime())) {
            if (lease.owner != null) return;
            // A missing reserved file no longer needs its grant; an uncertain or
            // surviving reservation still belongs to the pending restoration.
            try {
                if (CaptureFile.find(context.getCacheDir(), name) != null) return;
            } catch (IOException | RuntimeException unavailable) {
                return;
            }
        }
        ACTIVE.remove(name);
        revokeUri(context, name);
    }

    private static void delete(File file) {
        try {
            file.delete(); // A later photo entry also reaps abandoned files.
        } catch (SecurityException unavailable) {
            // The exact private file may survive until the next age-bounded reap.
        }
    }

    static synchronized void discard(Context context, File file) {
        if (!owns(context, file)) return;
        revokeUri(context, file.getName());
        delete(file);
        ACTIVE.remove(file.getName());
    }

    /** Finish an already-revoked read without revoking a newer owner's grant. */
    static synchronized void finishRead(Context context, File file) {
        if (!owns(context, file)) return;
        delete(file);
        ACTIVE.remove(file.getName());
    }

    static void reap(Context app, File pending) {
        ForkJoinPool.commonPool().execute(() -> {
            try {
                for (File file : CaptureFile.expired(app.getCacheDir(), pending,
                        System.currentTimeMillis())) {
                    synchronized (CameraProvider.class) {
                        Lease lease = ACTIVE.get(file.getName());
                        if (lease != null && lease.protectedAt(SystemClock.elapsedRealtime())) continue;
                        File exact = CaptureFile.find(app.getCacheDir(), file.getName());
                        if (file.equals(exact) && System.currentTimeMillis() - exact.lastModified() > DAY) {
                            revokeUri(app, exact.getName());
                            delete(exact);
                            ACTIVE.remove(exact.getName());
                        }
                    }
                }
                synchronized (CameraProvider.class) {
                    ACTIVE.entrySet().removeIf(entry -> !entry.getValue().protectedAt(SystemClock.elapsedRealtime()));
                }
            } catch (IOException | RuntimeException unavailable) {
                // Never broaden the search when the private cache is unavailable.
            }
        });
    }
}

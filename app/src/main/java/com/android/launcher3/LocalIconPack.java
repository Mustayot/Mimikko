package com.android.launcher3;

import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Xml;

import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;

/** One already installed, pack-local resource set. Does not execute activity or pack code. */
final class LocalIconPack {
    private static final String NOVA = "com.novalauncher.THEME";
    private static final String GO = "com.gau.go.launcherex.theme";
    private static final String APEX = "com.anddoes.launcher.THEME";
    private static final String ADW = "org.adw.launcher.icons.ACTION_PICK_ICON";
    private static final int MAX_XML_BYTES = 2 * 1024 * 1024;
    private static final int MAX_BITMAP_BYTES = 4 * 1024 * 1024;
    private static final int MAX_SOURCE_SIDE = 2048;
    private static final int MAX_DRAW_SIDE = 512;
    private static final int MAX_CHOICES = 512;

    static final class Choice {
        final String packageName;
        final String label;

        Choice(String packageName, String label) {
            this.packageName = packageName;
            this.label = label;
        }
    }

    final IconPackMapping mapping;
    final String packageName;
    final long lastUpdate;
    final int version;
    private final Resources resources;
    private final Bitmap background;
    private final Bitmap mask;
    private final Bitmap overlay;

    private LocalIconPack(Resources resources, String packageName, PackageInfo identity,
            IconPackMapping mapping) {
        this.resources = resources;
        this.packageName = packageName;
        this.mapping = mapping;
        version = identity.versionCode;
        lastUpdate = identity.lastUpdateTime;
        background = decode(mapping.background);
        mask = decode(mapping.mask);
        overlay = decode(mapping.overlay);
    }

    static List<Choice> discover(PackageManager pm) {
        Map<String, Choice> choices = new LinkedHashMap<>();
        for (Intent intent : queries()) {
            List<ResolveInfo> matches = query(pm, intent);
            if (matches == null) continue;
            for (ResolveInfo match : matches) {
                ActivityInfo info = match == null ? null : match.activityInfo;
                if (!exported(info) || choices.containsKey(info.packageName)) continue;
                if (choices.size() == MAX_CHOICES) continue;
                String label;
                try {
                    CharSequence found = info.loadLabel(pm);
                    label = found == null ? info.packageName : found.toString().trim();
                } catch (RuntimeException unavailable) {
                    label = info.packageName;
                }
                if (label.isEmpty() || label.length() > 160) label = info.packageName;
                choices.put(info.packageName, new Choice(info.packageName, label));
            }
        }
        List<Choice> result = new ArrayList<>(choices.values());
        result.sort(Comparator.comparing((Choice choice) -> choice.packageName)
                .thenComparing(choice -> choice.label));
        return result;
    }

    private static Intent[] queries() {
        return new Intent[]{new Intent(NOVA), new Intent(GO),
                new Intent(Intent.ACTION_MAIN).addCategory(APEX), new Intent(ADW)};
    }

    private static List<ResolveInfo> query(PackageManager pm, Intent intent) {
        try {
            return pm.queryIntentActivities(intent, 0);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    private static boolean packageName(String name) {
        if (name == null || name.isEmpty() || name.length() > 255) return false;
        for (String part : name.split("\\.", -1)) {
            if (part.isEmpty() || !asciiLetter(part.charAt(0))) return false;
            for (int i = 1; i < part.length(); i++) {
                char c = part.charAt(i);
                if (!asciiLetter(c) && c != '_' && !(c >= '0' && c <= '9')) return false;
            }
        }
        return true;
    }

    private static boolean asciiLetter(char c) {
        return c >= 'A' && c <= 'Z' || c >= 'a' && c <= 'z';
    }

    private static boolean exported(ActivityInfo info) {
        return info != null && info.enabled && info.exported && packageName(info.packageName);
    }

    private static boolean isPack(PackageManager pm, String packageName) {
        if (!packageName(packageName)) return false;
        for (Intent intent : queries()) {
            List<ResolveInfo> matches = query(pm, intent.setPackage(packageName));
            if (matches == null) continue;
            for (ResolveInfo match : matches) {
                ActivityInfo info = match == null ? null : match.activityInfo;
                if (exported(info) && packageName.equals(info.packageName)) return true;
            }
        }
        return false;
    }

    static LocalIconPack load(PackageManager pm, String name) {
        if (!isPack(pm, name)) return null;
        try {
            PackageInfo before = pm.getPackageInfo(name, 0);
            Resources res = pm.getResourcesForApplication(name);
            int xml = res.getIdentifier("appfilter", "xml", name);
            IconPackMapping mapping;
            if (xml != 0) {
                if (!owned(res, name, "xml", xml)) return null;
                try (XmlResourceParser parser = res.getXml(xml)) {
                    mapping = IconPackMapping.parse(parser, key -> drawableId(res, name, key));
                }
            } else {
                final byte[] bytes;
                try (InputStream source = res.getAssets().open("appfilter.xml")) {
                    bytes = readLimited(source, MAX_XML_BYTES);
                }
                XmlPullParser parser = Xml.newPullParser();
                parser.setFeature(XmlPullParser.FEATURE_PROCESS_DOCDECL, false);
                parser.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, true);
                parser.setInput(new ByteArrayInputStream(bytes), "UTF-8");
                mapping = IconPackMapping.parse(parser, key -> drawableId(res, name, key));
            }
            LocalIconPack candidate = new LocalIconPack(res, name, before, mapping);
            if (!mapping.hasIcons() && !mapping.hasCalendars() && !candidate.hasLayers()) return null;
            PackageInfo after = pm.getPackageInfo(name, 0);
            return candidate.version == after.versionCode && candidate.lastUpdate == after.lastUpdateTime
                    ? candidate : null;
        } catch (PackageManager.NameNotFoundException | IOException | XmlPullParserException
                | RuntimeException invalidOrRemoved) {
            return null;
        }
    }

    private static boolean owned(Resources res, String name, String kind, int id) {
        return id != 0 && name.equals(res.getResourcePackageName(id))
                && kind.equals(res.getResourceTypeName(id));
    }

    private static int drawableId(Resources res, String name, String key) {
        int id = res.getIdentifier(key, "drawable", name);
        return owned(res, name, "drawable", id) ? id : 0;
    }

    private static byte[] readLimited(InputStream source, int max) throws IOException {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        byte[] buffer = new byte[8192];
        while (true) {
            int read = source.read(buffer, 0, Math.min(buffer.length, max + 1 - bytes.size()));
            if (read < 0) return bytes.toByteArray();
            if (read == 0) {
                int serial = source.read();
                if (serial < 0) return bytes.toByteArray();
                buffer[0] = (byte) serial;
                read = 1;
            }
            if (read > max - bytes.size()) throw new IOException("Pack resource too large");
            bytes.write(buffer, 0, read);
        }
    }

    boolean hasLayers() {
        return background != null || mask != null || overlay != null;
    }

    private Bitmap decode(int id) {
        try {
            if (!owned(resources, packageName, "drawable", id)) return null;
            byte[] bytes;
            try (InputStream resource = resources.openRawResource(id)) {
                bytes = readLimited(resource, MAX_BITMAP_BYTES);
            }
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
            int largest = Math.max(options.outWidth, options.outHeight);
            if (largest > MAX_SOURCE_SIDE || options.outWidth <= 0 || options.outHeight <= 0) return null;
            options.inJustDecodeBounds = false;
            options.inPreferredConfig = Bitmap.Config.ARGB_8888;
            options.inSampleSize = 1;
            while ((largest + options.inSampleSize - 1) / options.inSampleSize > MAX_DRAW_SIDE) {
                options.inSampleSize *= 2;
            }
            Bitmap decoded = BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
            if (decoded != null
                    && (decoded.getWidth() > MAX_DRAW_SIDE || decoded.getHeight() > MAX_DRAW_SIDE)) {
                decoded.recycle();
                return null;
            }
            return decoded;
        } catch (IOException | RuntimeException unreadable) {
            return null;
        }
    }

    Drawable render(String component, int day, Resources display, Supplier<Drawable> stockProvider) {
        Bitmap replacement = decode(mapping.calendarIcon(component, day));
        if (replacement == null) replacement = decode(mapping.staticIcon(component));
        if (replacement != null) return new BitmapDrawable(display, replacement);
        Drawable stock = stockProvider.get();
        if (stock == null || !hasLayers()) return stock;
        Bitmap raster = rasterize(stock);
        if (raster == null) return stock;
        Bitmap merged = IconPackComposition.compose(raster, background, mask, overlay, mapping.scale);
        raster.recycle();
        return merged == raster ? stock : new BitmapDrawable(display, merged);
    }

    private static Bitmap rasterize(Drawable icon) {
        int width = icon.getIntrinsicWidth();
        int height = icon.getIntrinsicHeight();
        if (width <= 0 || height <= 0) return null;
        float ratio = Math.min(1f, (float) MAX_DRAW_SIDE / Math.max(width, height));
        width = Math.max(1, (int) (width * ratio));
        height = Math.max(1, (int) (height * ratio));
        Rect oldBounds = new Rect(icon.getBounds());
        Bitmap raster = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(raster);
        try {
            icon.setBounds(0, 0, width, height);
            icon.draw(canvas);
            return raster;
        } catch (RuntimeException unreadable) {
            raster.recycle();
            return null;
        } finally {
            canvas.setBitmap(null);
            icon.setBounds(oldBounds);
        }
    }
}

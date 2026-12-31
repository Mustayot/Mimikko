package com.android.launcher3;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.Arrays;

/** Disposable candidate-only native codec and receipt witness. No official media or screen capture. */
public final class WallpaperNativeRunner extends Instrumentation {
    private String stage = "environment";

    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            check(Build.VERSION.SDK_INT == 28, "expected isolated API28");
            check(getTargetContext().getPackageName().equals("org.mimikko.launcher"), "wrong target");
            exercise(getTargetContext());
            result.putString("m234_native", "PASS api=28 candidate-only");
            finish(Activity.RESULT_OK, result);
        } catch (Throwable failed) {
            result.putString("m234_native", "FAIL stage=" + stage + " type=" + failed.getClass().getSimpleName());
            finish(Activity.RESULT_CANCELED, result);
        }
    }

    private static void check(boolean yes, String why) {
        if (!yes) throw new AssertionError(why);
    }

    interface IO { void run() throws IOException; }
    private static void reject(IO op) throws IOException {
        try { op.run(); } catch (IOException expected) { return; }
        throw new AssertionError("expected refusal");
    }

    private void exercise(Context owner) throws IOException {
        Path root = owner.getNoBackupFilesDir().toPath();
        WallpaperSlotStore store = new WallpaperSlotStore(root);
        WallpaperSlots.Mode weekly = WallpaperSlots.Mode.WEEKLY;
        check(store.load().generation == 0, "not a fresh fixture");

        stage = "legacy-jpeg";
        Bitmap old = Bitmap.createBitmap(96,96, Bitmap.Config.ARGB_8888);
        old.eraseColor(Color.BLUE);
        ByteArrayOutputStream oldOut = new ByteArrayOutputStream();
        check(old.compress(Bitmap.CompressFormat.JPEG,90,oldOut), "old codec");
        old.recycle();
        byte[] jpeg = oldOut.toByteArray();
        WallpaperSlots oldState = store.save(0, weekly, 0, jpeg, () -> {});
        check(Files.isRegularFile(root.resolve("wallpaper-slots").resolve(oldState.get(weekly, 0) + ".jpg")), "old storage");
        store.apply(store.offer(oldState.generation, weekly, 0), Instant.EPOCH, () -> {},
            bytes -> WallpaperSlotsPlatform.applyHome(owner, bytes, () -> {}));
        int oldReceipt = WallpaperSlotsPlatform.currentSystemId(owner);
        check(oldReceipt > 0, "old receipt");
        LocalBackupShelf shelf = new LocalBackupShelf(owner.getNoBackupFilesDir());
        DesktopSnapshot oldCopy = DesktopWallpaperBackup.capture(owner);
        check(ByteBuffer.wrap(oldCopy.encode()).getInt() == 0x4d4d4403, "legacy version");
        shelf.save(new LocalBackupRequest("Legacy JPEG", DesktopSnapshot.WALLPAPER), oldCopy);

        stage = "native-webp-crop";
        Bitmap source = Bitmap.createBitmap(192,96,Bitmap.Config.ARGB_8888);
        // The middle 96x96 crop is black with two alpha halves. Distinct opaque
        // red margins would expose a resize or letterbox instead of center fill.
        int[] pixels = new int[192 * 96];
        for (int y=0; y<96; y++) for (int x=0; x<192; x++)
            pixels[y*192+x] = x<48 || x>=144 ? Color.RED : Color.argb(y<48 ? 64 : 192,0,0,0);
        source.setPixels(pixels,0,192,0,0,192,96);
        WallpaperImportFrame.Result framed = WallpaperImportFrame.encodeImport(source, new WallpaperCenterCrop(96,96));
        source.recycle();
        byte[] webp = framed.imageBytes;
        check(!framed.reduced && WallpaperImageFormat.of(webp, WallpaperSlotStore.MAX_IMAGE) == WallpaperImageFormat.WEBP,
                "native still WebP");
        stage = "native-webp-preview";
        Bitmap preview = WallpaperSlotsPlatform.preview(webp);
        try {
            check(preview.getWidth()==96 && preview.getHeight()==96, "native crop geometry");
            int top = preview.getPixel(48,16), bottom = preview.getPixel(48,80);
            check(Math.abs(Color.alpha(top)-64)<=1 && Math.abs(Color.alpha(bottom)-192)<=1, "alpha");
            check(Color.red(top)<12 && Color.red(bottom)<12, "center crop");
        } finally { preview.recycle(); }
        stage = "webp-save-reopen";
        WallpaperSlots changed = store.save(oldState.generation, weekly,1,webp,() -> {});
        WallpaperSlotStore reopened = new WallpaperSlotStore(root);
        check(Arrays.equals(jpeg,reopened.preview(reopened.offer(changed.generation, weekly,0))), "old slot");
        check(Arrays.equals(webp,reopened.preview(reopened.offer(changed.generation,weekly,1))), "new slot");
        check(Files.isRegularFile(root.resolve("wallpaper-slots").resolve(changed.get(weekly,1)+".webp")),"WebP extension");
        reject(() -> reopened.save(changed.generation,weekly,0,Arrays.copyOf(webp,webp.length-1),() -> {}));
        reject(() -> reopened.save(changed.generation,weekly,0,webp,() -> {throw new IOException();}));
        check(Arrays.equals(jpeg,reopened.preview(reopened.offer(changed.generation,weekly,0))),"refusal replaced old slot");

        stage = "native-os-apply";
        reopened.apply(reopened.offer(changed.generation,weekly,1),Instant.EPOCH,() -> {},
            bytes -> WallpaperSlotsPlatform.applyHome(owner, bytes, () -> {}));
        int webpReceipt=WallpaperSlotsPlatform.currentSystemId(owner);
        check(webpReceipt>0 && webpReceipt!=oldReceipt,"no fresh system acknowledgement");
        stage = "named-webp-backup";
        DesktopSnapshot snapshot=DesktopWallpaperBackup.capture(owner);
        check(ByteBuffer.wrap(snapshot.encode()).getInt()==0x4d4d440a,"WebP version");
        shelf.save(new LocalBackupRequest("Native WebP", DesktopSnapshot.WALLPAPER),snapshot);
        LocalBackupShelf cold = new LocalBackupShelf(owner.getNoBackupFilesDir());
        DesktopSnapshot saved = cold.read("Native WebP.mmd");
        DesktopSnapshot legacy = cold.read("Legacy JPEG.mmd");
        check(Arrays.equals(webp,saved.wallpaperBytes()) && Arrays.equals(jpeg,legacy.wallpaperBytes()), "cold named files");
        check(Arrays.equals(oldCopy.encode(),legacy.encode()),"legacy bytes");
        stage = "native-restore-old";
        check(DesktopWallpaperBackup.review(owner,legacy)==webpReceipt,"review receipt");
        DesktopWallpaperBackup.apply(owner,legacy,webpReceipt,() -> {});
        int legacyReceipt=WallpaperSlotsPlatform.currentSystemId(owner);
        check(legacyReceipt>0 && legacyReceipt!=webpReceipt,"legacy restore receipt");
        check(Arrays.equals(jpeg,DesktopWallpaperBackup.capture(owner).wallpaperBytes()),"legacy restore capture");
        stage = "native-restore-webp";
        check(DesktopWallpaperBackup.review(owner,saved)==legacyReceipt,"new review receipt");
        DesktopWallpaperBackup.apply(owner,saved,legacyReceipt,() -> {});
        int restored=WallpaperSlotsPlatform.currentSystemId(owner);
        check(restored>0 && restored!=legacyReceipt,"WebP restore receipt");
        check(Arrays.equals(webp,DesktopWallpaperBackup.capture(owner).wallpaperBytes()),"new restore capture");
        check(reopened.load().generation==changed.generation,"restore changed slot state");
        System.out.println("M234_NATIVE_WITNESS crop=96x96 alpha=64/192 jpeg+webp cold-records=true version3+10=true receipt-transitions=4");
    }
}

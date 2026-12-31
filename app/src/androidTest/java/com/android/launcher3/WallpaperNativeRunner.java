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
            check(Build.VERSION.SDK_INT == 30, "expected isolated API30");
            check(getTargetContext().getPackageName().equals("org.mimikko.launcher"), "wrong target");
            exercise(getTargetContext());
            result.putString("m234_native", "PASS api=30 candidate-only lossless-pixels=9607");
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
        // The middle 96x96 crop is two alpha halves with a small distinct opaque color area. Distinct opaque
        // red margins would expose a resize or letterbox instead of center fill.
        int[] pixels = new int[192 * 96];
        for (int y=0; y<96; y++) for (int x=0; x<192; x++)
            pixels[y*192+x] = x<48 || x>=144 ? Color.RED : x<64 ? Color.rgb(16+y,113,203)
                    : Color.argb(y<48 ? 64 : 192,0,0,0);
        source.setPixels(pixels,0,192,0,0,192,96);
        int[] expected = new int[96 * 96];
        // Native source read of the analytically selected middle region, no decoder or reference crop.
        source.getPixels(expected,0,96,48,0,96,96);
        WallpaperImportFrame.Result framed = WallpaperImportFrame.encodeImport(source, new WallpaperCenterCrop(96,96));
        source.recycle();
        byte[] webp = framed.imageBytes;
        check(!framed.reduced && WallpaperImageFormat.of(webp, WallpaperSlotStore.MAX_IMAGE) == WallpaperImageFormat.WEBP,
                "native still WebP");
        // Quality 100 on Q+ is lossless; independently require an actual VP8L image chunk.
        ByteBuffer riff = ByteBuffer.wrap(webp).order(java.nio.ByteOrder.LITTLE_ENDIAN);
        boolean vp8l = false;
        for (int at = 12; at + 8 <= webp.length;) {
            int type = riff.getInt(at), bytes = riff.getInt(at+4);
            if (type == 0x4c385056) vp8l = true;
            check(bytes > 0 && bytes <= webp.length - at - 8, "invalid native chunk");
            at += 8 + bytes + (bytes & 1);
        }
        check(vp8l, "Q+ quality 100 did not yield VP8L");
        stage = "native-webp-preview";
        Bitmap preview = WallpaperSlotsPlatform.preview(webp);
        try {
            check(preview.getWidth()==96 && preview.getHeight()==96, "native crop geometry");
            int top = preview.getPixel(48,16), bottom = preview.getPixel(48,80);
            check(Math.abs(Color.alpha(top)-64)<=1 && Math.abs(Color.alpha(bottom)-192)<=1, "alpha");
            check(Color.red(top)<12 && Color.red(bottom)<12, "center crop");
            stage = "native-lossless-all-pixels";
            int[] observed = new int[expected.length];
            preview.getPixels(observed,0,96,0,0,96,96);
            check(Arrays.equals(expected, observed), "Q+ native lossless RGBA mismatch");
            check(observed[0] == Color.rgb(16,113,203), "opaque color expected");
            // Independently encode an opaque bitmap, require lossless VP8L and all pixels unchanged.
            Bitmap opaque = Bitmap.createBitmap(17,23,Bitmap.Config.ARGB_8888);
            int[] opaqueExpected = new int[17*23];
            for (int n=0;n<opaqueExpected.length;n++) opaqueExpected[n]=Color.rgb(n%256,(n*5)%256,(n*13)%256);
            opaque.setPixels(opaqueExpected,0,17,0,0,17,23);
            byte[] encodedOpaque;
            try { encodedOpaque=WallpaperSlotsPlatform.normalize(opaque); } finally { opaque.recycle(); }
            check(WallpaperImageFormat.of(encodedOpaque, WallpaperSlotStore.MAX_IMAGE)==WallpaperImageFormat.WEBP,"opaque WebP");
            ByteBuffer container=ByteBuffer.wrap(encodedOpaque).order(java.nio.ByteOrder.LITTLE_ENDIAN);
            boolean opaqueLossless=false;
            for (int at=12;at+8<=encodedOpaque.length;) {
                int kind=container.getInt(at), length=container.getInt(at+4);
                if (kind==0x4c385056) opaqueLossless=true;
                check(length>0 && length<=encodedOpaque.length-at-8,"opaque chunk");
                at+=8+length+(length&1);
            }
            check(opaqueLossless,"opaque Q+ VP8L missing");
            Bitmap decodedOpaque=WallpaperSlotsPlatform.preview(encodedOpaque);
            try {
                check(decodedOpaque.getWidth()==17 && decodedOpaque.getHeight()==23,"opaque geometry");
                int[] opaqueActual=new int[opaqueExpected.length];
                decodedOpaque.getPixels(opaqueActual,0,17,0,0,17,23);
                check(Arrays.equals(opaqueExpected,opaqueActual),"opaque native lossless RGB mismatch");
            } finally { decodedOpaque.recycle(); }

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
        System.out.println("M234_NATIVE_WITNESS crop=96x96 alpha-samples=64/192 lossless-alpha-rgba=9216 lossless-opaque-rgb=391 jpeg+webp cold-records=true version3+10=true receipt-transitions=4");
    }
}

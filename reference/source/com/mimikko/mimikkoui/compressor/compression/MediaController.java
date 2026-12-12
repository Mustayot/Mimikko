package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMetadataRetriever;
import android.os.Build;
import android.util.Log;
import android.view.Surface;
import com.tencent.bugly.beta.tinker.TinkerReport;
import java.io.File;
import java.nio.ByteBuffer;

@SuppressLint({"NewApi"})
/* loaded from: classes.dex */
public class MediaController {
    public static final String MIME_TYPE = "video/avc";
    private static final String TAG = "MediaController";
    private static final int bSA = 4;
    private static final int bSB = 5;
    private static volatile MediaController bSC = null;
    private static final int bSE = 640;
    private static final int bSF = 360;
    private static final int bSG = 450000;
    private static final int bSw = 0;
    private static final int bSx = 1;
    private static final int bSy = 2;
    private static final int bSz = 3;
    private boolean bSD = true;

    public static native int convertVideoFrame(ByteBuffer byteBuffer, ByteBuffer byteBuffer2, int i, int i2, int i3, int i4, int i5);

    private static boolean jO(int i) {
        if (i == 39 || i == 2130706688) {
            return true;
        }
        switch (i) {
            case 19:
            case 20:
            case 21:
                return true;
            default:
                return false;
        }
    }

    public static MediaController aab() {
        MediaController mediaController = bSC;
        if (mediaController == null) {
            synchronized (MediaController.class) {
                mediaController = bSC;
                if (mediaController == null) {
                    mediaController = new MediaController();
                    bSC = mediaController;
                }
            }
        }
        return mediaController;
    }

    @SuppressLint({"NewApi"})
    public static int a(MediaCodecInfo mediaCodecInfo, String str) {
        MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfo.getCapabilitiesForType(str);
        int i = 0;
        for (int i2 = 0; i2 < capabilitiesForType.colorFormats.length; i2++) {
            int i3 = capabilitiesForType.colorFormats[i2];
            if (jO(i3)) {
                if (!mediaCodecInfo.getName().equals("OMX.SEC.AVC.Encoder") || i3 != 19) {
                    return i3;
                }
                i = i3;
            }
        }
        return i;
    }

    private void r(boolean z, boolean z2) {
        if (this.bSD) {
            this.bSD = false;
        }
    }

    public static class a implements Runnable {
        private String bSH;
        private File bSI;

        private a(String str, File file) {
            this.bSH = str;
            this.bSI = file;
        }

        public static void h(final String str, final File file) {
            new Thread(new Runnable() { // from class: com.mimikko.mimikkoui.compressor.compression.MediaController.a.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Thread thread = new Thread(new a(str, file), "VideoConvertRunnable");
                        thread.start();
                        thread.join();
                    } catch (Exception e) {
                        Log.e(MediaController.TAG, e.getMessage());
                    }
                }
            }).start();
        }

        @Override // java.lang.Runnable
        public void run() {
            MediaController.aab().g(this.bSH, this.bSI);
        }
    }

    public static MediaCodecInfo fh(String str) {
        int codecCount = MediaCodecList.getCodecCount();
        MediaCodecInfo mediaCodecInfo = null;
        for (int i = 0; i < codecCount; i++) {
            MediaCodecInfo codecInfoAt = MediaCodecList.getCodecInfoAt(i);
            if (codecInfoAt.isEncoder()) {
                MediaCodecInfo mediaCodecInfo2 = mediaCodecInfo;
                for (String str2 : codecInfoAt.getSupportedTypes()) {
                    if (str2.equalsIgnoreCase(str)) {
                        if (!codecInfoAt.getName().equals("OMX.SEC.avc.enc") || codecInfoAt.getName().equals("OMX.SEC.AVC.Encoder")) {
                            return codecInfoAt;
                        }
                        mediaCodecInfo2 = codecInfoAt;
                    }
                }
                mediaCodecInfo = mediaCodecInfo2;
            }
        }
        return mediaCodecInfo;
    }

    public void e(String str, File file) {
        f(str, file);
    }

    private void f(String str, File file) {
        a.h(str, file);
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0098, code lost:
    
        if (r12 == (-1)) goto L30;
     */
    @TargetApi(16)
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private long a(MediaExtractor mediaExtractor, b bVar, MediaCodec.BufferInfo bufferInfo, long j, long j2, File file, boolean z) throws Exception {
        ByteBuffer byteBuffer;
        long j3;
        boolean z2;
        long j4 = j;
        int a2 = a(mediaExtractor, z);
        if (a2 < 0) {
            return -1L;
        }
        mediaExtractor.selectTrack(a2);
        MediaFormat trackFormat = mediaExtractor.getTrackFormat(a2);
        int a3 = bVar.a(trackFormat, z);
        int integer = trackFormat.getInteger("max-input-size");
        int i = 0;
        if (j4 > 0) {
            mediaExtractor.seekTo(j4, 0);
        } else {
            mediaExtractor.seekTo(0L, 0);
        }
        ByteBuffer allocateDirect = ByteBuffer.allocateDirect(integer);
        boolean z3 = false;
        long j5 = -1;
        while (!z3) {
            int sampleTrackIndex = mediaExtractor.getSampleTrackIndex();
            if (sampleTrackIndex == a2) {
                bufferInfo.size = mediaExtractor.readSampleData(allocateDirect, i);
                if (bufferInfo.size < 0) {
                    bufferInfo.size = i;
                    byteBuffer = allocateDirect;
                    z2 = true;
                    j3 = 0;
                } else {
                    ByteBuffer byteBuffer2 = allocateDirect;
                    bufferInfo.presentationTimeUs = mediaExtractor.getSampleTime();
                    long j6 = (j4 <= 0 || j5 != -1) ? j5 : bufferInfo.presentationTimeUs;
                    j3 = 0;
                    if (j2 < 0 || bufferInfo.presentationTimeUs < j2) {
                        bufferInfo.offset = 0;
                        bufferInfo.flags = mediaExtractor.getSampleFlags();
                        byteBuffer = byteBuffer2;
                        bVar.a(a3, byteBuffer, bufferInfo, z);
                        mediaExtractor.advance();
                        j5 = j6;
                        z2 = false;
                    } else {
                        j5 = j6;
                        byteBuffer = byteBuffer2;
                        z2 = true;
                    }
                }
            } else {
                byteBuffer = allocateDirect;
                j3 = 0;
            }
            if (z2) {
                z3 = true;
            }
            allocateDirect = byteBuffer;
            j4 = j;
            i = 0;
        }
        mediaExtractor.unselectTrack(a2);
        return j5;
    }

    @TargetApi(16)
    private int a(MediaExtractor mediaExtractor, boolean z) {
        int trackCount = mediaExtractor.getTrackCount();
        for (int i = 0; i < trackCount; i++) {
            String string = mediaExtractor.getTrackFormat(i).getString("mime");
            if (z) {
                if (string.startsWith("audio/")) {
                    return i;
                }
            } else if (string.startsWith("video/")) {
                return i;
            }
        }
        return -5;
    }

    public String g(String str, File file) {
        return a(str, file, 0, 0, 0);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(11:(1:(1:33)(12:471|472|473|474|(1:476)(1:478)|477|(1:41)|73|(3:75|76|77)|81|57|58))(1:484)|35|36|(10:82|83|84|(3:430|431|(3:433|(3:435|(1:444)(1:441)|442)(2:445|(1:447)(2:448|(1:450)(2:451|(1:453)(2:454|(1:456)(1:457)))))|443)(2:458|459))(1:86)|87|88|89|90|91|(34:93|(32:95|96|(1:98)(1:407)|99|100|(1:102)|104|105|106|107|108|(4:392|393|395|396)(1:110)|111|112|113|114|115|(3:379|380|381)(2:117|118)|119|120|121|(3:362|363|(11:365|366|125|(5:127|(5:333|334|(2:336|(1:353)(5:338|(1:340)(1:352)|341|342|(1:344)(1:351)))(2:354|(2:356|(4:347|(2:349|350)|130|(1:(7:135|136|137|138|(1:140)(4:248|(3:323|324|(1:326))(2:250|(2:252|(2:256|257))(1:(4:259|260|(1:262)(1:319)|(8:264|265|(4:273|274|275|(3:277|278|(1:280))(2:281|(11:283|(3:287|(2:293|(4:295|296|297|298)(1:305))|306)|311|299|(1:302)|303|304|268|(1:270)(1:272)|271|255)))|267|268|(0)(0)|271|255)(3:316|317|318))(3:320|321|322)))|254|255)|(3:245|246|247)(6:142|143|(1:145)(6:150|(2:152|(2:233|234)(1:(8:155|156|(1:160)(1:224)|161|(4:188|189|190|(5:192|193|(7:195|196|197|198|199|200|201)(4:209|210|211|(3:213|214|215)(1:216))|164|(3:168|169|(1:171)(2:172|(1:174)))(4:166|167|147|148)))|163|164|(0)(0))(3:230|231|232)))|240|167|147|148)|146|147|148)|149)))))|345|(0))|129|130|(8:(0)|135|136|137|138|(0)(0)|(0)(0)|149))|360|361|179|(1:181)|(1:183)|(1:185)|(1:187))(1:368))(1:123)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))|408|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))(2:409|(34:411|(32:413|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))|408|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))(34:414|(33:421|422|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))|408|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))))(1:38)|39|(0)|73|(0)|81|57|58) */
    /* JADX WARN: Can't wrap try/catch for region: R(34:93|(32:95|96|(1:98)(1:407)|99|100|(1:102)|104|105|106|107|108|(4:392|393|395|396)(1:110)|111|112|113|114|115|(3:379|380|381)(2:117|118)|119|120|121|(3:362|363|(11:365|366|125|(5:127|(5:333|334|(2:336|(1:353)(5:338|(1:340)(1:352)|341|342|(1:344)(1:351)))(2:354|(2:356|(4:347|(2:349|350)|130|(1:(7:135|136|137|138|(1:140)(4:248|(3:323|324|(1:326))(2:250|(2:252|(2:256|257))(1:(4:259|260|(1:262)(1:319)|(8:264|265|(4:273|274|275|(3:277|278|(1:280))(2:281|(11:283|(3:287|(2:293|(4:295|296|297|298)(1:305))|306)|311|299|(1:302)|303|304|268|(1:270)(1:272)|271|255)))|267|268|(0)(0)|271|255)(3:316|317|318))(3:320|321|322)))|254|255)|(3:245|246|247)(6:142|143|(1:145)(6:150|(2:152|(2:233|234)(1:(8:155|156|(1:160)(1:224)|161|(4:188|189|190|(5:192|193|(7:195|196|197|198|199|200|201)(4:209|210|211|(3:213|214|215)(1:216))|164|(3:168|169|(1:171)(2:172|(1:174)))(4:166|167|147|148)))|163|164|(0)(0))(3:230|231|232)))|240|167|147|148)|146|147|148)|149)))))|345|(0))|129|130|(8:(0)|135|136|137|138|(0)(0)|(0)(0)|149))|360|361|179|(1:181)|(1:183)|(1:185)|(1:187))(1:368))(1:123)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0))|408|96|(0)(0)|99|100|(0)|104|105|106|107|108|(0)(0)|111|112|113|114|115|(0)(0)|119|120|121|(0)(0)|124|125|(0)|360|361|179|(0)|(0)|(0)|(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:134:0x03f9, code lost:
    
        r29 = r5;
        r4 = r39;
        r3 = r40;
        r5 = r41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:372:0x06da, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:373:0x06db, code lost:
    
        r46 = r2;
        r10 = r26;
        r26 = r35;
        r1 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:386:0x06e9, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:387:0x06ea, code lost:
    
        r46 = r2;
        r37 = r13;
     */
    /* JADX WARN: Code restructure failed: missing block: B:389:0x06f5, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:390:0x06f6, code lost:
    
        r46 = r2;
        r37 = r13;
        r10 = r26;
        r26 = r35;
        r1 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:404:0x0701, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:405:0x0702, code lost:
    
        r46 = r2;
        r37 = r13;
        r10 = r26;
        r26 = r35;
        r1 = r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:467:0x07b3, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:468:0x07c0, code lost:
    
        r37 = r13;
        r26 = r15;
     */
    /* JADX WARN: Removed duplicated region for block: B:102:0x02b7 A[Catch: all -> 0x01ed, Exception -> 0x023c, TRY_ENTER, TRY_LEAVE, TryCatch #8 {all -> 0x01ed, blocks: (B:431:0x0147, B:433:0x0155, B:435:0x0161, B:437:0x0167, B:439:0x016f, B:443:0x01b0, B:93:0x0228, B:95:0x022c, B:102:0x02b7, B:393:0x02d4, B:396:0x02dd, B:380:0x030f, B:363:0x0339, B:365:0x0347, B:334:0x0378, B:336:0x037e, B:338:0x0384, B:340:0x038a, B:342:0x0393, B:344:0x0399, B:347:0x03c9, B:349:0x03d3, B:324:0x0422, B:326:0x0428, B:252:0x043e, B:256:0x0445, B:262:0x0454, B:278:0x046b, B:280:0x0471, B:351:0x03ab, B:352:0x038e, B:411:0x024b, B:413:0x0257, B:419:0x0265, B:421:0x026d, B:445:0x017d, B:448:0x0189, B:451:0x0195, B:454:0x01a1, B:458:0x01e5, B:459:0x01ec), top: B:430:0x0147 }] */
    /* JADX WARN: Removed duplicated region for block: B:110:0x02f9  */
    /* JADX WARN: Removed duplicated region for block: B:117:0x0320 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0365  */
    /* JADX WARN: Removed duplicated region for block: B:127:0x0370  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x0414  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0526 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:166:0x0649  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x061b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:181:0x0737 A[Catch: Exception -> 0x076b, all -> 0x07b1, TryCatch #2 {Exception -> 0x076b, blocks: (B:178:0x0725, B:179:0x0732, B:181:0x0737, B:183:0x073c, B:185:0x0741, B:187:0x0749, B:41:0x075c), top: B:177:0x0725 }] */
    /* JADX WARN: Removed duplicated region for block: B:183:0x073c A[Catch: Exception -> 0x076b, all -> 0x07b1, TryCatch #2 {Exception -> 0x076b, blocks: (B:178:0x0725, B:179:0x0732, B:181:0x0737, B:183:0x073c, B:185:0x0741, B:187:0x0749, B:41:0x075c), top: B:177:0x0725 }] */
    /* JADX WARN: Removed duplicated region for block: B:185:0x0741 A[Catch: Exception -> 0x076b, all -> 0x07b1, TryCatch #2 {Exception -> 0x076b, blocks: (B:178:0x0725, B:179:0x0732, B:181:0x0737, B:183:0x073c, B:185:0x0741, B:187:0x0749, B:41:0x075c), top: B:177:0x0725 }] */
    /* JADX WARN: Removed duplicated region for block: B:187:0x0749 A[Catch: Exception -> 0x076b, all -> 0x07b1, TryCatch #2 {Exception -> 0x076b, blocks: (B:178:0x0725, B:179:0x0732, B:181:0x0737, B:183:0x073c, B:185:0x0741, B:187:0x0749, B:41:0x075c), top: B:177:0x0725 }] */
    /* JADX WARN: Removed duplicated region for block: B:245:0x0514 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:248:0x041f  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x0506  */
    /* JADX WARN: Removed duplicated region for block: B:272:0x050a  */
    /* JADX WARN: Removed duplicated region for block: B:347:0x03c9 A[Catch: all -> 0x01ed, Exception -> 0x03e4, TryCatch #8 {all -> 0x01ed, blocks: (B:431:0x0147, B:433:0x0155, B:435:0x0161, B:437:0x0167, B:439:0x016f, B:443:0x01b0, B:93:0x0228, B:95:0x022c, B:102:0x02b7, B:393:0x02d4, B:396:0x02dd, B:380:0x030f, B:363:0x0339, B:365:0x0347, B:334:0x0378, B:336:0x037e, B:338:0x0384, B:340:0x038a, B:342:0x0393, B:344:0x0399, B:347:0x03c9, B:349:0x03d3, B:324:0x0422, B:326:0x0428, B:252:0x043e, B:256:0x0445, B:262:0x0454, B:278:0x046b, B:280:0x0471, B:351:0x03ab, B:352:0x038e, B:411:0x024b, B:413:0x0257, B:419:0x0265, B:421:0x026d, B:445:0x017d, B:448:0x0189, B:451:0x0195, B:454:0x01a1, B:458:0x01e5, B:459:0x01ec), top: B:430:0x0147 }] */
    /* JADX WARN: Removed duplicated region for block: B:362:0x0339 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:379:0x030f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:392:0x02d4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:407:0x029d  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x075c A[Catch: Exception -> 0x076b, all -> 0x07b1, TRY_LEAVE, TryCatch #2 {Exception -> 0x076b, blocks: (B:178:0x0725, B:179:0x0732, B:181:0x0737, B:183:0x073c, B:185:0x0741, B:187:0x0749, B:41:0x075c), top: B:177:0x0725 }] */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0802  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0807  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x08a3  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x08a8  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0772  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x029c  */
    @TargetApi(16)
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String a(String str, File file, int i, int i2, int i3) {
        Throwable th;
        b bVar;
        File file2;
        File file3;
        Exception exc;
        MediaExtractor mediaExtractor;
        MediaExtractor mediaExtractor2;
        boolean z;
        MediaCodec.BufferInfo bufferInfo;
        b a2;
        MediaExtractor mediaExtractor3;
        MediaCodec.BufferInfo bufferInfo2;
        MediaCodec.BufferInfo bufferInfo3;
        long j;
        int i4;
        Exception exc2;
        com.mimikko.mimikkoui.compressor.compression.a aVar;
        MediaCodec mediaCodec;
        MediaCodec mediaCodec2;
        d dVar;
        com.mimikko.mimikkoui.compressor.compression.a aVar2;
        boolean z2;
        int i5;
        String lowerCase;
        int i6;
        char c;
        int i7;
        char c2;
        int i8;
        File file4;
        int i9;
        int i10;
        int i11;
        ByteBuffer[] inputBuffers;
        ByteBuffer[] outputBuffers;
        ByteBuffer[] byteBufferArr;
        boolean z3;
        boolean z4;
        int i12;
        ByteBuffer[] inputBuffers2;
        boolean z5;
        int i13;
        ByteBuffer inputBuffer;
        boolean z6;
        boolean z7;
        MediaCodec.BufferInfo bufferInfo4;
        com.mimikko.mimikkoui.compressor.compression.a aVar3;
        int dequeueOutputBuffer;
        ByteBuffer[] byteBufferArr2;
        int i14;
        int i15;
        ByteBuffer outputBuffer;
        ByteBuffer byteBuffer;
        ByteBuffer byteBuffer2;
        boolean z8;
        int i16;
        boolean z9;
        MediaController mediaController = this;
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        mediaMetadataRetriever.setDataSource(str);
        String extractMetadata = mediaMetadataRetriever.extractMetadata(19);
        String extractMetadata2 = mediaMetadataRetriever.extractMetadata(18);
        String extractMetadata3 = mediaMetadataRetriever.extractMetadata(24);
        int i17 = i > 0 ? i : bSE;
        int i18 = i2 > 0 ? i2 : bSF;
        int intValue = Integer.valueOf(extractMetadata3).intValue();
        int intValue2 = Integer.valueOf(extractMetadata).intValue();
        int intValue3 = Integer.valueOf(extractMetadata2).intValue();
        int i19 = i3 > 0 ? i3 : bSG;
        File file5 = new File(file, "VIDEO_" + System.currentTimeMillis() + ".mp4");
        int i20 = 270;
        if (Build.VERSION.SDK_INT >= 18 || i18 <= i17 || i17 == intValue2 || i18 == intValue3) {
            if (Build.VERSION.SDK_INT > 20) {
                if (intValue == 90) {
                    intValue = 0;
                } else if (intValue == 180) {
                    i20 = TinkerReport.KEY_APPLIED_VERSION_CHECK;
                    intValue = 0;
                    int i21 = i17;
                    i17 = i18;
                    i18 = i21;
                } else if (intValue == 270) {
                    intValue = 0;
                    i20 = 90;
                } else if (intValue == 0) {
                    i20 = 0;
                }
            }
            i20 = 0;
            int i212 = i17;
            i17 = i18;
            i18 = i212;
        } else {
            intValue = 90;
        }
        File file6 = new File(str);
        if (!file6.canRead()) {
            mediaController.r(true, true);
            return null;
        }
        mediaController.bSD = true;
        long currentTimeMillis = System.currentTimeMillis();
        if (i18 != 0 && i17 != 0) {
            try {
                bufferInfo = new MediaCodec.BufferInfo();
                c cVar = new c();
                cVar.Q(file5);
                cVar.setRotation(intValue);
                cVar.setSize(i18, i17);
                a2 = new b().a(cVar);
            } catch (Exception e) {
                file2 = file5;
                file3 = file6;
                exc = e;
                mediaExtractor = null;
                bVar = null;
            } catch (Throwable th2) {
                th = th2;
                bVar = null;
            }
            try {
                mediaExtractor3 = new MediaExtractor();
                try {
                    mediaExtractor3.setDataSource(file6.toString());
                } catch (Exception e2) {
                    e = e2;
                    mediaExtractor2 = mediaExtractor3;
                    bVar = a2;
                } catch (Throwable th3) {
                    th = th3;
                    mediaExtractor2 = mediaExtractor3;
                    bVar = a2;
                }
            } catch (Exception e3) {
                bVar = a2;
                file2 = file5;
                file3 = file6;
                exc = e3;
                mediaExtractor = null;
            } catch (Throwable th4) {
                bVar = a2;
                th = th4;
                mediaExtractor2 = null;
                if (mediaExtractor2 != null) {
                }
                if (bVar != null) {
                }
                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                throw th;
            }
            try {
                if (i18 != intValue2) {
                    bufferInfo2 = bufferInfo;
                    bVar = a2;
                    mediaExtractor2 = mediaExtractor3;
                } else {
                    if (i17 == intValue3) {
                        bVar = a2;
                        try {
                            long a3 = a(mediaExtractor3, a2, bufferInfo, -1L, -1L, file5, false);
                            if (a3 != -1) {
                                j = a3;
                                file2 = file5;
                            } else {
                                file2 = file5;
                                j = -1;
                            }
                            bufferInfo3 = bufferInfo;
                            mediaExtractor2 = mediaExtractor3;
                            z = false;
                            file3 = file6;
                            if (!z) {
                                a(mediaExtractor2, bVar, bufferInfo3, j, -1L, file2, true);
                            }
                            mediaExtractor2.release();
                            if (bVar != null) {
                                try {
                                    bVar.cK(false);
                                } catch (Exception e4) {
                                    Log.e(TAG, " conver video " + e4.getMessage());
                                }
                            }
                            Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                        } catch (Exception e5) {
                            exc = e5;
                            file2 = file5;
                            file3 = file6;
                            mediaExtractor = mediaExtractor3;
                            try {
                                Log.e(TAG, " conver video " + exc.getMessage());
                                if (mediaExtractor != null) {
                                }
                                if (bVar != null) {
                                }
                                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                z = true;
                                r(true, z);
                                Log.e(TAG, "sourcePath = " + str);
                                Log.e(TAG, "cacheFile path = " + file2.getPath());
                                Log.e(TAG, "inputFile path = " + file3.getPath());
                                return file2.getAbsolutePath();
                            } catch (Throwable th5) {
                                th = th5;
                                mediaExtractor2 = mediaExtractor;
                                if (mediaExtractor2 != null) {
                                }
                                if (bVar != null) {
                                }
                                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                throw th;
                            }
                        } catch (Throwable th6) {
                            th = th6;
                            mediaExtractor2 = mediaExtractor3;
                            if (mediaExtractor2 != null) {
                            }
                            if (bVar != null) {
                            }
                            Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                            throw th;
                        }
                        r(true, z);
                        Log.e(TAG, "sourcePath = " + str);
                        Log.e(TAG, "cacheFile path = " + file2.getPath());
                        Log.e(TAG, "inputFile path = " + file3.getPath());
                        return file2.getAbsolutePath();
                    }
                    mediaExtractor2 = mediaExtractor3;
                    bufferInfo2 = bufferInfo;
                    bVar = a2;
                }
                int a4 = mediaController.a(mediaExtractor2, false);
                if (a4 >= 0) {
                    try {
                        lowerCase = Build.MANUFACTURER.toLowerCase();
                        if (Build.VERSION.SDK_INT < 18) {
                            try {
                                try {
                                    MediaCodecInfo fh = fh(MIME_TYPE);
                                    int a5 = a(fh, MIME_TYPE);
                                    if (a5 == 0) {
                                        throw new RuntimeException("no supported color format");
                                    }
                                    String name = fh.getName();
                                    if (name.contains("OMX.qcom.")) {
                                        i6 = (Build.VERSION.SDK_INT == 16 && (lowerCase.equals("lge") || lowerCase.equals("nokia"))) ? 1 : 0;
                                        c = 1;
                                    } else if (name.contains("OMX.Intel.")) {
                                        i6 = 0;
                                        c = 2;
                                    } else if (name.equals("OMX.MTK.VIDEO.ENCODER.AVC")) {
                                        i6 = 0;
                                        c = 3;
                                    } else if (name.equals("OMX.SEC.AVC.Encoder")) {
                                        i6 = 1;
                                        c = 4;
                                    } else if (name.equals("OMX.TI.DUCATI1.VIDEO.H264E")) {
                                        i6 = 0;
                                        c = 5;
                                    } else {
                                        i6 = 0;
                                        c = 0;
                                    }
                                    StringBuilder sb = new StringBuilder();
                                    i7 = i6;
                                    sb.append("codec = ");
                                    sb.append(fh.getName());
                                    sb.append(" manufacturer = ");
                                    sb.append(lowerCase);
                                    sb.append("device = ");
                                    sb.append(Build.MODEL);
                                    Log.e(TAG, sb.toString());
                                    c2 = c;
                                    i8 = a5;
                                } catch (Throwable th7) {
                                    th = th7;
                                    if (mediaExtractor2 != null) {
                                        mediaExtractor2.release();
                                    }
                                    if (bVar != null) {
                                        try {
                                            bVar.cK(false);
                                        } catch (Exception e6) {
                                            Log.e(TAG, " conver video " + e6.getMessage());
                                        }
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    throw th;
                                }
                            } catch (Exception e7) {
                                exc2 = e7;
                                i4 = a4;
                                file2 = file5;
                                bufferInfo3 = bufferInfo2;
                                aVar = null;
                                mediaCodec = null;
                                mediaCodec2 = null;
                                dVar = null;
                                file3 = file6;
                                try {
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                } catch (Exception e8) {
                                    e = e8;
                                    exc = e;
                                    mediaExtractor = mediaExtractor2;
                                    Log.e(TAG, " conver video " + exc.getMessage());
                                    if (mediaExtractor != null) {
                                        mediaExtractor.release();
                                    }
                                    if (bVar != null) {
                                        try {
                                            bVar.cK(false);
                                        } catch (Exception e9) {
                                            Log.e(TAG, " conver video " + e9.getMessage());
                                        }
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    z = true;
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                                r(true, z);
                                Log.e(TAG, "sourcePath = " + str);
                                Log.e(TAG, "cacheFile path = " + file2.getPath());
                                Log.e(TAG, "inputFile path = " + file3.getPath());
                                return file2.getAbsolutePath();
                            }
                        } else {
                            i8 = 2130708361;
                            c2 = 0;
                            i7 = 0;
                        }
                        StringBuilder sb2 = new StringBuilder();
                        file4 = file6;
                        try {
                            sb2.append("colorFormat = ");
                            sb2.append(i8);
                            Log.e(TAG, sb2.toString());
                            i9 = i18 * i17;
                            i10 = (i9 * 3) / 2;
                        } catch (Exception e10) {
                            e = e10;
                            i4 = a4;
                            file2 = file5;
                            bufferInfo3 = bufferInfo2;
                            file3 = file4;
                            exc2 = e;
                            aVar = null;
                            mediaCodec = null;
                            mediaCodec2 = null;
                            dVar = null;
                            Log.e(TAG, exc2.getMessage());
                            aVar2 = aVar;
                            i5 = i4;
                            z2 = true;
                            mediaExtractor2.unselectTrack(i5);
                            if (dVar != null) {
                            }
                            if (aVar2 != null) {
                            }
                            if (mediaCodec2 != null) {
                            }
                            if (mediaCodec != null) {
                            }
                            z = z2;
                            j = -1;
                            if (!z) {
                            }
                            mediaExtractor2.release();
                            if (bVar != null) {
                            }
                            Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                            r(true, z);
                            Log.e(TAG, "sourcePath = " + str);
                            Log.e(TAG, "cacheFile path = " + file2.getPath());
                            Log.e(TAG, "inputFile path = " + file3.getPath());
                            return file2.getAbsolutePath();
                        }
                    } catch (Exception e11) {
                        e = e11;
                        i4 = a4;
                        file2 = file5;
                        bufferInfo3 = bufferInfo2;
                        file3 = file6;
                    }
                    try {
                    } catch (Exception e12) {
                        exc2 = e12;
                        i4 = a4;
                        file2 = file5;
                        bufferInfo3 = bufferInfo2;
                        file3 = file4;
                        aVar = null;
                        mediaCodec = null;
                        mediaCodec2 = null;
                        dVar = null;
                        Log.e(TAG, exc2.getMessage());
                        aVar2 = aVar;
                        i5 = i4;
                        z2 = true;
                        mediaExtractor2.unselectTrack(i5);
                        if (dVar != null) {
                        }
                        if (aVar2 != null) {
                        }
                        if (mediaCodec2 != null) {
                        }
                        if (mediaCodec != null) {
                        }
                        z = z2;
                        j = -1;
                        if (!z) {
                        }
                        mediaExtractor2.release();
                        if (bVar != null) {
                        }
                        Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                        r(true, z);
                        Log.e(TAG, "sourcePath = " + str);
                        Log.e(TAG, "cacheFile path = " + file2.getPath());
                        Log.e(TAG, "inputFile path = " + file3.getPath());
                        return file2.getAbsolutePath();
                    }
                    if (c2 == 0) {
                        if (i17 % 16 != 0) {
                            i11 = (((16 - (i17 % 16)) + i17) - i17) * i18;
                            i10 += (i11 * 5) / 4;
                            mediaExtractor2.selectTrack(a4);
                            int i22 = i11;
                            mediaExtractor2.seekTo(0L, 0);
                            MediaFormat trackFormat = mediaExtractor2.getTrackFormat(a4);
                            MediaFormat createVideoFormat = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                            createVideoFormat.setInteger("color-format", i8);
                            if (i19 != 0) {
                                i19 = 921600;
                            }
                            createVideoFormat.setInteger("bitrate", i19);
                            createVideoFormat.setInteger("frame-rate", 25);
                            createVideoFormat.setInteger("i-frame-interval", 10);
                            if (Build.VERSION.SDK_INT < 18) {
                                createVideoFormat.setInteger("stride", i18 + 32);
                                createVideoFormat.setInteger("slice-height", i17);
                            }
                            mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                            mediaCodec.configure(createVideoFormat, (Surface) null, (MediaCrypto) null, 1);
                            if (Build.VERSION.SDK_INT < 18) {
                                try {
                                    aVar = new com.mimikko.mimikkoui.compressor.compression.a(mediaCodec.createInputSurface());
                                } catch (Exception e13) {
                                    exc2 = e13;
                                    i4 = a4;
                                    file2 = file5;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    aVar = null;
                                    mediaCodec2 = null;
                                    dVar = null;
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                                try {
                                    aVar.ZX();
                                } catch (Exception e14) {
                                    exc2 = e14;
                                    i4 = a4;
                                    file2 = file5;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    mediaCodec2 = null;
                                    dVar = null;
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                            } else {
                                aVar = null;
                            }
                            mediaCodec.start();
                            mediaCodec2 = MediaCodec.createDecoderByType(trackFormat.getString("mime"));
                            file2 = file5;
                            if (Build.VERSION.SDK_INT < 18) {
                                try {
                                    dVar = new d();
                                } catch (Exception e15) {
                                    exc2 = e15;
                                    i4 = a4;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    dVar = null;
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                            } else {
                                try {
                                    dVar = new d(i18, i17, i20);
                                } catch (Exception e16) {
                                    e = e16;
                                    i4 = a4;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    exc2 = e;
                                    dVar = null;
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                            }
                            int i23 = i10;
                            mediaCodec2.configure(trackFormat, dVar.getSurface(), (MediaCrypto) null, 0);
                            mediaCodec2.start();
                            if (Build.VERSION.SDK_INT >= 21) {
                                try {
                                    inputBuffers = mediaCodec2.getInputBuffers();
                                    outputBuffers = mediaCodec.getOutputBuffers();
                                } catch (Exception e17) {
                                    exc2 = e17;
                                    i4 = a4;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    Log.e(TAG, exc2.getMessage());
                                    aVar2 = aVar;
                                    i5 = i4;
                                    z2 = true;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                    }
                                    if (aVar2 != null) {
                                    }
                                    if (mediaCodec2 != null) {
                                    }
                                    if (mediaCodec != null) {
                                    }
                                    z = z2;
                                    j = -1;
                                    if (!z) {
                                    }
                                    mediaExtractor2.release();
                                    if (bVar != null) {
                                    }
                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                    r(true, z);
                                    Log.e(TAG, "sourcePath = " + str);
                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                    return file2.getAbsolutePath();
                                }
                                if (Build.VERSION.SDK_INT < 18) {
                                    byteBufferArr = outputBuffers;
                                    inputBuffers2 = mediaCodec.getInputBuffers();
                                    z3 = false;
                                    z4 = false;
                                    i12 = -5;
                                    while (!z3) {
                                        boolean z10 = z3;
                                        com.mimikko.mimikkoui.compressor.compression.a aVar4 = aVar;
                                        if (!z4) {
                                            try {
                                                int sampleTrackIndex = mediaExtractor2.getSampleTrackIndex();
                                                if (sampleTrackIndex == a4) {
                                                    int dequeueInputBuffer = mediaCodec2.dequeueInputBuffer(2500L);
                                                    if (dequeueInputBuffer >= 0) {
                                                        if (Build.VERSION.SDK_INT < 21) {
                                                            inputBuffer = inputBuffers[dequeueInputBuffer];
                                                        } else {
                                                            inputBuffer = mediaCodec2.getInputBuffer(dequeueInputBuffer);
                                                        }
                                                        int readSampleData = mediaExtractor2.readSampleData(inputBuffer, 0);
                                                        if (readSampleData < 0) {
                                                            mediaCodec2.queueInputBuffer(dequeueInputBuffer, 0, 0, 0L, 4);
                                                            z4 = true;
                                                        } else {
                                                            mediaCodec2.queueInputBuffer(dequeueInputBuffer, 0, readSampleData, mediaExtractor2.getSampleTime(), 0);
                                                            mediaExtractor2.advance();
                                                        }
                                                    }
                                                } else if (sampleTrackIndex == -1) {
                                                    z5 = true;
                                                    if (z5) {
                                                        i13 = i18;
                                                        int dequeueInputBuffer2 = mediaCodec2.dequeueInputBuffer(2500L);
                                                        if (dequeueInputBuffer2 >= 0) {
                                                            mediaCodec2.queueInputBuffer(dequeueInputBuffer2, 0, 0, 0L, 4);
                                                            z4 = true;
                                                        }
                                                        int i24 = i12;
                                                        z6 = true;
                                                        z7 = true;
                                                        while (true) {
                                                            if (!z6 || z7) {
                                                                boolean z11 = z6;
                                                                boolean z12 = z7;
                                                                boolean z13 = z4;
                                                                bufferInfo4 = bufferInfo2;
                                                                try {
                                                                    dequeueOutputBuffer = mediaCodec.dequeueOutputBuffer(bufferInfo4, 2500L);
                                                                    if (dequeueOutputBuffer != -1) {
                                                                        i4 = a4;
                                                                        byteBufferArr2 = inputBuffers;
                                                                        i14 = i13;
                                                                        i15 = -1;
                                                                        z12 = false;
                                                                    } else {
                                                                        if (dequeueOutputBuffer == -3) {
                                                                            try {
                                                                                if (Build.VERSION.SDK_INT < 21) {
                                                                                    byteBufferArr = mediaCodec.getOutputBuffers();
                                                                                }
                                                                            } catch (Exception e18) {
                                                                                exc2 = e18;
                                                                                i4 = a4;
                                                                                bufferInfo3 = bufferInfo4;
                                                                                file3 = file4;
                                                                                aVar = aVar4;
                                                                                Log.e(TAG, exc2.getMessage());
                                                                                aVar2 = aVar;
                                                                                i5 = i4;
                                                                                z2 = true;
                                                                                mediaExtractor2.unselectTrack(i5);
                                                                                if (dVar != null) {
                                                                                }
                                                                                if (aVar2 != null) {
                                                                                }
                                                                                if (mediaCodec2 != null) {
                                                                                }
                                                                                if (mediaCodec != null) {
                                                                                }
                                                                                z = z2;
                                                                                j = -1;
                                                                                if (!z) {
                                                                                }
                                                                                mediaExtractor2.release();
                                                                                if (bVar != null) {
                                                                                }
                                                                                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                r(true, z);
                                                                                Log.e(TAG, "sourcePath = " + str);
                                                                                Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                return file2.getAbsolutePath();
                                                                            }
                                                                        } else if (dequeueOutputBuffer == -2) {
                                                                            MediaFormat outputFormat = mediaCodec.getOutputFormat();
                                                                            if (i24 == -5) {
                                                                                i24 = bVar.a(outputFormat, false);
                                                                            }
                                                                        } else {
                                                                            if (dequeueOutputBuffer < 0) {
                                                                                throw new RuntimeException("unexpected result from encoder.dequeueOutputBuffer: " + dequeueOutputBuffer);
                                                                            }
                                                                            if (Build.VERSION.SDK_INT < 21) {
                                                                                outputBuffer = byteBufferArr[dequeueOutputBuffer];
                                                                            } else {
                                                                                outputBuffer = mediaCodec.getOutputBuffer(dequeueOutputBuffer);
                                                                            }
                                                                            if (outputBuffer == null) {
                                                                                throw new RuntimeException("encoderOutputBuffer " + dequeueOutputBuffer + " was null");
                                                                            }
                                                                            byteBufferArr2 = inputBuffers;
                                                                            if (bufferInfo4.size > 1) {
                                                                                try {
                                                                                    if ((bufferInfo4.flags & 2) == 0) {
                                                                                        if (bVar.a(i24, outputBuffer, bufferInfo4, false)) {
                                                                                            mediaController.r(false, false);
                                                                                        }
                                                                                    } else if (i24 == -5) {
                                                                                        byte[] bArr = new byte[bufferInfo4.size];
                                                                                        outputBuffer.limit(bufferInfo4.offset + bufferInfo4.size);
                                                                                        outputBuffer.position(bufferInfo4.offset);
                                                                                        outputBuffer.get(bArr);
                                                                                        byte b = 1;
                                                                                        int i25 = bufferInfo4.size - 1;
                                                                                        while (i25 >= 0 && i25 > 3) {
                                                                                            if (bArr[i25] == b && bArr[i25 - 1] == 0 && bArr[i25 - 2] == 0) {
                                                                                                int i26 = i25 - 3;
                                                                                                if (bArr[i26] == 0) {
                                                                                                    byteBuffer2 = ByteBuffer.allocate(i26);
                                                                                                    byteBuffer = ByteBuffer.allocate(bufferInfo4.size - i26);
                                                                                                    i4 = a4;
                                                                                                    byteBuffer2.put(bArr, 0, i26).position(0);
                                                                                                    byteBuffer.put(bArr, i26, bufferInfo4.size - i26).position(0);
                                                                                                    break;
                                                                                                }
                                                                                            }
                                                                                            i25--;
                                                                                            a4 = a4;
                                                                                            b = 1;
                                                                                        }
                                                                                        i4 = a4;
                                                                                        byteBuffer = null;
                                                                                        byteBuffer2 = null;
                                                                                        i14 = i13;
                                                                                        MediaFormat createVideoFormat2 = MediaFormat.createVideoFormat(MIME_TYPE, i14, i17);
                                                                                        if (byteBuffer2 != null && byteBuffer != null) {
                                                                                            createVideoFormat2.setByteBuffer("csd-0", byteBuffer2);
                                                                                            createVideoFormat2.setByteBuffer("csd-1", byteBuffer);
                                                                                        }
                                                                                        i24 = bVar.a(createVideoFormat2, false);
                                                                                        if ((bufferInfo4.flags & 4) == 0) {
                                                                                            z8 = false;
                                                                                            z10 = true;
                                                                                        } else {
                                                                                            z8 = false;
                                                                                            z10 = false;
                                                                                        }
                                                                                        mediaCodec.releaseOutputBuffer(dequeueOutputBuffer, z8);
                                                                                        i15 = -1;
                                                                                    }
                                                                                } catch (Exception e19) {
                                                                                    e = e19;
                                                                                    i4 = a4;
                                                                                    exc2 = e;
                                                                                    bufferInfo3 = bufferInfo4;
                                                                                    file3 = file4;
                                                                                    aVar = aVar4;
                                                                                    Log.e(TAG, exc2.getMessage());
                                                                                    aVar2 = aVar;
                                                                                    i5 = i4;
                                                                                    z2 = true;
                                                                                    mediaExtractor2.unselectTrack(i5);
                                                                                    if (dVar != null) {
                                                                                    }
                                                                                    if (aVar2 != null) {
                                                                                    }
                                                                                    if (mediaCodec2 != null) {
                                                                                    }
                                                                                    if (mediaCodec != null) {
                                                                                    }
                                                                                    z = z2;
                                                                                    j = -1;
                                                                                    if (!z) {
                                                                                    }
                                                                                    mediaExtractor2.release();
                                                                                    if (bVar != null) {
                                                                                    }
                                                                                    Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                    r(true, z);
                                                                                    Log.e(TAG, "sourcePath = " + str);
                                                                                    Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                    Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                    return file2.getAbsolutePath();
                                                                                }
                                                                            }
                                                                            i4 = a4;
                                                                            i14 = i13;
                                                                            if ((bufferInfo4.flags & 4) == 0) {
                                                                            }
                                                                            mediaCodec.releaseOutputBuffer(dequeueOutputBuffer, z8);
                                                                            i15 = -1;
                                                                        }
                                                                        i4 = a4;
                                                                        byteBufferArr2 = inputBuffers;
                                                                        i14 = i13;
                                                                        i15 = -1;
                                                                    }
                                                                    if (dequeueOutputBuffer == i15) {
                                                                        i13 = i14;
                                                                        bufferInfo2 = bufferInfo4;
                                                                        z6 = z11;
                                                                        z7 = z12;
                                                                        z4 = z13;
                                                                        inputBuffers = byteBufferArr2;
                                                                        a4 = i4;
                                                                        mediaController = this;
                                                                    } else {
                                                                        try {
                                                                            int dequeueOutputBuffer2 = mediaCodec2.dequeueOutputBuffer(bufferInfo4, 2500L);
                                                                            if (dequeueOutputBuffer2 == i15) {
                                                                                i16 = i14;
                                                                                bufferInfo3 = bufferInfo4;
                                                                                file3 = file4;
                                                                                aVar3 = aVar4;
                                                                            } else {
                                                                                if (dequeueOutputBuffer2 != -3) {
                                                                                    if (dequeueOutputBuffer2 == -2) {
                                                                                        try {
                                                                                            Log.e(TAG, "newFormat = " + mediaCodec2.getOutputFormat());
                                                                                        } catch (Exception e20) {
                                                                                            e = e20;
                                                                                            exc2 = e;
                                                                                            bufferInfo3 = bufferInfo4;
                                                                                            file3 = file4;
                                                                                            aVar = aVar4;
                                                                                            Log.e(TAG, exc2.getMessage());
                                                                                            aVar2 = aVar;
                                                                                            i5 = i4;
                                                                                            z2 = true;
                                                                                            mediaExtractor2.unselectTrack(i5);
                                                                                            if (dVar != null) {
                                                                                            }
                                                                                            if (aVar2 != null) {
                                                                                            }
                                                                                            if (mediaCodec2 != null) {
                                                                                            }
                                                                                            if (mediaCodec != null) {
                                                                                            }
                                                                                            z = z2;
                                                                                            j = -1;
                                                                                            if (!z) {
                                                                                            }
                                                                                            mediaExtractor2.release();
                                                                                            if (bVar != null) {
                                                                                            }
                                                                                            Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                            r(true, z);
                                                                                            Log.e(TAG, "sourcePath = " + str);
                                                                                            Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                            Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                            return file2.getAbsolutePath();
                                                                                        }
                                                                                    } else {
                                                                                        if (dequeueOutputBuffer2 < 0) {
                                                                                            throw new RuntimeException("unexpected result from decoder.dequeueOutputBuffer: " + dequeueOutputBuffer2);
                                                                                        }
                                                                                        boolean z14 = Build.VERSION.SDK_INT < 18 ? !(bufferInfo4.size == 0 && bufferInfo4.presentationTimeUs == 0) : bufferInfo4.size != 0;
                                                                                        mediaCodec2.releaseOutputBuffer(dequeueOutputBuffer2, z14);
                                                                                        if (z14) {
                                                                                            try {
                                                                                                dVar.aae();
                                                                                                z9 = false;
                                                                                            } catch (Exception e21) {
                                                                                                Log.e(TAG, e21.getMessage());
                                                                                                z9 = true;
                                                                                            }
                                                                                            if (!z9) {
                                                                                                if (Build.VERSION.SDK_INT >= 18) {
                                                                                                    try {
                                                                                                        dVar.cL(false);
                                                                                                        aVar3 = aVar4;
                                                                                                    } catch (Exception e22) {
                                                                                                        e = e22;
                                                                                                        aVar3 = aVar4;
                                                                                                    }
                                                                                                    try {
                                                                                                        aVar3.bY(bufferInfo4.presentationTimeUs * 1000);
                                                                                                        aVar3.ZY();
                                                                                                        bufferInfo3 = bufferInfo4;
                                                                                                        file3 = file4;
                                                                                                    } catch (Exception e23) {
                                                                                                        e = e23;
                                                                                                        exc2 = e;
                                                                                                        aVar = aVar3;
                                                                                                        bufferInfo3 = bufferInfo4;
                                                                                                        file3 = file4;
                                                                                                        Log.e(TAG, exc2.getMessage());
                                                                                                        aVar2 = aVar;
                                                                                                        i5 = i4;
                                                                                                        z2 = true;
                                                                                                        mediaExtractor2.unselectTrack(i5);
                                                                                                        if (dVar != null) {
                                                                                                        }
                                                                                                        if (aVar2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec != null) {
                                                                                                        }
                                                                                                        z = z2;
                                                                                                        j = -1;
                                                                                                        if (!z) {
                                                                                                        }
                                                                                                        mediaExtractor2.release();
                                                                                                        if (bVar != null) {
                                                                                                        }
                                                                                                        Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                                        r(true, z);
                                                                                                        Log.e(TAG, "sourcePath = " + str);
                                                                                                        Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                                        Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                                        return file2.getAbsolutePath();
                                                                                                    }
                                                                                                } else {
                                                                                                    aVar3 = aVar4;
                                                                                                    try {
                                                                                                        int dequeueInputBuffer3 = mediaCodec.dequeueInputBuffer(2500L);
                                                                                                        if (dequeueInputBuffer3 >= 0) {
                                                                                                            dVar.cL(true);
                                                                                                            ByteBuffer aaf = dVar.aaf();
                                                                                                            ByteBuffer byteBuffer3 = inputBuffers2[dequeueInputBuffer3];
                                                                                                            byteBuffer3.clear();
                                                                                                            bufferInfo3 = bufferInfo4;
                                                                                                            file3 = file4;
                                                                                                            convertVideoFrame(aaf, byteBuffer3, i8, i14, i17, i22, i7);
                                                                                                            mediaCodec.queueInputBuffer(dequeueInputBuffer3, 0, i23, bufferInfo3.presentationTimeUs, 0);
                                                                                                        } else {
                                                                                                            bufferInfo3 = bufferInfo4;
                                                                                                            file3 = file4;
                                                                                                            Log.e(TAG, "input buffer not available");
                                                                                                        }
                                                                                                    } catch (Exception e24) {
                                                                                                        e = e24;
                                                                                                        bufferInfo3 = bufferInfo4;
                                                                                                        file3 = file4;
                                                                                                        exc2 = e;
                                                                                                        aVar = aVar3;
                                                                                                        Log.e(TAG, exc2.getMessage());
                                                                                                        aVar2 = aVar;
                                                                                                        i5 = i4;
                                                                                                        z2 = true;
                                                                                                        mediaExtractor2.unselectTrack(i5);
                                                                                                        if (dVar != null) {
                                                                                                        }
                                                                                                        if (aVar2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec != null) {
                                                                                                        }
                                                                                                        z = z2;
                                                                                                        j = -1;
                                                                                                        if (!z) {
                                                                                                        }
                                                                                                        mediaExtractor2.release();
                                                                                                        if (bVar != null) {
                                                                                                        }
                                                                                                        Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                                        r(true, z);
                                                                                                        Log.e(TAG, "sourcePath = " + str);
                                                                                                        Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                                        Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                                        return file2.getAbsolutePath();
                                                                                                    }
                                                                                                }
                                                                                                if ((bufferInfo3.flags & 4) == 0) {
                                                                                                    try {
                                                                                                        Log.e(TAG, "decoder stream end");
                                                                                                        if (Build.VERSION.SDK_INT >= 18) {
                                                                                                            mediaCodec.signalEndOfInputStream();
                                                                                                            i16 = i14;
                                                                                                        } else {
                                                                                                            i16 = i14;
                                                                                                            int dequeueInputBuffer4 = mediaCodec.dequeueInputBuffer(2500L);
                                                                                                            if (dequeueInputBuffer4 >= 0) {
                                                                                                                mediaCodec.queueInputBuffer(dequeueInputBuffer4, 0, 1, bufferInfo3.presentationTimeUs, 4);
                                                                                                            }
                                                                                                        }
                                                                                                    } catch (Exception e25) {
                                                                                                        e = e25;
                                                                                                        exc2 = e;
                                                                                                        aVar = aVar3;
                                                                                                        Log.e(TAG, exc2.getMessage());
                                                                                                        aVar2 = aVar;
                                                                                                        i5 = i4;
                                                                                                        z2 = true;
                                                                                                        mediaExtractor2.unselectTrack(i5);
                                                                                                        if (dVar != null) {
                                                                                                        }
                                                                                                        if (aVar2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec2 != null) {
                                                                                                        }
                                                                                                        if (mediaCodec != null) {
                                                                                                        }
                                                                                                        z = z2;
                                                                                                        j = -1;
                                                                                                        if (!z) {
                                                                                                        }
                                                                                                        mediaExtractor2.release();
                                                                                                        if (bVar != null) {
                                                                                                        }
                                                                                                        Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                                                        r(true, z);
                                                                                                        Log.e(TAG, "sourcePath = " + str);
                                                                                                        Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                                                        Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                                                        return file2.getAbsolutePath();
                                                                                                    }
                                                                                                } else {
                                                                                                    i16 = i14;
                                                                                                    z6 = z11;
                                                                                                    aVar4 = aVar3;
                                                                                                    file4 = file3;
                                                                                                    z7 = z12;
                                                                                                    z4 = z13;
                                                                                                    a4 = i4;
                                                                                                    i13 = i16;
                                                                                                    mediaController = this;
                                                                                                    bufferInfo2 = bufferInfo3;
                                                                                                    inputBuffers = byteBufferArr2;
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                        bufferInfo3 = bufferInfo4;
                                                                                        file3 = file4;
                                                                                        aVar3 = aVar4;
                                                                                        if ((bufferInfo3.flags & 4) == 0) {
                                                                                        }
                                                                                    }
                                                                                }
                                                                                i16 = i14;
                                                                                bufferInfo3 = bufferInfo4;
                                                                                file3 = file4;
                                                                                aVar3 = aVar4;
                                                                                z6 = z11;
                                                                                aVar4 = aVar3;
                                                                                file4 = file3;
                                                                                z7 = z12;
                                                                                z4 = z13;
                                                                                a4 = i4;
                                                                                i13 = i16;
                                                                                mediaController = this;
                                                                                bufferInfo2 = bufferInfo3;
                                                                                inputBuffers = byteBufferArr2;
                                                                            }
                                                                            z6 = false;
                                                                            aVar4 = aVar3;
                                                                            file4 = file3;
                                                                            z7 = z12;
                                                                            z4 = z13;
                                                                            a4 = i4;
                                                                            i13 = i16;
                                                                            mediaController = this;
                                                                            bufferInfo2 = bufferInfo3;
                                                                            inputBuffers = byteBufferArr2;
                                                                        } catch (Exception e26) {
                                                                            e = e26;
                                                                            bufferInfo3 = bufferInfo4;
                                                                            file3 = file4;
                                                                            aVar3 = aVar4;
                                                                            exc2 = e;
                                                                            aVar = aVar3;
                                                                            Log.e(TAG, exc2.getMessage());
                                                                            aVar2 = aVar;
                                                                            i5 = i4;
                                                                            z2 = true;
                                                                            mediaExtractor2.unselectTrack(i5);
                                                                            if (dVar != null) {
                                                                            }
                                                                            if (aVar2 != null) {
                                                                            }
                                                                            if (mediaCodec2 != null) {
                                                                            }
                                                                            if (mediaCodec != null) {
                                                                            }
                                                                            z = z2;
                                                                            j = -1;
                                                                            if (!z) {
                                                                            }
                                                                            mediaExtractor2.release();
                                                                            if (bVar != null) {
                                                                            }
                                                                            Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                                            r(true, z);
                                                                            Log.e(TAG, "sourcePath = " + str);
                                                                            Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                                            Log.e(TAG, "inputFile path = " + file3.getPath());
                                                                            return file2.getAbsolutePath();
                                                                        }
                                                                    }
                                                                } catch (Exception e27) {
                                                                    e = e27;
                                                                    i4 = a4;
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                z5 = false;
                                                if (z5) {
                                                }
                                            } catch (Exception e28) {
                                                exc2 = e28;
                                                i4 = a4;
                                                bufferInfo3 = bufferInfo2;
                                                file3 = file4;
                                                aVar = aVar4;
                                                Log.e(TAG, exc2.getMessage());
                                                aVar2 = aVar;
                                                i5 = i4;
                                                z2 = true;
                                                mediaExtractor2.unselectTrack(i5);
                                                if (dVar != null) {
                                                }
                                                if (aVar2 != null) {
                                                }
                                                if (mediaCodec2 != null) {
                                                }
                                                if (mediaCodec != null) {
                                                }
                                                z = z2;
                                                j = -1;
                                                if (!z) {
                                                }
                                                mediaExtractor2.release();
                                                if (bVar != null) {
                                                }
                                                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                                                r(true, z);
                                                Log.e(TAG, "sourcePath = " + str);
                                                Log.e(TAG, "cacheFile path = " + file2.getPath());
                                                Log.e(TAG, "inputFile path = " + file3.getPath());
                                                return file2.getAbsolutePath();
                                            }
                                        }
                                        i13 = i18;
                                        int i242 = i12;
                                        z6 = true;
                                        z7 = true;
                                        while (true) {
                                            if (!z6) {
                                            }
                                            boolean z112 = z6;
                                            boolean z122 = z7;
                                            boolean z132 = z4;
                                            bufferInfo4 = bufferInfo2;
                                            dequeueOutputBuffer = mediaCodec.dequeueOutputBuffer(bufferInfo4, 2500L);
                                            if (dequeueOutputBuffer != -1) {
                                            }
                                            if (dequeueOutputBuffer == i15) {
                                            }
                                        }
                                    }
                                    aVar2 = aVar;
                                    bufferInfo3 = bufferInfo2;
                                    file3 = file4;
                                    i5 = a4;
                                    z2 = false;
                                    mediaExtractor2.unselectTrack(i5);
                                    if (dVar != null) {
                                        dVar.release();
                                    }
                                    if (aVar2 != null) {
                                        aVar2.release();
                                    }
                                    if (mediaCodec2 != null) {
                                        mediaCodec2.stop();
                                        mediaCodec2.release();
                                    }
                                    if (mediaCodec != null) {
                                        mediaCodec.stop();
                                        mediaCodec.release();
                                    }
                                } else {
                                    byteBufferArr = outputBuffers;
                                    z3 = false;
                                    z4 = false;
                                    i12 = -5;
                                }
                            } else {
                                z3 = false;
                                z4 = false;
                                inputBuffers = null;
                                i12 = -5;
                                byteBufferArr = null;
                            }
                            inputBuffers2 = null;
                            while (!z3) {
                            }
                            aVar2 = aVar;
                            bufferInfo3 = bufferInfo2;
                            file3 = file4;
                            i5 = a4;
                            z2 = false;
                            mediaExtractor2.unselectTrack(i5);
                            if (dVar != null) {
                            }
                            if (aVar2 != null) {
                            }
                            if (mediaCodec2 != null) {
                            }
                            if (mediaCodec != null) {
                            }
                        }
                        i11 = 0;
                        mediaExtractor2.selectTrack(a4);
                        int i222 = i11;
                        mediaExtractor2.seekTo(0L, 0);
                        MediaFormat trackFormat2 = mediaExtractor2.getTrackFormat(a4);
                        MediaFormat createVideoFormat3 = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                        createVideoFormat3.setInteger("color-format", i8);
                        if (i19 != 0) {
                        }
                        createVideoFormat3.setInteger("bitrate", i19);
                        createVideoFormat3.setInteger("frame-rate", 25);
                        createVideoFormat3.setInteger("i-frame-interval", 10);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                        mediaCodec.configure(createVideoFormat3, (Surface) null, (MediaCrypto) null, 1);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec.start();
                        mediaCodec2 = MediaCodec.createDecoderByType(trackFormat2.getString("mime"));
                        file2 = file5;
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        int i232 = i10;
                        mediaCodec2.configure(trackFormat2, dVar.getSurface(), (MediaCrypto) null, 0);
                        mediaCodec2.start();
                        if (Build.VERSION.SDK_INT >= 21) {
                        }
                        inputBuffers2 = null;
                        while (!z3) {
                        }
                        aVar2 = aVar;
                        bufferInfo3 = bufferInfo2;
                        file3 = file4;
                        i5 = a4;
                        z2 = false;
                        mediaExtractor2.unselectTrack(i5);
                        if (dVar != null) {
                        }
                        if (aVar2 != null) {
                        }
                        if (mediaCodec2 != null) {
                        }
                        if (mediaCodec != null) {
                        }
                    } else if (c2 == 1) {
                        if (!lowerCase.toLowerCase().equals("lge")) {
                            i11 = ((i9 + 2047) & (-2048)) - i9;
                            i10 += i11;
                            mediaExtractor2.selectTrack(a4);
                            int i2222 = i11;
                            mediaExtractor2.seekTo(0L, 0);
                            MediaFormat trackFormat22 = mediaExtractor2.getTrackFormat(a4);
                            MediaFormat createVideoFormat32 = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                            createVideoFormat32.setInteger("color-format", i8);
                            if (i19 != 0) {
                            }
                            createVideoFormat32.setInteger("bitrate", i19);
                            createVideoFormat32.setInteger("frame-rate", 25);
                            createVideoFormat32.setInteger("i-frame-interval", 10);
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                            mediaCodec.configure(createVideoFormat32, (Surface) null, (MediaCrypto) null, 1);
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            mediaCodec.start();
                            mediaCodec2 = MediaCodec.createDecoderByType(trackFormat22.getString("mime"));
                            file2 = file5;
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            int i2322 = i10;
                            mediaCodec2.configure(trackFormat22, dVar.getSurface(), (MediaCrypto) null, 0);
                            mediaCodec2.start();
                            if (Build.VERSION.SDK_INT >= 21) {
                            }
                            inputBuffers2 = null;
                            while (!z3) {
                            }
                            aVar2 = aVar;
                            bufferInfo3 = bufferInfo2;
                            file3 = file4;
                            i5 = a4;
                            z2 = false;
                            mediaExtractor2.unselectTrack(i5);
                            if (dVar != null) {
                            }
                            if (aVar2 != null) {
                            }
                            if (mediaCodec2 != null) {
                            }
                            if (mediaCodec != null) {
                            }
                        }
                        i11 = 0;
                        mediaExtractor2.selectTrack(a4);
                        int i22222 = i11;
                        mediaExtractor2.seekTo(0L, 0);
                        MediaFormat trackFormat222 = mediaExtractor2.getTrackFormat(a4);
                        MediaFormat createVideoFormat322 = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                        createVideoFormat322.setInteger("color-format", i8);
                        if (i19 != 0) {
                        }
                        createVideoFormat322.setInteger("bitrate", i19);
                        createVideoFormat322.setInteger("frame-rate", 25);
                        createVideoFormat322.setInteger("i-frame-interval", 10);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                        mediaCodec.configure(createVideoFormat322, (Surface) null, (MediaCrypto) null, 1);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec.start();
                        mediaCodec2 = MediaCodec.createDecoderByType(trackFormat222.getString("mime"));
                        file2 = file5;
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        int i23222 = i10;
                        mediaCodec2.configure(trackFormat222, dVar.getSurface(), (MediaCrypto) null, 0);
                        mediaCodec2.start();
                        if (Build.VERSION.SDK_INT >= 21) {
                        }
                        inputBuffers2 = null;
                        while (!z3) {
                        }
                        aVar2 = aVar;
                        bufferInfo3 = bufferInfo2;
                        file3 = file4;
                        i5 = a4;
                        z2 = false;
                        mediaExtractor2.unselectTrack(i5);
                        if (dVar != null) {
                        }
                        if (aVar2 != null) {
                        }
                        if (mediaCodec2 != null) {
                        }
                        if (mediaCodec != null) {
                        }
                    } else {
                        if (c2 != 5 && c2 == 3 && lowerCase.equals("baidu")) {
                            i11 = (((16 - (i17 % 16)) + i17) - i17) * i18;
                            i10 += (i11 * 5) / 4;
                            mediaExtractor2.selectTrack(a4);
                            int i222222 = i11;
                            mediaExtractor2.seekTo(0L, 0);
                            MediaFormat trackFormat2222 = mediaExtractor2.getTrackFormat(a4);
                            MediaFormat createVideoFormat3222 = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                            createVideoFormat3222.setInteger("color-format", i8);
                            if (i19 != 0) {
                            }
                            createVideoFormat3222.setInteger("bitrate", i19);
                            createVideoFormat3222.setInteger("frame-rate", 25);
                            createVideoFormat3222.setInteger("i-frame-interval", 10);
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                            mediaCodec.configure(createVideoFormat3222, (Surface) null, (MediaCrypto) null, 1);
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            mediaCodec.start();
                            mediaCodec2 = MediaCodec.createDecoderByType(trackFormat2222.getString("mime"));
                            file2 = file5;
                            if (Build.VERSION.SDK_INT < 18) {
                            }
                            int i232222 = i10;
                            mediaCodec2.configure(trackFormat2222, dVar.getSurface(), (MediaCrypto) null, 0);
                            mediaCodec2.start();
                            if (Build.VERSION.SDK_INT >= 21) {
                            }
                            inputBuffers2 = null;
                            while (!z3) {
                            }
                            aVar2 = aVar;
                            bufferInfo3 = bufferInfo2;
                            file3 = file4;
                            i5 = a4;
                            z2 = false;
                            mediaExtractor2.unselectTrack(i5);
                            if (dVar != null) {
                            }
                            if (aVar2 != null) {
                            }
                            if (mediaCodec2 != null) {
                            }
                            if (mediaCodec != null) {
                            }
                        }
                        i11 = 0;
                        mediaExtractor2.selectTrack(a4);
                        int i2222222 = i11;
                        mediaExtractor2.seekTo(0L, 0);
                        MediaFormat trackFormat22222 = mediaExtractor2.getTrackFormat(a4);
                        MediaFormat createVideoFormat32222 = MediaFormat.createVideoFormat(MIME_TYPE, i18, i17);
                        createVideoFormat32222.setInteger("color-format", i8);
                        if (i19 != 0) {
                        }
                        createVideoFormat32222.setInteger("bitrate", i19);
                        createVideoFormat32222.setInteger("frame-rate", 25);
                        createVideoFormat32222.setInteger("i-frame-interval", 10);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec = MediaCodec.createEncoderByType(MIME_TYPE);
                        mediaCodec.configure(createVideoFormat32222, (Surface) null, (MediaCrypto) null, 1);
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        mediaCodec.start();
                        mediaCodec2 = MediaCodec.createDecoderByType(trackFormat22222.getString("mime"));
                        file2 = file5;
                        if (Build.VERSION.SDK_INT < 18) {
                        }
                        int i2322222 = i10;
                        mediaCodec2.configure(trackFormat22222, dVar.getSurface(), (MediaCrypto) null, 0);
                        mediaCodec2.start();
                        if (Build.VERSION.SDK_INT >= 21) {
                        }
                        inputBuffers2 = null;
                        while (!z3) {
                        }
                        aVar2 = aVar;
                        bufferInfo3 = bufferInfo2;
                        file3 = file4;
                        i5 = a4;
                        z2 = false;
                        mediaExtractor2.unselectTrack(i5);
                        if (dVar != null) {
                        }
                        if (aVar2 != null) {
                        }
                        if (mediaCodec2 != null) {
                        }
                        if (mediaCodec != null) {
                        }
                    }
                } else {
                    file2 = file5;
                    bufferInfo3 = bufferInfo2;
                    file3 = file6;
                    z2 = false;
                }
                z = z2;
                j = -1;
                if (!z) {
                }
                mediaExtractor2.release();
                if (bVar != null) {
                }
                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                r(true, z);
                Log.e(TAG, "sourcePath = " + str);
                Log.e(TAG, "cacheFile path = " + file2.getPath());
                Log.e(TAG, "inputFile path = " + file3.getPath());
                return file2.getAbsolutePath();
            } catch (Throwable th8) {
                th = th8;
                th = th;
                if (mediaExtractor2 != null) {
                }
                if (bVar != null) {
                }
                Log.e(TAG, "time = " + (System.currentTimeMillis() - currentTimeMillis));
                throw th;
            }
        }
        mediaController.r(true, true);
        return null;
    }
}

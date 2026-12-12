package com.tencent.bugly.proguard;

import android.content.Context;
import android.text.TextUtils;
import com.tencent.bugly.beta.tinker.TinkerManager;
import com.tencent.bugly.beta.upgrade.BetaGrayStrategy;
import java.io.File;
import java.util.Iterator;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class r {
    public static synchronized void a(Context context) {
        String str;
        File[] listFiles;
        String a;
        synchronized (r.class) {
            final com.tencent.bugly.beta.global.e eVar = com.tencent.bugly.beta.global.e.E;
            String absolutePath = context.getDir(TinkerManager.PATCH_DIR, 0).getAbsolutePath();
            String absolutePath2 = context.getDir("tmpPatch", 32768).getAbsolutePath();
            eVar.G = new File(absolutePath, TinkerManager.PATCH_NAME);
            if (TextUtils.isEmpty(com.tencent.bugly.beta.global.a.b("PatchFile", ""))) {
                com.tencent.bugly.beta.global.a.a("PatchFile", eVar.G.getAbsolutePath());
            }
            eVar.H = new File(absolutePath2, "tmpPatch.apk");
            if (eVar.G != null && TextUtils.isEmpty(com.tencent.bugly.beta.global.a.b("PatchFile", ""))) {
                com.tencent.bugly.beta.global.a.a("PatchFile", eVar.G.getAbsolutePath());
            }
            eVar.I = context.getDir("tmpPatch", 0);
            if (eVar.I != null && TextUtils.isEmpty(com.tencent.bugly.beta.global.a.b("PatchTmpDir", ""))) {
                com.tencent.bugly.beta.global.a.a("PatchTmpDir", eVar.G.getAbsolutePath());
            }
            BetaGrayStrategy betaGrayStrategy = (BetaGrayStrategy) com.tencent.bugly.beta.global.a.a("st.bch", BetaGrayStrategy.CREATOR);
            if (betaGrayStrategy != null && betaGrayStrategy.a != null && betaGrayStrategy.a.p == 3) {
                if (betaGrayStrategy.a.l != null) {
                    eVar.M = betaGrayStrategy.a.l.get("H2");
                    if (!TextUtils.isEmpty(eVar.M)) {
                        ap.b("G15", eVar.M);
                    }
                }
                eVar.N = com.tencent.bugly.beta.global.a.b("PatchResult", false);
                eVar.O = Integer.valueOf(com.tencent.bugly.beta.global.a.b("PATCH_MAX_TIMES", "0")).intValue();
                if (!eVar.N) {
                    an.a("[patch] inject failure", new Object[0]);
                    if (!com.tencent.bugly.beta.global.a.b("UPLOAD_PATCH_RESULT", false)) {
                        com.tencent.bugly.beta.global.a.a("UPLOAD_PATCH_RESULT", true);
                        if (p.a.a(new w("active", System.currentTimeMillis(), (byte) 1, 0L, null, betaGrayStrategy.a.m, betaGrayStrategy.a.p, null))) {
                            an.a("save patch failed event success!", new Object[0]);
                        } else {
                            an.e("save patch failed event failed!", new Object[0]);
                        }
                        if (com.tencent.bugly.beta.global.e.E.G != null && com.tencent.bugly.beta.global.e.E.G.exists() && com.tencent.bugly.beta.global.e.E.G.delete()) {
                            an.a("[patch] delete patch.apk success", new Object[0]);
                        }
                    }
                } else {
                    an.a("[patch] inject success", new Object[0]);
                    if (!com.tencent.bugly.beta.global.a.b("UPLOAD_PATCH_RESULT", false)) {
                        com.tencent.bugly.beta.global.a.a("UPLOAD_PATCH_RESULT", true);
                        if (p.a.a(new w("active", System.currentTimeMillis(), (byte) 0, 0L, null, betaGrayStrategy.a.m, betaGrayStrategy.a.p, null))) {
                            an.a("save patch success event success!", new Object[0]);
                        } else {
                            an.e("save patch success event failed!", new Object[0]);
                        }
                    }
                }
            } else {
                if (TinkerManager.getInstance().getPatchDirectory(eVar.s) != null && !TinkerManager.getInstance().getPatchDirectory(eVar.s).exists()) {
                    com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", false);
                }
                if (com.tencent.bugly.beta.global.a.b("IS_PATCH_ROLL_BACK", false)) {
                    TinkerManager.getInstance().onPatchRollback(false);
                }
            }
            File file = com.tencent.bugly.beta.global.e.E.H;
            if (file != null && file.exists() && file.delete()) {
                an.a("[patch] delete tmpPatch.apk success", new Object[0]);
            }
            File file2 = com.tencent.bugly.beta.global.e.E.G;
            if (file2 != null && file2.exists() && (a = ap.a(file2, "SHA")) != null) {
                com.tencent.bugly.beta.global.e.E.L = a;
            }
            if (TinkerManager.isTinkerManagerInstalled()) {
                if (TextUtils.isEmpty(eVar.J)) {
                    eVar.J = TinkerManager.getTinkerId();
                }
                an.a("TINKER_ID:" + eVar.J, new Object[0]);
                eVar.K = TinkerManager.getNewTinkerId();
                an.a("NEW_TINKER_ID:" + eVar.K, new Object[0]);
                TinkerManager.getInstance().setTinkerListener(new TinkerManager.TinkerListener() { // from class: com.tencent.bugly.proguard.r.1
                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onDownloadSuccess(String str2) {
                        if (com.tencent.bugly.beta.global.e.this.W != null) {
                            com.tencent.bugly.beta.global.e.this.W.onDownloadSuccess(str2);
                        }
                    }

                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onDownloadFailure(String str2) {
                        if (com.tencent.bugly.beta.global.e.this.W != null) {
                            com.tencent.bugly.beta.global.e.this.W.onDownloadFailure(str2);
                        }
                    }

                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onPatchStart() {
                        com.tencent.bugly.beta.global.e.this.ac = true;
                        com.tencent.bugly.beta.global.a.a("IS_PATCHING", true);
                    }

                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onApplySuccess(String str2) {
                        com.tencent.bugly.beta.global.e.this.ac = false;
                        com.tencent.bugly.beta.global.e.this.N = true;
                        com.tencent.bugly.beta.global.a.a("IS_PATCHING", false);
                        com.tencent.bugly.beta.global.a.a("PatchResult", true);
                        an.a("Tinker patch success, result: " + str2, new Object[0]);
                        if (com.tencent.bugly.beta.global.e.this.X) {
                            com.tencent.bugly.beta.ui.g.a(new com.tencent.bugly.beta.ui.e(), true);
                        }
                        if (com.tencent.bugly.beta.global.e.this.W != null) {
                            com.tencent.bugly.beta.global.e.this.W.onApplySuccess(str2);
                        }
                    }

                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onApplyFailure(String str2) {
                        com.tencent.bugly.beta.global.e.this.N = false;
                        com.tencent.bugly.beta.global.a.a("PatchResult", false);
                        com.tencent.bugly.beta.global.a.a("IS_PATCHING", false);
                        an.a("Tinker patch failure, result: " + str2, new Object[0]);
                        if (com.tencent.bugly.beta.global.e.this.W != null) {
                            com.tencent.bugly.beta.global.e.this.W.onApplyFailure(str2);
                        }
                    }

                    @Override // com.tencent.bugly.beta.tinker.TinkerManager.TinkerListener
                    public void onPatchRollback() {
                        an.a("patch rollback callback.", new Object[0]);
                        if (com.tencent.bugly.beta.global.e.this.W != null) {
                            com.tencent.bugly.beta.global.e.this.W.onPatchRollback();
                        }
                        if (TinkerManager.getInstance().getPatchDirectory(com.tencent.bugly.beta.global.e.this.s) == null || TinkerManager.getInstance().getPatchDirectory(com.tencent.bugly.beta.global.e.this.s).exists()) {
                            return;
                        }
                        com.tencent.bugly.beta.global.a.a("IS_PATCH_ROLL_BACK", false);
                    }
                });
            }
            if (TextUtils.isEmpty(com.tencent.bugly.beta.global.a.b("BaseArchName", "")) && (str = eVar.s.getApplicationInfo().nativeLibraryDir) != null && (listFiles = new File(str).listFiles()) != null && listFiles.length > 0) {
                boolean z = false;
                for (File file3 : listFiles) {
                    if (file3.getName().endsWith(".so")) {
                        String replace = file3.getName().replace(".so", "");
                        if (replace.startsWith("lib")) {
                            replace = replace.substring(replace.indexOf("lib") + 3);
                        }
                        an.a("libName:" + replace, new Object[0]);
                        String absolutePath3 = file3.getAbsolutePath();
                        an.a("soFilePath:" + absolutePath3, new Object[0]);
                        Iterator<String> it = eVar.aa.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (replace.equals(it.next())) {
                                    z = true;
                                    break;
                                }
                            } else {
                                break;
                            }
                        }
                        if (!z) {
                            String b = com.tencent.bugly.beta.global.a.b(absolutePath3);
                            an.a("archName:" + b, new Object[0]);
                            if (b != null && b.equals("armeabi-v5te")) {
                                b = "armeabi";
                            }
                            com.tencent.bugly.beta.global.a.a(replace, b);
                            if (TextUtils.isEmpty(com.tencent.bugly.beta.global.a.b("BaseArchName", ""))) {
                                com.tencent.bugly.beta.global.a.a("BaseArchName", b);
                            }
                            z = false;
                        }
                    }
                }
            }
        }
    }
}

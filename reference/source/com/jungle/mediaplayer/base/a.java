package com.jungle.mediaplayer.base;

import android.content.Context;
import android.media.AudioManager;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: AudioFocusPlayerListener.java */
/* loaded from: classes.dex */
public class a implements c {
    protected List<c> bqA = new ArrayList();
    private AudioManager.OnAudioFocusChangeListener bqB = new AudioManager.OnAudioFocusChangeListener() { // from class: com.jungle.mediaplayer.base.a.1
        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public void onAudioFocusChange(int i) {
            if (i != -2 && i == -1) {
                a.this.bqz.PL();
                a.this.PF();
            }
        }
    };
    protected InterfaceC0031a bqz;
    protected Context mContext;

    /* compiled from: AudioFocusPlayerListener.java */
    /* renamed from: com.jungle.mediaplayer.base.a$a, reason: collision with other inner class name */
    public interface InterfaceC0031a {
        void PL();
    }

    public a(Context context, InterfaceC0031a interfaceC0031a) {
        this.mContext = context;
        this.bqz = interfaceC0031a;
    }

    public void a(c cVar) {
        if (cVar != null) {
            this.bqA.add(cVar);
        }
    }

    public void destroy() {
        PF();
    }

    private void PE() {
        ((AudioManager) this.mContext.getSystemService("audio")).requestAudioFocus(this.bqB, 3, 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void PF() {
        ((AudioManager) this.mContext.getSystemService("audio")).abandonAudioFocus(this.bqB);
    }

    @Override // com.jungle.mediaplayer.base.c
    public void onLoading() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().onLoading();
        }
    }

    @Override // com.jungle.mediaplayer.base.c
    public void xw() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().xw();
        }
        PF();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void PG() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().PG();
        }
    }

    @Override // com.jungle.mediaplayer.base.c
    public void a(int i, boolean z, String str) {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().a(i, z, str);
        }
        PF();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void PH() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().PH();
        }
        PE();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void PI() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().PI();
        }
        PF();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void PJ() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().PJ();
        }
    }

    @Override // com.jungle.mediaplayer.base.c
    public void PK() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().PK();
        }
    }

    @Override // com.jungle.mediaplayer.base.c
    public void onResumed() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().onResumed();
        }
        PE();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void onPaused() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().onPaused();
        }
        PF();
    }

    @Override // com.jungle.mediaplayer.base.c
    public void onStopped() {
        Iterator<c> it = this.bqA.iterator();
        while (it.hasNext()) {
            it.next().onStopped();
        }
        PF();
    }
}

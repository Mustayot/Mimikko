package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.media.MediaCodec;
import android.media.MediaFormat;
import def.ahe;
import java.io.File;
import java.util.ArrayList;

/* compiled from: Mp4Movie.java */
@TargetApi(16)
/* loaded from: classes.dex */
public class c {
    private File ayL;
    private int height;
    private int width;
    private ahe aLu = ahe.boY;
    private ArrayList<g> bSL = new ArrayList<>();

    public ahe CK() {
        return this.aLu;
    }

    public int getWidth() {
        return this.width;
    }

    public int getHeight() {
        return this.height;
    }

    public void Q(File file) {
        this.ayL = file;
    }

    public void setRotation(int i) {
        if (i == 0) {
            this.aLu = ahe.boY;
            return;
        }
        if (i == 90) {
            this.aLu = ahe.boZ;
        } else if (i == 180) {
            this.aLu = ahe.bpa;
        } else if (i == 270) {
            this.aLu = ahe.bpb;
        }
    }

    public void setSize(int i, int i2) {
        this.width = i;
        this.height = i2;
    }

    public ArrayList<g> aac() {
        return this.bSL;
    }

    public File aad() {
        return this.ayL;
    }

    public void a(int i, long j, MediaCodec.BufferInfo bufferInfo) throws Exception {
        if (i < 0 || i >= this.bSL.size()) {
            return;
        }
        this.bSL.get(i).a(j, bufferInfo);
    }

    public int a(MediaFormat mediaFormat, boolean z) throws Exception {
        this.bSL.add(new g(this.bSL.size(), mediaFormat, z));
        return this.bSL.size() - 1;
    }
}

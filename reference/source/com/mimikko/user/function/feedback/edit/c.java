package com.mimikko.user.function.feedback.edit;

import com.chad.library.adapter.base.entity.MultiItemEntity;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;

/* compiled from: FeedbackFileItem.java */
/* loaded from: classes2.dex */
public class c implements MultiItemEntity {
    public static final int afr = 1;
    public static final int doz = 2;
    private AlbumFile doA;
    private boolean doB;
    private boolean doC;
    private boolean doD;
    private boolean doE;
    private String doF;
    private String doG;
    private boolean doH;
    private int ze;

    public c(int i) {
        this(i, null, false, false);
    }

    public c(int i, AlbumFile albumFile) {
        this(i, albumFile, false, false);
    }

    public c(int i, AlbumFile albumFile, boolean z, boolean z2) {
        this.ze = i;
        this.doA = albumFile;
        this.doB = z;
        this.doC = z2;
        this.doD = false;
        this.doE = false;
        this.doH = false;
        this.doF = "";
        this.doG = "";
    }

    public AlbumFile aAf() {
        return this.doA;
    }

    public void g(AlbumFile albumFile) {
        this.doA = albumFile;
    }

    public void lG(int i) {
        this.ze = i;
    }

    @Override // com.chad.library.adapter.base.entity.MultiItemEntity
    public int getItemType() {
        return this.ze;
    }

    public boolean isDelete() {
        return this.doB;
    }

    public void fo(boolean z) {
        this.doB = z;
    }

    public boolean aAg() {
        return this.doC;
    }

    public void fp(boolean z) {
        this.doC = z;
    }

    public boolean aAh() {
        return this.doD;
    }

    public void fq(boolean z) {
        this.doD = z;
    }

    public boolean aAi() {
        return this.doE;
    }

    public void fr(boolean z) {
        this.doE = z;
    }

    public String aAj() {
        return this.doF;
    }

    public void kG(String str) {
        this.doF = str;
    }

    public String aAk() {
        return this.doG;
    }

    public void kH(String str) {
        this.doG = str;
    }

    public boolean aAl() {
        return this.doH;
    }

    public void fs(boolean z) {
        this.doH = z;
    }
}

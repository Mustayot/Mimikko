package com.mimikko.mimikkoui.photo_process.album.ui;

import android.content.Context;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.design.R;
import android.support.design.widget.BottomSheetBehavior;
import android.support.design.widget.BottomSheetDialog;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.Window;
import com.mimikko.mimikkoui.photo_process.album.AlbumFolder;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import def.bbg;
import def.bcf;
import def.bcs;
import java.util.List;

/* compiled from: AlbumFolderDialog.java */
/* loaded from: classes2.dex */
public class a extends BottomSheetDialog {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private bcs cFw;
    private List<AlbumFolder> cFx;
    private BottomSheetBehavior cFy;
    private bcf cFz;
    private int mCurrentPosition;

    public a(@NonNull Context context, Widget widget, @Nullable List<AlbumFolder> list, @Nullable bcf bcfVar) {
        super(context, bbg.o.album_DialogStyle_Folder);
        this.mCurrentPosition = 0;
        setContentView(bbg.k.album_dialog_floder);
        bF(widget.getStatusBarColor(), widget.getNavigationBarColor());
        aqP();
        this.cFx = list;
        this.cFz = bcfVar;
        RecyclerView recyclerView = (RecyclerView) getDelegate().findViewById(bbg.h.rv_content_list);
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        this.cFw = new bcs(context, this.cFx, widget.aqs());
        this.cFw.b(new bcf() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.a.1
            @Override // def.bcf
            public void onItemClick(View view, int i) {
                a.this.aqQ();
                if (a.this.mCurrentPosition != i) {
                    ((AlbumFolder) a.this.cFx.get(a.this.mCurrentPosition)).setChecked(false);
                    a.this.cFw.notifyItemChanged(a.this.mCurrentPosition);
                    a.this.mCurrentPosition = i;
                    ((AlbumFolder) a.this.cFx.get(a.this.mCurrentPosition)).setChecked(true);
                    a.this.cFw.notifyItemChanged(a.this.mCurrentPosition);
                    if (a.this.cFz != null) {
                        a.this.cFz.onItemClick(view, i);
                    }
                }
            }
        });
        recyclerView.setAdapter(this.cFw);
    }

    private void bF(@ColorInt int i, @ColorInt int i2) {
        Window window;
        if (Build.VERSION.SDK_INT < 21 || (window = getWindow()) == null) {
            return;
        }
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(i);
        window.setNavigationBarColor(i2);
    }

    private void aqP() {
        View findViewById = findViewById(R.id.design_bottom_sheet);
        if (findViewById == null) {
            return;
        }
        this.cFy = BottomSheetBehavior.from(findViewById);
        this.cFy.setBottomSheetCallback(new BottomSheetBehavior.BottomSheetCallback() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.a.2
            @Override // android.support.design.widget.BottomSheetBehavior.BottomSheetCallback
            public void onSlide(@NonNull View view, float f) {
            }

            @Override // android.support.design.widget.BottomSheetBehavior.BottomSheetCallback
            public void onStateChanged(@NonNull View view, int i) {
                if (i == 5) {
                    a.this.dismiss();
                    a.this.cFy.setState(4);
                }
            }
        });
    }

    public void aqQ() {
        this.cFy.setState(5);
    }
}

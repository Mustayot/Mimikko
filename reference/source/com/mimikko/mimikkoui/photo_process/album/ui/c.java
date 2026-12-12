package com.mimikko.mimikkoui.photo_process.album.ui;

import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.AppCompatButton;
import android.support.v7.widget.Toolbar;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import def.bbg;
import def.bcv;
import def.bzw;

/* compiled from: AlbumNullFragment.java */
/* loaded from: classes2.dex */
public class c extends com.mimikko.mimikkoui.photo_process.album.fragment.a {
    private static final String cGc = "KEY_OUTPUT_IMAGE_PATH";
    private Widget cEb;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEg;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEh;
    private boolean cEi;
    private int cFb;
    private AppCompatButton cGd;
    private AppCompatButton cGe;
    private Toolbar mToolbar;
    private TextView mTvMessage;

    @IntRange(from = 0, to = 1)
    private int cEf = 1;
    private View.OnClickListener cGf = new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.c.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int id = view.getId();
            if (id == bbg.h.btn_camera_image) {
                com.mimikko.mimikkoui.photo_process.album.b.fa(c.this.getContext()).aqh().b(c.this.cFX).start();
            } else if (id == bbg.h.btn_camera_video) {
                com.mimikko.mimikkoui.photo_process.album.b.fa(c.this.getContext()).aqg().mG(c.this.cEf).cw(c.this.cEg).cx(c.this.cEh).b(c.this.cFX).start();
            }
        }
    };
    private com.mimikko.mimikkoui.photo_process.album.a<String> cFX = new com.mimikko.mimikkoui.photo_process.album.a<String>() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.c.2
        @Override // com.mimikko.mimikkoui.photo_process.album.a
        /* renamed from: A, reason: merged with bridge method [inline-methods] */
        public void onAction(int i, @NonNull String str) {
            Bundle bundle = new Bundle();
            bundle.putString(c.cGc, str);
            c.this.b(-1, bundle);
            c.this.finish();
        }
    };

    public static String p(Bundle bundle) {
        return bundle.getString(cGc);
    }

    @Override // android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(LayoutInflater layoutInflater, @Nullable ViewGroup viewGroup, @Nullable Bundle bundle) {
        return layoutInflater.inflate(bbg.k.album_fragment_null, viewGroup, false);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        this.mToolbar = (Toolbar) view.findViewById(bbg.h.toolbar);
        a(this.mToolbar);
        this.mTvMessage = (TextView) view.findViewById(bbg.h.tv_message);
        this.cGd = (AppCompatButton) view.findViewById(bbg.h.btn_camera_image);
        this.cGe = (AppCompatButton) view.findViewById(bbg.h.btn_camera_video);
        this.cGd.setOnClickListener(this.cGf);
        this.cGe.setOnClickListener(this.cGf);
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityCreated(@Nullable Bundle bundle) {
        super.onActivityCreated(bundle);
        Bundle arguments = getArguments();
        this.cEb = (Widget) arguments.getParcelable(com.mimikko.mimikkoui.photo_process.album.b.cDh);
        this.cFb = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDj);
        this.cEi = arguments.getBoolean(com.mimikko.mimikkoui.photo_process.album.b.cDt);
        this.cEf = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDz, 1);
        this.cEg = arguments.getLong(com.mimikko.mimikkoui.photo_process.album.b.cDA, bzw.MAX_VALUE);
        this.cEh = arguments.getLong(com.mimikko.mimikkoui.photo_process.album.b.cDB, bzw.MAX_VALUE);
        aqM();
    }

    private void aqM() {
        this.cEb.getStatusBarColor();
        Drawable drawable = ContextCompat.getDrawable(getContext(), bbg.g.ic_photo_action_bar_back);
        if (this.cEb.getStyle() == 1) {
            ((AlbumActivity) getActivity()).aqN();
            this.mToolbar.setTitleTextColor(ContextCompat.getColor(getContext(), bbg.e.album_FontDark));
            this.mToolbar.setSubtitleTextColor(ContextCompat.getColor(getContext(), bbg.e.album_FontDark));
            bcv.a(drawable, ContextCompat.getColor(getContext(), bbg.e.album_IconDark));
            y(drawable);
        } else {
            y(drawable);
        }
        this.mToolbar.setBackgroundColor(this.cEb.aqq());
        this.mToolbar.setTitle(this.cEb.getTitle());
        switch (this.cFb) {
            case 0:
                this.mTvMessage.setText(bbg.n.album_not_found_image);
                this.cGe.setVisibility(8);
                break;
            case 1:
                this.mTvMessage.setText(bbg.n.album_not_found_video);
                this.cGd.setVisibility(8);
                break;
            default:
                this.mTvMessage.setText(bbg.n.album_not_found_album);
                break;
        }
        if (this.cEi) {
            Widget.ButtonStyle aqt = this.cEb.aqt();
            ColorStateList aqw = aqt.aqw();
            this.cGd.setSupportBackgroundTintList(aqw);
            this.cGe.setSupportBackgroundTintList(aqw);
            if (aqt.aqv() == 1) {
                Drawable drawable2 = this.cGd.getCompoundDrawables()[0];
                bcv.a(drawable2, ContextCompat.getColor(getContext(), bbg.e.album_IconDark));
                this.cGd.setCompoundDrawables(drawable2, null, null, null);
                Drawable drawable3 = this.cGe.getCompoundDrawables()[0];
                bcv.a(drawable3, ContextCompat.getColor(getContext(), bbg.e.album_IconDark));
                this.cGe.setCompoundDrawables(drawable3, null, null, null);
                this.cGd.setTextColor(ContextCompat.getColor(getContext(), bbg.e.album_FontDark));
                this.cGe.setTextColor(ContextCompat.getColor(getContext(), bbg.e.album_FontDark));
                return;
            }
            return;
        }
        this.cGd.setVisibility(8);
        this.cGe.setVisibility(8);
    }
}

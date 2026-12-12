package com.mimikko.mimikkoui.photo_process.album.ui;

import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.v4.view.ViewPager;
import android.support.v7.widget.AppCompatCheckBox;
import android.support.v7.widget.Toolbar;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import def.bbg;
import def.bcr;
import def.bcv;
import java.util.ArrayList;
import java.util.List;

/* compiled from: AlbumPreviewFragment.java */
/* loaded from: classes2.dex */
public class d extends com.mimikko.mimikkoui.photo_process.album.fragment.a {
    private ViewPager bYc;
    private Widget cEb;
    private MenuItem cFG;
    private int cFb;
    private TextView cGh;
    private AppCompatCheckBox cGi;
    private FrameLayout cGj;
    private int cGk;
    private int dx;
    private List<AlbumFile> cGl = new ArrayList(1);
    private List<AlbumFile> cFd = new ArrayList(1);

    @Override // android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(LayoutInflater layoutInflater, @Nullable ViewGroup viewGroup, @Nullable Bundle bundle) {
        return layoutInflater.inflate(bbg.k.album_fragment_preview, viewGroup, false);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        Toolbar toolbar = (Toolbar) view.findViewById(bbg.h.toolbar);
        this.bYc = (ViewPager) view.findViewById(bbg.h.view_pager);
        this.cGh = (TextView) view.findViewById(bbg.h.tv_duration);
        this.cGi = (AppCompatCheckBox) view.findViewById(bbg.h.cb_album_check);
        this.cGj = (FrameLayout) view.findViewById(bbg.h.layout_layer);
        a(toolbar);
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityCreated(@Nullable Bundle bundle) {
        super.onActivityCreated(bundle);
        mO(bbg.g.ic_photo_action_bar_back);
        Bundle arguments = getArguments();
        this.cEb = (Widget) arguments.getParcelable(com.mimikko.mimikkoui.photo_process.album.b.cDh);
        this.cFb = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDj);
        this.cGk = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDu, Integer.MAX_VALUE);
        aqM();
        aqS();
        mS(this.cFd.size());
    }

    private void aqM() {
        this.cGi.setSupportButtonTintList(this.cEb.aqr());
        this.cGi.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.d.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int i;
                boolean isChecked = d.this.cGi.isChecked();
                AlbumFile albumFile = (AlbumFile) d.this.cGl.get(d.this.dx);
                albumFile.setChecked(isChecked);
                if (isChecked) {
                    if (d.this.cFd.size() < d.this.cGk) {
                        d.this.cFd.add(albumFile);
                    } else {
                        switch (d.this.cFb) {
                            case 0:
                                i = bbg.m.album_check_image_limit;
                                break;
                            case 1:
                                i = bbg.m.album_check_video_limit;
                                break;
                            default:
                                i = bbg.m.album_check_album_limit;
                                break;
                        }
                        Toast.makeText(d.this.getContext(), d.this.getResources().getQuantityString(i, d.this.cGk, Integer.valueOf(d.this.cGk)), 1).show();
                        d.this.cGi.setChecked(false);
                        albumFile.setChecked(false);
                    }
                } else {
                    d.this.cFd.remove(albumFile);
                }
                d.this.mS(d.this.cFd.size());
            }
        });
    }

    private void aqS() {
        if (this.cGl != null) {
            if (this.cGl.size() > 3) {
                this.bYc.setOffscreenPageLimit(3);
            } else if (this.cGl.size() > 2) {
                this.bYc.setOffscreenPageLimit(2);
            }
        }
        this.bYc.setAdapter(new bcr(getContext(), this.cGl));
        ViewPager.SimpleOnPageChangeListener simpleOnPageChangeListener = new ViewPager.SimpleOnPageChangeListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.d.2
            @Override // android.support.v4.view.ViewPager.SimpleOnPageChangeListener, android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                d.this.dx = i;
                AlbumFile albumFile = (AlbumFile) d.this.cGl.get(d.this.dx);
                d.this.cGi.setChecked(albumFile.isChecked());
                d.this.cGi.setEnabled(albumFile.isEnable());
                d.this.setTitle((d.this.dx + 1) + " / " + d.this.cGl.size());
                if (albumFile.aqc() == 2) {
                    d.this.cGh.setText(bcv.cy(albumFile.getDuration()));
                    d.this.cGh.setVisibility(0);
                } else {
                    d.this.cGh.setVisibility(8);
                }
                d.this.cGj.setVisibility(albumFile.isEnable() ? 8 : 0);
            }
        };
        this.bYc.addOnPageChangeListener(simpleOnPageChangeListener);
        this.bYc.setCurrentItem(this.dx);
        simpleOnPageChangeListener.onPageSelected(this.dx);
    }

    public void a(List<AlbumFile> list, List<AlbumFile> list2, int i) {
        this.cGl.addAll(list);
        this.cFd = list2;
        this.dx = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mS(int i) {
        this.cFG.setTitle(getString(bbg.n.album_menu_finish) + "(" + i + " / " + this.cGk + ")");
    }

    @Override // android.support.v4.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        menuInflater.inflate(bbg.l.album_menu_preview, menu);
        this.cFG = menu.findItem(bbg.h.album_menu_finish);
    }

    @Override // android.support.v4.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != bbg.h.album_menu_finish) {
            return true;
        }
        setResult(-1);
        finish();
        return true;
    }
}

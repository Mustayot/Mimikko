package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.note.adapter.a;
import def.bat;
import def.bav;
import def.bbe;
import def.bgl;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class NotePaperLayout extends FrameLayout {
    private final String TAG;
    private RecyclerView cCB;
    private com.mimikko.mimikkoui.note.adapter.a cCC;
    private List<bav> cCD;

    public NotePaperLayout(@NonNull Context context) {
        this(context, null);
    }

    public NotePaperLayout(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public NotePaperLayout(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.TAG = getClass().getSimpleName();
        this.cCD = new ArrayList();
        cB(context);
    }

    private void cB(Context context) {
        View inflate = LayoutInflater.from(context).inflate(bbe.l.layout_note_papers, (ViewGroup) this, false);
        c(context, inflate);
        addView(inflate);
    }

    private void c(Context context, View view) {
        this.cCB = (RecyclerView) view.findViewById(bbe.i.rlv_note_paper);
        this.cCB.setHasFixedSize(true);
        this.cCB.setLayoutManager(new LinearLayoutManager(getContext(), 0, false));
        this.cCB.setItemAnimator(new DefaultItemAnimator());
        this.cCD.addAll(bat.aof().eO(context));
        this.cCC = new com.mimikko.mimikkoui.note.adapter.a(getContext(), this.cCD);
        this.cCB.setAdapter(this.cCC);
    }

    public void setOnPaperClickListener(a.b bVar) {
        if (this.cCC == null) {
            bgl.d(this.TAG, " mNotePaperAdapter is null ");
        } else {
            this.cCC.setOnPaperClickListener(bVar);
        }
    }
}

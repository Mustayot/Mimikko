package com.mimikko.mimikkoui.photo_process.album.ui;

import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.PopupMenu;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.MimeTypeMap;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.Toast;
import com.mimikko.mimikkoui.photo_process.album.AlbumFile;
import com.mimikko.mimikkoui.photo_process.album.AlbumFolder;
import com.mimikko.mimikkoui.photo_process.album.api.widget.Widget;
import com.mimikko.mimikkoui.photo_process.album.e;
import com.mimikko.mimikkoui.photo_process.album.ui.b;
import com.mimikko.mimikkoui.photo_process.album.widget.AlbumToolbar;
import com.umeng.socialize.net.utils.SocializeProtocolConstants;
import def.bbg;
import def.bcd;
import def.bce;
import def.bcf;
import def.bcg;
import def.bcj;
import def.bcn;
import def.bcq;
import def.bcv;
import def.bcw;
import def.bda;
import def.bzw;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: AlbumFragment.java */
/* loaded from: classes2.dex */
public class b extends com.mimikko.mimikkoui.photo_process.album.fragment.a {
    private static final int cFB = 100;
    private static final int cFC = 101;
    private static final int cFD = 102;
    private static final int cFE = 103;
    private int cDX;
    private e<Long> cDY;
    private Widget cEb;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEg;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    private long cEh;
    private boolean cEi;
    private e<Long> cEj;
    private boolean cEl;
    private AlbumToolbar cFF;
    private MenuItem cFG;
    private Button cFH;
    private Button cFI;
    private a cFJ;
    private RecyclerView cFK;
    private GridLayoutManager cFL;
    private bcq cFM;
    private int cFN;
    private PopupMenu cFO;
    private int cFQ;
    private bcg cFR;
    private bcd cFS;
    private int cFb;
    private e<String> cFf;
    private List<AlbumFolder> cFx;
    private int qZ;
    private ArrayList<AlbumFile> cFP = new ArrayList<>();

    @IntRange(from = 0, to = 1)
    private int cEf = 1;
    private bcj.a cFT = new bcj.a() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.b.1
        @Override // def.bcj.a
        public void A(ArrayList<AlbumFolder> arrayList) {
            b.this.cFx = arrayList;
            b.this.mR(0);
            if (((AlbumFolder) b.this.cFx.get(0)).aqd().size() == 0) {
                b.this.b((b) b.this.a(c.class, b.this.getArguments()), 101);
            }
            b.this.mS(b.this.cFP.size());
        }
    };
    private View.OnClickListener cFU = new AnonymousClass2();
    private bcf cFV = new bcf() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.b.3
        @Override // def.bcf
        public void onItemClick(View view, int i) {
            String T;
            String U;
            int i2;
            if (b.this.cFP.size() < b.this.cDX) {
                switch (b.this.cFb) {
                    case 0:
                        if (b.this.cFN == 0) {
                            T = bcv.ara();
                        } else {
                            T = bcv.T(new File(((AlbumFolder) b.this.cFx.get(b.this.cFN)).aqd().get(0).getPath()).getParentFile());
                        }
                        com.mimikko.mimikkoui.photo_process.album.b.e(b.this).aqh().hq(T).mz(102).b(b.this.cFX).start();
                        break;
                    case 1:
                        if (b.this.cFN == 0) {
                            U = bcv.arb();
                        } else {
                            U = bcv.U(new File(((AlbumFolder) b.this.cFx.get(b.this.cFN)).aqd().get(0).getPath()).getParentFile());
                        }
                        com.mimikko.mimikkoui.photo_process.album.b.e(b.this).aqg().hq(U).mG(b.this.cEf).cw(b.this.cEg).cx(b.this.cEh).mz(103).b(b.this.cFX).start();
                        break;
                    default:
                        if (b.this.cFO == null) {
                            b.this.cFO = new PopupMenu(b.this.getContext(), view);
                            b.this.cFO.getMenuInflater().inflate(bbg.l.album_menu_item_camera, b.this.cFO.getMenu());
                            b.this.cFO.setOnMenuItemClickListener(b.this.cFW);
                        }
                        b.this.cFO.show();
                        break;
                }
                return;
            }
            switch (b.this.cFb) {
                case 0:
                    i2 = bbg.m.album_check_image_limit_camera;
                    break;
                case 1:
                    i2 = bbg.m.album_check_video_limit_camera;
                    break;
                default:
                    i2 = bbg.m.album_check_album_limit_camera;
                    break;
            }
            Toast.makeText(b.this.getContext(), b.this.getResources().getQuantityString(i2, b.this.cDX, Integer.valueOf(b.this.cDX)), 1).show();
        }
    };
    private PopupMenu.OnMenuItemClickListener cFW = new PopupMenu.OnMenuItemClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.b.4
        @Override // android.support.v7.widget.PopupMenu.OnMenuItemClickListener
        public boolean onMenuItemClick(MenuItem menuItem) {
            int itemId = menuItem.getItemId();
            if (itemId == bbg.h.album_menu_camera_image) {
                com.mimikko.mimikkoui.photo_process.album.b.e(b.this).aqh().mz(102).b(b.this.cFX).start();
                return true;
            }
            if (itemId != bbg.h.album_menu_camera_video) {
                return true;
            }
            com.mimikko.mimikkoui.photo_process.album.b.e(b.this).aqg().mz(103).b(b.this.cFX).start();
            return true;
        }
    };
    private com.mimikko.mimikkoui.photo_process.album.a<String> cFX = new com.mimikko.mimikkoui.photo_process.album.a() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$QITqaCxgXyeAMEd88doyQTfE6AM
        @Override // com.mimikko.mimikkoui.photo_process.album.a
        public final void onAction(int i, Object obj) {
            b.this.z(i, (String) obj);
        }
    };
    private bcn.a cFY = new bcn.a() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.b.5
        @Override // def.bcn.a
        public void d(AlbumFile albumFile) {
            boolean z;
            Iterator it = b.this.cFP.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = false;
                    break;
                } else if (TextUtils.equals(((AlbumFile) it.next()).getPath(), albumFile.getPath())) {
                    z = true;
                    break;
                }
            }
            if (z) {
                return;
            }
            albumFile.setChecked(albumFile.isEnable());
            if (albumFile.isEnable()) {
                b.this.cFP.add(albumFile);
                b.this.mS(b.this.cFP.size());
            }
            if (albumFile.isEnable()) {
                b.this.e(albumFile);
            } else if (b.this.cEl) {
                b.this.e(albumFile);
            } else {
                Toast.makeText(b.this.getContext(), b.this.getString(bbg.n.album_take_file_unavailable), 1).show();
            }
        }
    };
    private bce cFZ = new bce() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.b.6
        @Override // def.bce
        public void a(CompoundButton compoundButton, int i, boolean z) {
            int i2;
            AlbumFile albumFile = ((AlbumFolder) b.this.cFx.get(b.this.cFN)).aqd().get(i);
            albumFile.setChecked(z);
            if (z) {
                if (b.this.cFP.size() < b.this.cDX) {
                    b.this.cFP.add(albumFile);
                    if (b.this.cFQ == 2) {
                        b.this.aqR();
                    }
                } else {
                    switch (b.this.cFb) {
                        case 0:
                            i2 = bbg.m.album_check_image_limit;
                            break;
                        case 1:
                            i2 = bbg.m.album_check_video_limit;
                            break;
                        default:
                            i2 = bbg.m.album_check_album_limit;
                            break;
                    }
                    Toast.makeText(b.this.getContext(), b.this.getResources().getQuantityString(i2, b.this.cDX, Integer.valueOf(b.this.cDX)), 1).show();
                    compoundButton.setChecked(false);
                    albumFile.setChecked(false);
                }
            } else {
                b.this.cFP.remove(albumFile);
            }
            b.this.mS(b.this.cFP.size());
        }
    };
    private View.OnClickListener cGa = new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$TtKRnQIXRldp_Dwe-SYhv5o22yE
        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            b.this.bQ(view);
        }
    };

    public void g(e<Long> eVar) {
        this.cEj = eVar;
    }

    public void h(e<String> eVar) {
        this.cFf = eVar;
    }

    public void i(e<Long> eVar) {
        this.cDY = eVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.mimikko.mimikkoui.photo_process.album.fragment.a, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.cFS = (bcd) context;
    }

    @Override // android.support.v4.app.Fragment
    public void onDetach() {
        super.onDetach();
        this.cFS = null;
    }

    @Override // android.support.v4.app.Fragment
    @Nullable
    public View onCreateView(LayoutInflater layoutInflater, @Nullable ViewGroup viewGroup, @Nullable Bundle bundle) {
        return layoutInflater.inflate(bbg.k.album_fragment_album, viewGroup, false);
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, @Nullable Bundle bundle) {
        this.cFF = (AlbumToolbar) view.findViewById(bbg.h.album_actionbar);
        this.cFF.getBackImageView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$2lCbL4Zc0jDd18jExDVm3BniEEk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                b.this.bx(view2);
            }
        });
        this.cFH = (Button) view.findViewById(bbg.h.btn_preview);
        this.cFI = (Button) view.findViewById(bbg.h.btn_switch_dir);
        this.cFK = (RecyclerView) view.findViewById(bbg.h.rv_content_list);
        a(this.cFF);
        this.cFI.setOnClickListener(this.cFU);
        this.cFH.setOnClickListener(this.cGa);
        this.cFF.getMenuImageView().setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$-pO_piz1hThQcHSWLw7MZWfswbg
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                b.this.bw(view2);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bx(View view) {
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bw(View view) {
        aqR();
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityCreated(@Nullable Bundle bundle) {
        super.onActivityCreated(bundle);
        final Bundle arguments = getArguments();
        this.cEb = (Widget) arguments.getParcelable(com.mimikko.mimikkoui.photo_process.album.b.cDh);
        this.cFb = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDj);
        this.cFQ = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDp);
        this.qZ = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDs);
        this.cEi = arguments.getBoolean(com.mimikko.mimikkoui.photo_process.album.b.cDt);
        this.cDX = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDu);
        this.cEf = arguments.getInt(com.mimikko.mimikkoui.photo_process.album.b.cDz, 1);
        this.cEg = arguments.getLong(com.mimikko.mimikkoui.photo_process.album.b.cDA, bzw.MAX_VALUE);
        this.cEh = arguments.getLong(com.mimikko.mimikkoui.photo_process.album.b.cDB, bzw.MAX_VALUE);
        aqM();
        this.cFL = new GridLayoutManager(getContext(), this.qZ);
        this.cFK.setLayoutManager(this.cFL);
        bda mT = bcv.mT(-1);
        this.cFK.addItemDecoration(mT);
        this.cFM = new bcq(getContext(), (bcw.cGQ - (mT.getWidth() * (this.qZ + 1))) / this.qZ, this.cEi, this.cFQ, this.cEb.aqr());
        this.cFM.a(this.cFV);
        this.cFM.a(this.cFZ);
        this.cFM.b(new bcf() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$GEU4hxvQgnOU1GlBzoY0YxS2Lgc
            @Override // def.bcf
            public final void onItemClick(View view, int i) {
                b.this.a(arguments, view, i);
            }
        });
        this.cFK.setAdapter(this.cFM);
        this.cEl = arguments.getBoolean(com.mimikko.mimikkoui.photo_process.album.b.cDC, true);
        new bcj(getContext(), this.cFb, this.cFT, this.cFP, arguments.getParcelableArrayList(com.mimikko.mimikkoui.photo_process.album.b.cDD), this.cEj, this.cFf, this.cDY, this.cEl).execute(arguments.getParcelableArrayList(com.mimikko.mimikkoui.photo_process.album.b.cDi));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Bundle bundle, View view, int i) {
        ArrayList<AlbumFile> aqd = this.cFx.get(this.cFN).aqd();
        d dVar = (d) a(d.class, bundle);
        dVar.a(aqd, this.cFP, i);
        b((b) dVar, 100);
    }

    private void aqM() {
        this.cEb.getStatusBarColor();
        Drawable drawable = ContextCompat.getDrawable(getContext(), bbg.g.ic_photo_action_bar_back);
        if (this.cEb.getStyle() == 1) {
            bcv.a(drawable, ContextCompat.getColor(getContext(), bbg.e.album_IconDark));
            y(drawable);
            bcv.a(this.cFG.getIcon(), ContextCompat.getColor(getContext(), bbg.e.album_IconDark));
            CharSequence title = this.cFG.getTitle();
            this.cFG.setTitle(bcv.a(title, 0, title.length(), ContextCompat.getColor(getContext(), bbg.e.album_FontDark)));
        }
        this.cFF.getTitleTextView().setText(this.cEb.getTitle());
        if (this.cFQ == 1) {
            this.cFF.getMenuImageView().setVisibility(0);
        } else {
            this.cFF.getMenuImageView().setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mR(int i) {
        AlbumFolder albumFolder = this.cFx.get(i);
        this.cFI.setText(albumFolder.getName());
        this.cFM.ah(albumFolder.aqd());
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.fragment.a
    public void a(int i, int i2, @Nullable Bundle bundle) {
        switch (i) {
            case 100:
                mR(this.cFN);
                mS(this.cFP.size());
                if (i2 == -1) {
                    aqR();
                    break;
                }
                break;
            case 101:
                if (i2 == -1) {
                    String p = c.p(bundle);
                    String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(MimeTypeMap.getFileExtensionFromUrl(p));
                    if (!TextUtils.isEmpty(mimeTypeFromExtension)) {
                        this.cFX.onAction(mimeTypeFromExtension.contains(SocializeProtocolConstants.IMAGE) ? 102 : 103, p);
                        break;
                    }
                } else {
                    this.cFS.aqD();
                    break;
                }
                break;
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        String l;
        super.onActivityResult(i, i2, intent);
        if ((i == 102 || i == 103) && (l = com.mimikko.mimikkoui.photo_process.album.b.l(intent)) != null) {
            hA(l);
        }
    }

    /* compiled from: AlbumFragment.java */
    /* renamed from: com.mimikko.mimikkoui.photo_process.album.ui.b$2, reason: invalid class name */
    class AnonymousClass2 implements View.OnClickListener {
        AnonymousClass2() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (b.this.cFJ == null) {
                b.this.cFJ = new a(b.this.getContext(), b.this.cEb, b.this.cFx, new bcf() { // from class: com.mimikko.mimikkoui.photo_process.album.ui.-$$Lambda$b$2$lojRI3r0D4GSgU18NVBcXvWvd2E
                    @Override // def.bcf
                    public final void onItemClick(View view2, int i) {
                        b.AnonymousClass2.this.w(view2, i);
                    }
                });
            }
            if (b.this.cFJ.isShowing()) {
                return;
            }
            b.this.cFJ.show();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void w(View view, int i) {
            if (b.this.cFx.size() > i) {
                b.this.cFN = i;
                b.this.mR(b.this.cFN);
                b.this.cFL.scrollToPosition(0);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void z(int i, String str) {
        hA(str);
    }

    private void hA(@NonNull String str) {
        if (this.cFR == null) {
            this.cFR = new bcg(getContext());
        }
        this.cFR.ht(str);
        new bcn(getContext(), this.cFY, this.cEj, this.cFf, this.cDY).execute(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e(AlbumFile albumFile) {
        if (this.cFN != 0) {
            ArrayList<AlbumFile> aqd = this.cFx.get(0).aqd();
            if (aqd.size() > 0) {
                aqd.add(0, albumFile);
            } else {
                aqd.add(albumFile);
            }
        }
        ArrayList<AlbumFile> aqd2 = this.cFx.get(this.cFN).aqd();
        if (aqd2.size() > 0) {
            aqd2.add(0, albumFile);
            this.cFM.notifyItemInserted(this.cEi ? 1 : 0);
        } else {
            aqd2.add(albumFile);
            this.cFM.notifyDataSetChanged();
        }
        if (this.cFQ != 2) {
            return;
        }
        aqR();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mS(int i) {
        this.cFH.setText(" (" + i + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bQ(View view) {
        if (this.cFP.size() > 0) {
            d dVar = (d) a(d.class, getArguments());
            dVar.a(this.cFP, this.cFP, 0);
            b((b) dVar, 100);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aqR() {
        int i;
        int size = this.cFx.get(0).aqd().size();
        int size2 = this.cFP.size();
        if (size <= 0 || size2 != 0) {
            if (size2 == 0) {
                setResult(0);
                finish();
                return;
            } else {
                setResult(-1);
                this.cFS.y(this.cFP);
                return;
            }
        }
        switch (this.cFb) {
            case 0:
                i = bbg.n.album_check_image_little;
                break;
            case 1:
                i = bbg.n.album_check_video_little;
                break;
            default:
                i = bbg.n.album_check_album_little;
                break;
        }
        Toast.makeText(getContext(), i, 1).show();
    }
}

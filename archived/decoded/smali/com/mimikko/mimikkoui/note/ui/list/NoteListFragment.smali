.class public Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;
.super Lcom/mimikko/mimikkoui/note/base/BaseFragment;
.source "NoteListFragment.java"

# interfaces
.implements Landroid/support/v7/widget/Toolbar$OnMenuItemClickListener;
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemLongClickListener;
.implements Lcom/mimikko/mimikkoui/note/ui/list/a;
.implements Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;


# static fields
.field private static final TAG:Ljava/lang/String; = "NoteListFragment"


# instance fields
.field private AJ:Landroid/content/BroadcastReceiver;

.field private cAA:Z

.field private cAB:J

.field private cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

.field private cAq:Landroid/widget/FrameLayout;

.field private cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

.field private cAs:Landroid/widget/EditText;

.field private cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

.field private cAu:Landroid/widget/LinearLayout;

.field private cAv:Landroid/widget/LinearLayout;

.field private cAw:Landroid/widget/TextView;

.field private cAx:Landroid/widget/TextView;

.field private cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

.field private cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

.field private mDialog:Landroid/app/Dialog;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAA:Z

    .line 86
    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$1;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->AJ:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)Landroid/widget/FrameLayout;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAq:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private synthetic a(Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    .line 537
    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 538
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic a(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 533
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 534
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->gX(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic a(Landroid/widget/EditText;Ldef/bau;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 501
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 502
    iget-object p3, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p3, p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->a(Ldef/bau;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ldef/bgg;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 763
    check-cast p3, Ldef/bfz;

    const/4 p4, -0x1

    invoke-virtual {p3, p4}, Ldef/bfz;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    const-string p4, "\u5f00\u901a\u4f1a\u5458"

    .line 764
    invoke-virtual {p3}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 765
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agI()V

    goto :goto_0

    .line 767
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->getSelectedLetter()Ldef/bav;

    move-result-object p1

    .line 768
    iget-object p3, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->b(Ldef/bav;)Z

    move-result p1

    iput-boolean p1, p2, Ldef/bgg;->value:Z

    :goto_0
    return-void
.end method

.method private synthetic a(Ldef/bau;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 474
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3}, Lcom/mimikko/mimikkoui/note/ui/list/b;->d(Ldef/bau;Z)V

    return-void
.end method

.method private synthetic a(Ldef/bau;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 3

    const-string p7, "NoteListFragment"

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " selected position is  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " note id is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Ldef/bau;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p7, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    invoke-interface {p2, p8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 443
    invoke-static {p2, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 445
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->l(Ldef/bau;)V

    goto :goto_0

    .line 446
    :cond_0
    invoke-static {p2, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    const/4 p4, 0x1

    if-eqz p3, :cond_1

    .line 448
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1, p4}, Lcom/mimikko/mimikkoui/note/ui/list/b;->b(Ldef/bau;Z)V

    goto :goto_0

    .line 449
    :cond_1
    invoke-static {p2, p5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 451
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1, p4}, Lcom/mimikko/mimikkoui/note/ui/list/b;->c(Ldef/bau;Z)V

    goto :goto_0

    .line 452
    :cond_2
    invoke-static {p2, p6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 454
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->m(Ldef/bau;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private synthetic a(Ldef/bfz;Z)V
    .locals 1

    const/4 v0, -0x1

    .line 782
    invoke-virtual {p1, v0}, Ldef/bfz;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    if-nez p2, :cond_0

    const-string p2, "\u786e\u5b9a"

    .line 784
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 787
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isVip()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "\u786e\u5b9a"

    goto :goto_0

    :cond_1
    const-string p2, "\u5f00\u901a\u4f1a\u5458"

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic a(Ldef/bgg;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p2, 0x0

    .line 773
    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    .line 774
    iget-boolean p1, p1, Ldef/bgg;->value:Z

    if-eqz p1, :cond_0

    .line 775
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agM()V

    :cond_0
    return-void
.end method

.method private synthetic a(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x6

    if-ne p3, p2, :cond_0

    .line 543
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 544
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->gX(Ljava/lang/String;)V

    .line 545
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoT()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 157
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoU()V

    return-void
.end method

.method private aoO()V
    .locals 2

    .line 736
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    if-nez v0, :cond_0

    return-void

    .line 739
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 743
    :cond_1
    sget v1, Ldef/bbe$i;->menu_store:I

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 744
    sget-boolean v1, Ldef/bas;->cyJ:Z

    if-nez v1, :cond_2

    const/4 v1, 0x0

    .line 745
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_2
    return-void
.end method

.method private aoP()V
    .locals 5

    .line 753
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 756
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    .line 758
    new-instance v0, Ldef/bgg;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bgg;-><init>(Z)V

    .line 759
    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getSkinThemeColor()I

    move-result v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isVip()Z

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;-><init>(Landroid/content/Context;IZ)V

    .line 760
    new-instance v2, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v2, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 761
    invoke-virtual {v2, v1}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v2

    const-string v3, "\u786e\u5b9a"

    new-instance v4, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$4ugOL5nL-m5QS8VHQqt9mS-3ejM;

    invoke-direct {v4, p0, v1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$4ugOL5nL-m5QS8VHQqt9mS-3ejM;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ldef/bgg;)V

    .line 762
    invoke-virtual {v2, v3, v4}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v2

    const-string v3, "\u53d6\u6d88"

    const/4 v4, 0x0

    .line 771
    invoke-virtual {v2, v3, v4}, Ldef/bfz$a;->b(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$5qd0pG9gQM5UaUO_OE4fmLtU65s;

    invoke-direct {v3, p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$5qd0pG9gQM5UaUO_OE4fmLtU65s;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bgg;)V

    .line 772
    invoke-virtual {v2, v3}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 778
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    .line 779
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bfz;)V

    .line 781
    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$cHtKxER1WV3dVBZlpBdt9US6fl0;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$cHtKxER1WV3dVBZlpBdt9US6fl0;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bfz;)V

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;->setLetterChangedListener(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView$a;)V

    .line 790
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic b(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 708
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    .line 709
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private synthetic b(Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    .line 505
    invoke-static {p1}, Ldef/bgx;->hide(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 506
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic b(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    .line 150
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 151
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->doSearch(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private synthetic bI(Landroid/view/View;)V
    .locals 0

    .line 147
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->kR()Z

    return-void
.end method

.method private synthetic c(Landroid/content/DialogInterface;)V
    .locals 0

    .line 457
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agN()V

    return-void
.end method

.method public static synthetic lambda$3kWNw126Nsc-GKik-EOn2p6zHG8(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->c(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$4ugOL5nL-m5QS8VHQqt9mS-3ejM(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ldef/bgg;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Lcom/mimikko/mimikkoui/note/widgets/NoteSelectorLetterView;Ldef/bgg;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$5qd0pG9gQM5UaUO_OE4fmLtU65s(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bgg;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bgg;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$9Ty_ywNY0fLC6-6KARS4PP1aP9s(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aT(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$PSxM11aFq86Q2cVp6ecKLVdbqDY(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->b(Landroid/widget/EditText;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$Uy2qiV73kZ7UkfkKFonYo_5dxVY(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Landroid/widget/EditText;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$ZZgBxF6uTbZaUHN_Z2BYe9jnfas(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mk(I)V

    return-void
.end method

.method public static synthetic lambda$cHtKxER1WV3dVBZlpBdt9US6fl0(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bfz;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bfz;Z)V

    return-void
.end method

.method public static synthetic lambda$cZfTGlWSXqEG9P3H4iw7Bv1VDYs(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bau;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bau;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$emPZM4q0g82ny8y2l3PtLweo5xE(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->b(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$fkThphSRODBlSvqdmGskXgHwpzk(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->bI(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$qM0N5HZe9o2YZqUZgQNp2-c6yFk(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Ldef/bau;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Landroid/widget/EditText;Ldef/bau;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$qUJYvca9NczofpJGyzz2PLGz-uw(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$rydn8_Umq_2Q5yvRbBPavPqeI_Q(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->b(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$sG1kPjh2vUnkP1fOg3GNoKSRPtE(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$sbIZ5TuLC1aSHdr-izrJ9kjj2VE(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bau;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Ldef/bau;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$uKK_cY-B-1dlMOGt72H6OLCGXQY(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->a(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private synthetic mk(I)V
    .locals 1

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->q(Ldef/bau;)V

    return-void
.end method


# virtual methods
.method public Xq()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public a(Ldef/bau;I)V
    .locals 2
    .param p1    # Ldef/bau;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 562
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    if-nez v0, :cond_0

    .line 563
    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    .line 564
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setOnEventListener(Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout$a;)V

    .line 566
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoJ()V

    const/4 v0, 0x0

    .line 567
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->el(Z)V

    .line 568
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAq:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 569
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setMode(I)V

    if-eqz p1, :cond_1

    .line 571
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->setModel(Ldef/bau;)V

    :cond_1
    return-void
.end method

.method public a(Ldef/bav;)V
    .locals 3

    .line 587
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object p1, p1, Ldef/bav;->czw:Landroid/net/Uri;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAv:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-static {v0, p1, v1, v2}, Ldef/bbb;->a(Landroid/content/Context;Landroid/net/Uri;Landroid/view/View;I)V

    return-void
.end method

.method protected a(Ldef/bfz;)V
    .locals 0
    .param p1    # Ldef/bfz;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public a(ZLdef/bau;)V
    .locals 1

    .line 623
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoV()V

    .line 624
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    if-nez v0, :cond_0

    sget-boolean v0, Ldef/bas;->cyj:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_2

    .line 628
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apt()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 629
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->ape()V

    .line 631
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoJ()V

    return-void

    .line 634
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apk()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 636
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->n(Ldef/bau;)V

    goto :goto_0

    .line 637
    :cond_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apl()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 639
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->o(Ldef/bau;)V

    goto :goto_0

    .line 640
    :cond_4
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apn()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 642
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->q(Ldef/bau;)V

    goto :goto_0

    .line 643
    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apo()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 645
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/note/ui/list/b;->p(Ldef/bau;)V

    goto :goto_0

    .line 646
    :cond_6
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->app()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    .line 648
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->d(Ldef/bau;Z)V

    goto :goto_0

    .line 649
    :cond_7
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apr()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 651
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->i(Ldef/bau;)V

    goto :goto_0

    .line 652
    :cond_8
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->apq()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 654
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1, p2, v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->b(Ldef/bau;Z)V

    goto :goto_0

    .line 655
    :cond_9
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aps()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 657
    sget p1, Ldef/bbe$o;->note_reset_lock_success:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mj(I)V

    .line 659
    :cond_a
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoJ()V

    return-void
.end method

.method protected aca()V
    .locals 4

    .line 126
    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/list/b;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/a;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->onAttach(Landroid/content/Context;)V

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 130
    new-instance v0, Landroid/support/v7/widget/DividerItemDecoration;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/support/v7/widget/DividerItemDecoration;-><init>(Landroid/content/Context;I)V

    .line 131
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    sget v3, Ldef/bbe$h;->ic_note_list_divider:I

    invoke-static {v1, v3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/DividerItemDecoration;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 132
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroid/support/v7/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    .line 134
    new-instance v0, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 137
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAA:Z

    const-string v0, "NoteListFragment"

    const-string v1, "onInitData..."

    .line 138
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getUserVisibleHint()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->refresh()V

    :cond_0
    return-void
.end method

.method protected acf()V
    .locals 3

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->setOnMenuItemClickListener(Landroid/support/v7/widget/Toolbar$OnMenuItemClickListener;)V

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$fkThphSRODBlSvqdmGskXgHwpzk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$fkThphSRODBlSvqdmGskXgHwpzk;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$emPZM4q0g82ny8y2l3PtLweo5xE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$emPZM4q0g82ny8y2l3PtLweo5xE;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAx:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$sG1kPjh2vUnkP1fOg3GNoKSRPtE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$sG1kPjh2vUnkP1fOg3GNoKSRPtE;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAw:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$9Ty_ywNY0fLC6-6KARS4PP1aP9s;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$9Ty_ywNY0fLC6-6KARS4PP1aP9s;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    new-instance v1, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$ZZgBxF6uTbZaUHN_Z2BYe9jnfas;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$ZZgBxF6uTbZaUHN_Z2BYe9jnfas;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->setOnItemClickListener(Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu$b;)V

    .line 162
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->setOnItemLongClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemLongClickListener;)V

    .line 166
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$g;->note_editor_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 167
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment$2;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;I)V

    invoke-static {v1, v2}, Ldef/bba;->a(Landroid/app/Activity;Ldef/bba$a;)V

    return-void
.end method

.method protected agH()V
    .locals 0

    return-void
.end method

.method protected agI()V
    .locals 0

    return-void
.end method

.method public agJ()V
    .locals 0

    return-void
.end method

.method protected agM()V
    .locals 0

    return-void
.end method

.method protected agN()V
    .locals 0

    return-void
.end method

.method public aoD()V
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 279
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    const/4 v0, 0x0

    .line 281
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->eh(Z)V

    .line 282
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-static {v0}, Ldef/bgx;->hide(Landroid/view/View;)V

    return-void
.end method

.method public aoE()V
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    invoke-static {v0}, Ldef/baw;->bK(Landroid/view/View;)V

    return-void
.end method

.method public aoF()V
    .locals 2

    .line 300
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    return-void

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    invoke-static {v0}, Ldef/baw;->bL(Landroid/view/View;)V

    return-void
.end method

.method public aoG()V
    .locals 1

    .line 390
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->clearAll()V

    return-void
.end method

.method public aoH()V
    .locals 5

    .line 519
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 522
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    .line 523
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbe$l;->item_note_edit_dir:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 524
    sget v1, Ldef/bbe$i;->edit:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 525
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 526
    invoke-static {v1}, Ldef/bgx;->bY(Landroid/view/View;)V

    .line 528
    new-instance v3, Ldef/bfz$a;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 529
    invoke-virtual {v3, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v3, 0x1040000

    .line 530
    invoke-virtual {v0, v3, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const v2, 0x104000a

    new-instance v3, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$qUJYvca9NczofpJGyzz2PLGz-uw;

    invoke-direct {v3, p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$qUJYvca9NczofpJGyzz2PLGz-uw;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;)V

    .line 531
    invoke-virtual {v0, v2, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$Uy2qiV73kZ7UkfkKFonYo_5dxVY;

    invoke-direct {v2, p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$Uy2qiV73kZ7UkfkKFonYo_5dxVY;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;)V

    .line 536
    invoke-virtual {v0, v2}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object v0

    .line 539
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    .line 541
    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;

    invoke-direct {v2, p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$uKK_cY-B-1dlMOGt72H6OLCGXQY;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 550
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 552
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public aoI()I
    .locals 1

    .line 557
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->getCurrentCategory()I

    move-result v0

    return v0
.end method

.method public aoJ()V
    .locals 2

    .line 577
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->reset()V

    .line 582
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAq:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "NoteListFragment"

    const-string v1, " removeInputViewLayout mInputPswdLayout == null "

    .line 578
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public aoK()Z
    .locals 1

    .line 611
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public aoL()Landroid/content/Context;
    .locals 1

    .line 692
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public aoM()V
    .locals 1

    .line 663
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoM()V

    .line 664
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoO()V

    return-void
.end method

.method protected aoN()Ljava/lang/String;
    .locals 1

    .line 727
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Ldef/bay;->eX(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected aoQ()V
    .locals 1

    .line 826
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    if-nez v0, :cond_0

    return-void

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->aoQ()V

    return-void
.end method

.method public aoc()V
    .locals 1

    .line 395
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    if-nez v0, :cond_0

    return-void

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->aoc()V

    return-void
.end method

.method public aod()V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    if-nez v0, :cond_0

    return-void

    .line 414
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->aod()V

    return-void
.end method

.method public aoe()V
    .locals 1

    .line 403
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    if-nez v0, :cond_0

    return-void

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->aoe()V

    return-void
.end method

.method protected bG(Landroid/view/View;)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 106
    sget v0, Ldef/bbe$i;->toolbar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    sget v1, Ldef/bbe$m;->menu_note_list:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->inflateMenu(I)V

    .line 108
    sget v0, Ldef/bbe$i;->search_edit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    sget v2, Ldef/bbe$h;->ic_search_20dp:I

    .line 110
    invoke-static {v1, v2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    .line 109
    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/EditText;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    sget v2, Ldef/bbe$f;->noteSearchIconTint:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-static {v0, v1}, Ldef/bhs;->a(Landroid/widget/TextView;I)V

    .line 113
    sget v0, Ldef/bbe$i;->recycler_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 116
    sget v0, Ldef/bbe$i;->layout_move:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    .line 117
    sget v0, Ldef/bbe$i;->tv_note_move:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAw:Landroid/widget/TextView;

    .line 118
    sget v0, Ldef/bbe$i;->tv_note_move_cancle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAx:Landroid/widget/TextView;

    .line 119
    sget v0, Ldef/bbe$i;->layout_note_list_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAv:Landroid/widget/LinearLayout;

    .line 120
    sget v0, Ldef/bbe$i;->layout_note_list_top_parent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAq:Landroid/widget/FrameLayout;

    .line 121
    sget v0, Ldef/bbe$i;->layout_fab_menu:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    return-void
.end method

.method public be(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/bau;",
            ">;)V"
        }
    .end annotation

    .line 367
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoG()V

    .line 368
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public dismissDialog()V
    .locals 1

    .line 593
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 594
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 596
    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public eh(Z)V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setVisibility(I)V

    return-void
.end method

.method public ei(Z)V
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAu:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public ej(Z)V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 315
    :cond_1
    sget v1, Ldef/bbe$i;->menu_add_dir:I

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 317
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_2
    return-void
.end method

.method public ek(Z)V
    .locals 3

    .line 323
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    if-nez v0, :cond_0

    return-void

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 327
    invoke-interface {v0}, Landroid/view/Menu;->hasVisibleItems()Z

    move-result v1

    if-ne v1, p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 330
    :goto_0
    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 331
    invoke-interface {v0, v1}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    .line 332
    invoke-interface {v2, p1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 334
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoO()V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public el(Z)V
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->setVisibility(I)V

    return-void
.end method

.method public f(Ldef/bau;)V
    .locals 8

    if-eqz p1, :cond_3

    .line 373
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    if-nez v0, :cond_0

    goto :goto_0

    .line 376
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->getData()Ljava/util/List;

    move-result-object v0

    .line 377
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bau;

    .line 378
    iget-wide v3, v2, Ldef/bau;->id:J

    iget-wide v5, p1, Ldef/bau;->id:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    move-object p1, v2

    .line 383
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 384
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->remove(I)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method public g(Ldef/bau;)V
    .locals 11

    .line 419
    sget v0, Ldef/bbe$o;->note_dialog_more_action_item_delete:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 420
    sget v0, Ldef/bbe$o;->note_dialog_more_action_item_move:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 421
    sget v0, Ldef/bbe$o;->note_dialog_more_action_item_rename:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 422
    invoke-virtual {p1}, Ldef/bau;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Ldef/bbe$o;->note_dialog_more_action_item_unlock:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v8, v0

    goto :goto_1

    :cond_0
    sget v0, Ldef/bbe$o;->note_dialog_more_action_item_lock:I

    .line 423
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 424
    :goto_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 425
    invoke-virtual {p1}, Ldef/bau;->aoj()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 426
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    :cond_1
    invoke-virtual {p1}, Ldef/bau;->aoi()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 429
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 431
    :cond_2
    invoke-virtual {p1}, Ldef/bau;->aok()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Ldef/bau;->aoh()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 432
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    :cond_3
    invoke-virtual {p1}, Ldef/bau;->aol()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-boolean v1, Ldef/bas;->cyj:Z

    if-eqz v1, :cond_4

    .line 435
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 437
    :cond_4
    new-instance v1, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v2, Ldef/bbe$o;->note_dialog_more_action_title:I

    .line 438
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v9

    new-instance v10, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$sbIZ5TuLC1aSHdr-izrJ9kjj2VE;

    move-object v1, v10

    move-object v2, p0

    move-object v3, p1

    move-object v4, v0

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$sbIZ5TuLC1aSHdr-izrJ9kjj2VE;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bau;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    invoke-virtual {v9, v0, v10}, Ldef/bfz$a;->a(Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$3kWNw126Nsc-GKik-EOn2p6zHG8;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$3kWNw126Nsc-GKik-EOn2p6zHG8;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    .line 457
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 458
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public gV(Ljava/lang/String;)V
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 266
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->eh(Z)V

    .line 267
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 268
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 269
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 270
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAs:Landroid/widget/EditText;

    invoke-static {p1}, Ldef/bgx;->bY(Landroid/view/View;)V

    return-void
.end method

.method public gW(Ljava/lang/String;)V
    .locals 1

    .line 606
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 101
    sget v0, Ldef/bbe$l;->fragment_note_list:I

    return v0
.end method

.method protected getSkinThemeColor()I
    .locals 2

    .line 816
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bbe$f;->noteColorPink:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    return v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public h(Ldef/bau;)V
    .locals 6

    .line 463
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 466
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    .line 467
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Ldef/bbe$h;->ic_image_tip_alert:I

    .line 468
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    .line 469
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    sget v2, Ldef/bbe$o;->note_help_delete_tip:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    .line 470
    invoke-virtual {p1}, Ldef/bau;->aoh()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u6587\u4ef6\u5939"

    goto :goto_0

    :cond_1
    const-string v5, "\u5907\u5fd8\u5f55"

    :goto_0
    aput-object v5, v3, v4

    .line 469
    invoke-virtual {v1, v2, v3}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 471
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$cZfTGlWSXqEG9P3H4iw7Bv1VDYs;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$cZfTGlWSXqEG9P3H4iw7Bv1VDYs;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Ldef/bau;)V

    .line 472
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 475
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public i(Ldef/bau;)V
    .locals 5

    .line 485
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 488
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    .line 489
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbe$l;->item_note_edit_dir:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 490
    sget v1, Ldef/bbe$i;->edit:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 491
    sget v3, Ldef/bbe$i;->edit:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    sget v4, Ldef/bbe$o;->note_tip_change_folder:I

    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    iget-object v3, p1, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 493
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-interface {v3}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setSelection(I)V

    .line 494
    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 495
    invoke-static {v1}, Ldef/bgx;->bY(Landroid/view/View;)V

    .line 497
    new-instance v3, Ldef/bfz$a;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 498
    invoke-virtual {v3, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    const/high16 v3, 0x1040000

    .line 499
    invoke-virtual {v0, v3, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const v2, 0x104000a

    new-instance v3, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$qM0N5HZe9o2YZqUZgQNp2-c6yFk;

    invoke-direct {v3, p0, v1, p1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$qM0N5HZe9o2YZqUZgQNp2-c6yFk;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;Ldef/bau;)V

    .line 500
    invoke-virtual {v0, v2, v3}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$PSxM11aFq86Q2cVp6ecKLVdbqDY;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$PSxM11aFq86Q2cVp6ecKLVdbqDY;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;Landroid/widget/EditText;)V

    .line 504
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 508
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    .line 509
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 511
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public isShown()Z
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public kR()Z
    .locals 1

    .line 673
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 674
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAz:Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/pswd/InputPswdLayout;->close()V

    const/4 v0, 0x1

    return v0

    .line 677
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->kR()Z

    move-result v0

    return v0
.end method

.method public mh(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 339
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    if-nez v0, :cond_0

    return-void

    .line 342
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->getMenu()Landroid/view/Menu;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 346
    :cond_1
    sget v1, Ldef/bbe$i;->menu_search:I

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 348
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    :cond_2
    return-void
.end method

.method public mi(I)V
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 697
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoK()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 700
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    .line 701
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 702
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 703
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bbe$h;->ic_prompt_success_100dp:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bfz$a;->B(Landroid/graphics/drawable/Drawable;)Ldef/bfz$a;

    move-result-object v0

    .line 704
    invoke-virtual {v0, p1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    const/4 v0, 0x0

    .line 705
    invoke-virtual {p1, v0}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object p1

    sget v0, Ldef/bbe$o;->confirm:I

    const/4 v1, 0x0

    .line 706
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$rydn8_Umq_2Q5yvRbBPavPqeI_Q;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/note/ui/list/-$$Lambda$NoteListFragment$rydn8_Umq_2Q5yvRbBPavPqeI_Q;-><init>(Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;)V

    .line 707
    invoke-virtual {p1, v0}, Ldef/bfz$a;->a(Landroid/content/DialogInterface$OnDismissListener;)Ldef/bfz$a;

    move-result-object p1

    .line 711
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    .line 713
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public mj(I)V
    .locals 0

    .line 601
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->gW(Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 95
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 96
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->setUserVisibleHint(Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 616
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/ui/list/b;->onDetach()V

    .line 617
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onDestroy()V

    .line 618
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->dismissDialog()V

    return-void
.end method

.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 3

    const-string p1, "NoteListFragment"

    .line 208
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onItemClick position="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 212
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAB:J

    sub-long/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    const-wide/16 v0, 0x190

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    const-string p1, "NoteListFragment"

    const-string p2, "onItemClick click to short!"

    .line 213
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 216
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apQ()V

    .line 217
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAB:J

    .line 218
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bau;

    .line 219
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->j(Ldef/bau;)V

    return-void
.end method

.method public onItemLongClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)Z
    .locals 0

    .line 224
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 227
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apQ()V

    .line 228
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAr:Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/note/adapter/NoteListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bau;

    .line 229
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->k(Ldef/bau;)Z

    move-result p1

    return p1
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    const-string v0, "NoteListFragment"

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMenuItemClick item="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 238
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAy:Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/FloatingButtonMenu;->apQ()V

    .line 239
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Ldef/bbe$i;->menu_search:I

    if-ne v0, v1, :cond_1

    .line 240
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoR()V

    goto :goto_0

    .line 241
    :cond_1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Ldef/bbe$i;->menu_add_dir:I

    if-ne v0, v1, :cond_2

    .line 242
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->aoS()V

    goto :goto_0

    .line 243
    :cond_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Ldef/bbe$i;->menu_letter:I

    if-ne v0, v1, :cond_3

    .line 244
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->aoP()V

    goto :goto_0

    .line 245
    :cond_3
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    sget v0, Ldef/bbe$i;->menu_store:I

    if-ne p1, v0, :cond_4

    .line 246
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->agH()V

    :cond_4
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public onStart()V
    .locals 3

    .line 195
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onStart()V

    .line 196
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 197
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 202
    invoke-super {p0}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->onStop()V

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public setNavigationIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 359
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    if-nez v0, :cond_0

    return-void

    .line 362
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAt:Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/widgets/NoteListCompatToolbar;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 3

    .line 186
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/note/base/BaseFragment;->setUserVisibleHint(Z)V

    const-string v0, "NoteListFragment"

    .line 187
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUserVisibleHint  isVisibleToUser="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 188
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAA:Z

    if-eqz p1, :cond_0

    .line 189
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/ui/list/NoteListFragment;->cAC:Lcom/mimikko/mimikkoui/note/ui/list/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/ui/list/b;->refresh()V

    :cond_0
    return-void
.end method

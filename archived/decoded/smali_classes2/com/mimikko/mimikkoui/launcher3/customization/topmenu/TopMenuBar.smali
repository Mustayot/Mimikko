.class public Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;
.super Landroid/widget/RelativeLayout;
.source "TopMenuBar.java"

# interfaces
.implements Lcom/android/launcher3/as$a;
.implements Lcom/android/launcher3/as$b;
.implements Ldef/bjg;


# static fields
.field private static final TAG:Ljava/lang/String; = "TopMenuBar"

.field private static final crY:I = 0xc8

.field public static final crZ:I = 0x0

.field public static final csa:I = 0x1

.field public static final csb:I = 0x2


# instance fields
.field private bI:Z

.field private csc:Landroid/widget/ImageView;

.field private csd:Landroid/widget/ImageView;

.field private cse:Landroid/view/ViewGroup;

.field private csf:Landroid/widget/TextView;

.field private csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

.field private csh:Landroid/widget/ImageView;

.field private csi:Landroid/widget/ImageView;

.field private csj:Landroid/widget/ImageView;

.field private csk:Z

.field private csl:[I

.field private mState:I

.field private mTempRect:Landroid/graphics/Rect;

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 51
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mState:I

    const/4 p2, 0x1

    .line 65
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csk:Z

    .line 67
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    const/4 p2, 0x2

    .line 68
    new-array p2, p2, [I

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csl:[I

    .line 80
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    return-void
.end method

.method private synthetic a(Lcom/android/launcher3/CellLayout;JLandroid/content/DialogInterface;I)V
    .locals 0

    .line 295
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->d(Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method private alU()V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->cse:Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Ldef/azo;->a(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method private synthetic alV()V
    .locals 1

    const/16 v0, 0x8

    .line 207
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setVisibility(I)V

    return-void
.end method

.method private synthetic bi(Landroid/view/View;)V
    .locals 1

    .line 98
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher_settings/help/main"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bj(Landroid/view/View;)V
    .locals 2

    .line 101
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Launcher;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic bq(Landroid/view/View;)V
    .locals 4

    .line 106
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->isSelected()Z

    move-result p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getCurrentScreenId()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-ltz p1, :cond_0

    .line 107
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getCurrentScreenId()J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/android/launcher3/bf;->c(Landroid/content/Context;J)V

    const/4 p1, 0x1

    .line 108
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setHomeButtonState(Z)V

    .line 109
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Ldef/azo;->K(Landroid/app/Activity;)V

    .line 111
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getCurrentScreenId()J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-gez p1, :cond_1

    .line 112
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u8be5\u9875\u9762\u4e0d\u53ef\u8bbe\u7f6e\u4e3a\u4e3b\u9875\u54e6~"

    invoke-static {p1, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private c(Lcom/android/launcher3/CellLayout;J)V
    .locals 3
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 291
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/android/launcher3/ba$h;->ic_image_tip_alert:I

    .line 292
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$q;->workspace_remove_screen_tip:I

    .line 293
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 294
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u5220\u9664"

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$TlHV2u3kpL1fDquDoVuXl2v_ZLM;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;J)V

    .line 295
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 296
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    return-void
.end method

.method private d(Lcom/android/launcher3/CellLayout;J)V
    .locals 6
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "alpha"

    const/4 v1, 0x1

    .line 300
    new-array v2, v1, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-static {v0, v2}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    const-string v2, "backgroundAlpha"

    .line 301
    new-array v5, v1, [F

    aput v3, v5, v4

    invoke-static {v2, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 305
    new-instance v3, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$6inusbWgmenpq_Xvn-_IV6qbZOw;

    invoke-direct {v3, p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$6inusbWgmenpq_Xvn-_IV6qbZOw;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;J)V

    const/4 p2, 0x2

    .line 307
    new-array p2, p2, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, p2, v4

    aput-object v2, p2, v1

    invoke-static {p1, p2}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 p2, 0x96

    .line 308
    invoke-virtual {p1, p2, p3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 309
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;

    invoke-direct {p2, p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 317
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private dV(Z)V
    .locals 2

    .line 140
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    if-eqz p1, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x106000b

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    goto :goto_0

    .line 142
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v1, Lcom/android/launcher3/ba$f;->light_mode_color:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    :goto_0
    const v1, 0x10100a1

    .line 143
    invoke-static {v1, p1, v0}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 145
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 146
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csh:Landroid/widget/ImageView;

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    .line 147
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    invoke-static {v1, v0}, Ldef/bhs;->a(Landroid/widget/TextView;Landroid/content/res/ColorStateList;)V

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    return-void
.end method

.method private e(Lcom/android/launcher3/CellLayout;J)V
    .locals 2
    .param p1    # Lcom/android/launcher3/CellLayout;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "TopMenuBar"

    const-string v1, "doDeleteScreen..."

    .line 321
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    const/4 v1, 0x1

    .line 323
    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->setIsDragToRemove(Z)V

    .line 324
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->e(Lcom/android/launcher3/CellLayout;)V

    const/4 p1, 0x0

    .line 325
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Workspace;->setIsDragToRemove(Z)V

    const-wide/16 v0, 0x3e8

    cmp-long p1, p2, v0

    if-nez p1, :cond_0

    .line 328
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->ch(J)V

    .line 330
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->alU()V

    return-void
.end method

.method private synthetic f(Lcom/android/launcher3/CellLayout;J)V
    .locals 0

    .line 305
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->e(Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method public static synthetic lambda$6inusbWgmenpq_Xvn-_IV6qbZOw(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->f(Lcom/android/launcher3/CellLayout;J)V

    return-void
.end method

.method public static synthetic lambda$Bb1IGVmwxdgGK6R-duqQ-XTPVQs(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bi(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$RJ12HcEo_xqJAtpD-gPhoueSTt4(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->alV()V

    return-void
.end method

.method public static synthetic lambda$TlHV2u3kpL1fDquDoVuXl2v_ZLM(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Lcom/android/launcher3/CellLayout;JLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->a(Lcom/android/launcher3/CellLayout;JLandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$iPVyxyFgeYNtWe3N0BQGI7Zr6Rc(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bq(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$t6HuUo275WV435XugpfcW7SLMFI(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bj(Landroid/view/View;)V

    return-void
.end method

.method private setHomeButtonState(Z)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isSelected()Z

    move-result v0

    if-eq v0, p1, :cond_1

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    sget p1, Lcom/android/launcher3/ba$q;->workspace_home_screen:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/android/launcher3/ba$q;->workspace_home_screen_set:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_1
    return-void
.end method

.method private setState(I)V
    .locals 3

    .line 215
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mState:I

    if-ne v0, p1, :cond_0

    return-void

    .line 218
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mState:I

    .line 219
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mState:I

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 220
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 221
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 222
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->cse:Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 223
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->setVisibility(I)V

    goto :goto_0

    .line 224
    :cond_1
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mState:I

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 225
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 226
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 227
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->cse:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 228
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public d(Landroid/view/View;I)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 241
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bI:Z

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 244
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setState(I)V

    .line 245
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->setActive(Z)V

    return-void
.end method

.method public dU(Z)V
    .locals 0

    .line 134
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csk:Z

    .line 135
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csk:Z

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->dV(Z)V

    return-void
.end method

.method public dW(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 202
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bI:Z

    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    .line 205
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 206
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$RJ12HcEo_xqJAtpD-gPhoueSTt4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$RJ12HcEo_xqJAtpD-gPhoueSTt4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;)V

    .line 207
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 209
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public g(Landroid/graphics/Rect;)V
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    return-void
.end method

.method public getCurrentScreenId()J
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->getNextPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Workspace;->ax(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDeleteImage()Landroid/widget/ImageView;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csh:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getHelpButton()Landroid/widget/ImageView;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getHomeSetButton()Landroid/widget/TextView;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    return-object v0
.end method

.method public getSystemSettingButton()Landroid/widget/ImageView;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    return-object v0
.end method

.method public hj()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hk()V
    .locals 2

    .line 250
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bI:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 253
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setState(I)V

    .line 254
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;->setActive(Z)V

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->ko()V

    return-void
.end method

.method public ko()V
    .locals 5

    .line 259
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bI:Z

    if-nez v0, :cond_0

    return-void

    .line 262
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getCurrentScreenId()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setHomeButtonState(Z)V

    return-void
.end method

.method public o(Landroid/view/View;)Z
    .locals 7
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 272
    instance-of v0, p1, Lcom/android/launcher3/CellLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 273
    check-cast p1, Lcom/android/launcher3/CellLayout;

    .line 274
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 275
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/launcher3/Workspace;->c(Lcom/android/launcher3/CellLayout;)J

    move-result-wide v2

    .line 276
    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v4}, Lcom/android/launcher3/bf;->ak(Landroid/content/Context;)J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    .line 277
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    sget v0, Lcom/android/launcher3/ba$q;->workspace_remove_home_screen_tip:I

    invoke-static {p1, v0}, Ldef/bht;->K(Landroid/content/Context;I)V

    return v1

    :cond_1
    if-eqz v0, :cond_2

    .line 280
    invoke-direct {p0, p1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->d(Lcom/android/launcher3/CellLayout;J)V

    goto :goto_1

    .line 282
    :cond_2
    invoke-direct {p0, p1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->c(Lcom/android/launcher3/CellLayout;J)V

    :goto_1
    return v0

    :cond_3
    return v1
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 159
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 160
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bja;->a(Ldef/bjg;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 165
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    .line 166
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bja;->b(Ldef/bjg;)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 86
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    .line 87
    sget v0, Lcom/android/launcher3/ba$j;->menu_help_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    .line 88
    sget v0, Lcom/android/launcher3/ba$j;->system_setting_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    .line 89
    sget v0, Lcom/android/launcher3/ba$j;->home_set_button_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->cse:Landroid/view/ViewGroup;

    .line 90
    sget v0, Lcom/android/launcher3/ba$j;->home_set_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csf:Landroid/widget/TextView;

    .line 91
    sget v0, Lcom/android/launcher3/ba$j;->cell_delete_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    .line 92
    sget v0, Lcom/android/launcher3/ba$j;->cell_delete_image:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csh:Landroid/widget/ImageView;

    .line 94
    sget v0, Lcom/android/launcher3/ba$j;->batch_close_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csi:Landroid/widget/ImageView;

    .line 95
    sget v0, Lcom/android/launcher3/ba$j;->batch_add_folder_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csj:Landroid/widget/ImageView;

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csc:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$Bb1IGVmwxdgGK6R-duqQ-XTPVQs;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$Bb1IGVmwxdgGK6R-duqQ-XTPVQs;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csd:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$t6HuUo275WV435XugpfcW7SLMFI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$t6HuUo275WV435XugpfcW7SLMFI;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->cse:Landroid/view/ViewGroup;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$iPVyxyFgeYNtWe3N0BQGI7Zr6Rc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/-$$Lambda$TopMenuBar$iPVyxyFgeYNtWe3N0BQGI7Zr6Rc;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onSkinChanged()V
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csk:Z

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->dV(Z)V

    return-void
.end method

.method public p(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 340
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csh:Landroid/widget/ImageView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method

.method public q(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public r(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 349
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csh:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method

.method public s(Landroid/view/View;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x0

    return p1
.end method

.method public setup(Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 233
    invoke-virtual {p1, p0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/as$a;)V

    .line 234
    invoke-virtual {p1, p0}, Lcom/android/launcher3/Workspace;->a(Lcom/android/launcher3/as$b;)V

    return-void
.end method

.method public show(Z)V
    .locals 4

    const/4 v0, 0x1

    .line 183
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->bI:Z

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    .line 185
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setVisibility(I)V

    .line 186
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getHeight()I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getHeight()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    goto :goto_0

    .line 187
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v3, Lcom/android/launcher3/ba$g;->workspace_top_menu_size:I

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    .line 186
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setTranslationY(F)V

    .line 188
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setAlpha(F)V

    .line 189
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 190
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 191
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    goto :goto_1

    .line 193
    :cond_1
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setVisibility(I)V

    .line 194
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setAlpha(F)V

    .line 195
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setTranslationY(F)V

    .line 197
    :goto_1
    invoke-direct {p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->setState(I)V

    .line 198
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->ko()V

    return-void
.end method

.method public t(Landroid/view/View;)Z
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 364
    instance-of v0, p1, Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    .line 365
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    check-cast p1, Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getShortcutsAndWidgets()Lcom/android/launcher3/ShortcutAndWidgetContainer;

    move-result-object p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    goto :goto_0

    .line 367
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 370
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    div-int/lit8 p1, p1, 0x5

    .line 371
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->csg:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/CellDeleteDropButton;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/dragndrop/DragLayer;->a(Landroid/view/View;Landroid/graphics/Rect;)F

    .line 372
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->mTempRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    if-gt p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

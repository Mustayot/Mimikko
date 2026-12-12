.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;
.super Landroid/widget/RelativeLayout;
.source "ShortcutMenuContainer.java"

# interfaces
.implements Ldef/bij;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$c;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;,
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$b;
    }
.end annotation


# static fields
.field private static final MODE_NORMAL:I = 0x1

.field private static final TAG:Ljava/lang/String; = "ShortcutMenuContainer"

.field private static final cpI:I = 0xa

.field private static final cpJ:J = 0x1f4L

.field private static final cpK:J = 0x1f4L

.field private static final cpL:I = 0x2

.field private static final cpM:I = 0x3

.field private static final cpf:I = 0xb


# instance fields
.field private bVQ:I

.field private bVR:I

.field coJ:Landroid/view/View;

.field private cox:Z

.field cpN:Landroid/widget/ImageView;

.field cpO:Landroid/support/v7/widget/RecyclerView;

.field cpP:Landroid/support/v7/widget/RecyclerView;

.field cpQ:Landroid/widget/ImageView;

.field cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

.field cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

.field cpT:Landroid/widget/TextView;

.field cpU:Landroid/widget/ImageView;

.field cpV:Landroid/view/View;

.field cpW:Landroid/view/View;

.field cpX:Landroid/view/View;

.field private cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

.field private cpZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

.field private cqa:I

.field cqb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

.field cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

.field private cqd:Z

.field private cqe:Z

.field private cqf:Landroid/animation/Animator;

.field private cqg:Z

.field private cqh:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation
.end field

.field private mAnimator:Landroid/animation/Animator;

.field private mMode:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 107
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 111
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 115
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 68
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 p2, 0x0

    .line 90
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqd:Z

    .line 92
    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqe:Z

    .line 100
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    .line 116
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p2

    .line 118
    iget p3, p2, Landroid/graphics/Point;->x:I

    iput p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVQ:I

    .line 119
    iget p2, p2, Landroid/graphics/Point;->y:I

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVR:I

    .line 120
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->abY()V

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aca()V

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->acf()V

    const/4 p2, 0x4

    .line 124
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setVisibility(I)V

    .line 125
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setFitsSystemWindows(Z)V

    .line 127
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$At5w62q5YA20pS0T0OwdUi4mUMA;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$At5w62q5YA20pS0T0OwdUi4mUMA;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akN()V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 1

    .line 226
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result p2

    if-nez p2, :cond_4

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->isEnabled()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 229
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 232
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x2

    if-gt p2, v0, :cond_2

    .line 233
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$q;->shortcut_menu_min_item:I

    invoke-static {p1, p2}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void

    .line 236
    :cond_2
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 238
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->remove(I)V

    :cond_3
    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V
    .locals 3

    .line 491
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpQ:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getIconResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 492
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpQ:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->qF()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bhs;->x(Landroid/view/View;I)V

    .line 493
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 494
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 495
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alh()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 496
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpQ:Landroid/widget/ImageView;

    invoke-virtual {p1, v0, v1, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    goto :goto_0

    .line 497
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->ali()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 498
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpQ:Landroid/widget/ImageView;

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;I)V
    .locals 3

    const/4 v0, 0x3

    .line 326
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    .line 327
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    .line 328
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v2

    .line 327
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->e(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 329
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 330
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 331
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqa:I

    .line 332
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->replaceData(Ljava/util/Collection;)V

    .line 333
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V

    .line 334
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akW()V

    .line 335
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akX()V

    .line 336
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akT()V

    .line 337
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akY()V

    .line 338
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 0

    .line 190
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akQ()V

    return-void
.end method

.method private synthetic aT(Landroid/view/View;)V
    .locals 0

    .line 193
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akR()V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akS()V

    return-void
.end method

.method private synthetic afE()V
    .locals 1

    .line 128
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cox:Z

    if-nez v0, :cond_0

    const/16 v0, 0x8

    .line 129
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private akN()V
    .locals 2

    const/4 v0, 0x2

    .line 305
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    .line 306
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->setEditting(Z)V

    .line 307
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ev(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ex(Landroid/content/Context;)V

    .line 310
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akW()V

    .line 311
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akX()V

    .line 312
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akY()V

    .line 313
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$apEPEa5jM9cVIWvTa-TWSDFpGR8;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$apEPEa5jM9cVIWvTa-TWSDFpGR8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private akO()V
    .locals 2

    const/4 v0, 0x1

    .line 317
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    .line 318
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->setEditting(Z)V

    .line 319
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akW()V

    .line 320
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akX()V

    .line 321
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akY()V

    .line 322
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$LFfVfP_jOA8i07LTfhrFVCxZQAE;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private akP()V
    .locals 3

    .line 342
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-eqz v0, :cond_0

    .line 343
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqa:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(ILcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V

    const/4 v0, 0x0

    .line 344
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 346
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akU()V

    return-void
.end method

.method private akQ()V
    .locals 3

    const-string v0, "ShortcutMenuContainer"

    const-string v1, "doExit()"

    .line 350
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 354
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    if-eqz v0, :cond_3

    .line 356
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->akk()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;->ly(I)V

    goto :goto_0

    .line 358
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 359
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akO()V

    goto :goto_0

    .line 360
    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 361
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akP()V

    :cond_3
    :goto_0
    return-void
.end method

.method private akR()V
    .locals 2

    .line 366
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 369
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ew(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 370
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    .line 371
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 373
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ey(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method private akS()V
    .locals 2

    .line 378
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 381
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 382
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/launcher_settings/quick_menu_setting"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 383
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 384
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akP()V

    :cond_2
    :goto_0
    return-void
.end method

.method private akT()V
    .locals 5

    .line 389
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akV()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 392
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    .line 393
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpW:Landroid/view/View;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$kyqx6zgK3CbQTvyKQHPXX2_wdSs;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$kyqx6zgK3CbQTvyKQHPXX2_wdSs;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 v1, 0x1

    .line 394
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    iget-object v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpX:Landroid/view/View;

    invoke-static {v1, v2, v3, v4, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(ZLandroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/Runnable;)Landroid/animation/AnimatorSet;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    return-void
.end method

.method private akU()V
    .locals 5

    .line 399
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akV()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 402
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    const/4 v0, 0x0

    .line 403
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpX:Landroid/view/View;

    new-instance v4, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$1;

    invoke-direct {v4, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(ZLandroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/Runnable;)Landroid/animation/AnimatorSet;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    return-void
.end method

.method private akV()Z
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqf:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private akW()V
    .locals 3

    .line 421
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akM()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 422
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 426
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 427
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 430
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    sget v1, Lcom/android/launcher3/ba$h;->ic_delete_no_bg:I

    goto :goto_0

    :cond_2
    sget v1, Lcom/android/launcher3/ba$h;->ic_setting_white_20dp:I

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private akX()V
    .locals 2

    .line 436
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akM()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cox:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 438
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ev(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 439
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpT:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 437
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpT:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method private akY()V
    .locals 2

    .line 444
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 445
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 446
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 448
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    return-void

    .line 452
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->ew(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 453
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 454
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 456
    :cond_2
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$a;->shortcut_menu_shake:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 457
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_3
    return-void
.end method

.method private akZ()V
    .locals 5

    .line 462
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqd:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 465
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqd:Z

    .line 466
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 468
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v2, v1}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 470
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/android/launcher3/ba$a;->shortcut_menu_shake:I

    invoke-static {v3, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    .line 471
    invoke-virtual {v2, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private aku()Z
    .locals 1

    .line 417
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqe:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->alb()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akV()Z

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

.method private ala()V
    .locals 3

    .line 477
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqd:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 480
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqd:Z

    .line 481
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    .line 483
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 485
    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private alb()Z
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private synthetic alc()V
    .locals 1

    const/16 v0, 0x8

    .line 614
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setVisibility(I)V

    return-void
.end method

.method private synthetic ald()V
    .locals 2

    const-string v0, "ShortcutMenuContainer"

    const-string v1, "animateShow end: "

    .line 585
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akO()V

    .line 588
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->et(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ShortcutMenuContainer"

    const-string v1, "animateShow: checkBangumiCover = true"

    .line 589
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->es(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 592
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 593
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method private synthetic ale()V
    .locals 2

    .line 393
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpW:Landroid/view/View;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getBlurBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)Ljava/util/List;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    return-object p0
.end method

.method private synthetic b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 0

    .line 213
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->isEnabled()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    .line 220
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result p1

    if-nez p1, :cond_2

    .line 221
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akN()V

    :cond_2
    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private bh()V
    .locals 2

    .line 620
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ShortcutMenuContainer"

    const-string v1, "cancelAnimation: "

    .line 621
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 622
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 624
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    return-void
.end method

.method private c(Ljava/util/List;Z)Landroid/support/v7/widget/RecyclerView$LayoutManager;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;Z)",
            "Landroid/support/v7/widget/RecyclerView$LayoutManager;"
        }
    .end annotation

    .line 538
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$2;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x4

    invoke-direct {v0, p0, v1, v2, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Landroid/content/Context;IZ)V

    .line 544
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$3;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$3;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Ljava/util/List;)V

    invoke-virtual {v0, p2}, Landroid/support/v7/widget/GridLayoutManager;->setSpanSizeLookup(Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V

    return-object v0
.end method

.method private synthetic c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 7

    .line 196
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 199
    :cond_0
    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->lB(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 203
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aks()Z

    move-result p1

    if-nez p1, :cond_2

    .line 204
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 205
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getLabel()Ljava/lang/String;

    move-result-object v6

    move-object v2, p2

    .line 204
    invoke-static/range {v1 .. v6}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->a(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 208
    :cond_2
    invoke-direct {p0, v0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;I)V

    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private synthetic f(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 4

    .line 243
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 246
    :cond_0
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p2

    .line 247
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-nez v0, :cond_1

    return-void

    .line 251
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_4

    .line 253
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 254
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 255
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpZ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-interface {v2, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 256
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    invoke-interface {v2, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 260
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqh:Ljava/util/List;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->aC(Ljava/util/List;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 261
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$q;->shortcut_menu_no_replace:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->fB(Ljava/lang/String;)V

    return-void

    .line 264
    :cond_2
    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 265
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alg()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 266
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-interface {p2, p3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 267
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyItemChanged(I)V

    goto :goto_0

    .line 269
    :cond_3
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->notifyItemRemoved(I)V

    .line 271
    :goto_0
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 272
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpY:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V

    return-void

    :cond_4
    return-void
.end method

.method private getBlurBackground()Landroid/graphics/drawable/Drawable;
    .locals 11

    .line 504
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bhw;->gv(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 505
    invoke-static {v0}, Ldef/bhw;->E(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 507
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$f;->contentBackgroundCustom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object v0

    :cond_0
    const/4 v1, 0x2

    .line 509
    new-array v1, v1, [I

    .line 510
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpW:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x0

    .line 511
    aget v2, v1, v2

    const/4 v3, 0x1

    .line 512
    aget v1, v1, v3

    .line 513
    iget v4, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVQ:I

    sub-int/2addr v4, v2

    .line 514
    iget v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVR:I

    sub-int/2addr v5, v1

    if-ltz v2, :cond_3

    if-ltz v1, :cond_3

    if-lez v4, :cond_3

    if-gtz v5, :cond_1

    goto/16 :goto_1

    .line 519
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget v7, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVQ:I

    if-ne v6, v7, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget v7, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVR:I

    if-ne v6, v7, :cond_2

    goto :goto_0

    .line 522
    :cond_2
    iget v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVQ:I

    iget v7, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bVR:I

    invoke-static {v0, v6, v7, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 524
    :goto_0
    invoke-static {v0, v2, v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 525
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v2, 0xa

    const/high16 v4, 0x3e000000    # 0.125f

    invoke-static {v1, v0, v2, v4}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 526
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 527
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 528
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 529
    invoke-virtual {v2, v0, v4, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 530
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$f;->backgroundAeroDark:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 531
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v7, v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v8, v0

    move-object v4, v2

    move-object v9, v10

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 532
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/android/launcher3/ba$f;->contentBackgroundCustom:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 533
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v7, v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v8, v0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 534
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 516
    :cond_3
    :goto_1
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$f;->contentBackgroundCustom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object v0
.end method

.method private synthetic lE(I)V
    .locals 4

    .line 583
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->coJ:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$bMU950nfD4MqG1huzh51ucHTDUM;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$bMU950nfD4MqG1huzh51ucHTDUM;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    const/4 v3, 0x1

    invoke-static {p1, v3, v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    .line 597
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public static synthetic lambda$9nP9N5q_Ckh-Rg_r84X1nwtcSuk(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->f(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$Aojqzf5gM_-PYLIEITqnKyQThCE(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$At5w62q5YA20pS0T0OwdUi4mUMA(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->afE()V

    return-void
.end method

.method public static synthetic lambda$K_HPRIbKmiRsPsGVOCQwnroq6Yc(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aT(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$LFfVfP_jOA8i07LTfhrFVCxZQAE(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->ala()V

    return-void
.end method

.method public static synthetic lambda$P4gVxIzoTRiFimO9iMi4G8tscLc(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->lE(I)V

    return-void
.end method

.method public static synthetic lambda$WuxC_zo2bK-5SYDNOFhLL9IACXU(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->c(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$_GijcPLo2-8jsCsdLJub-6TqVAk(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$apEPEa5jM9cVIWvTa-TWSDFpGR8(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akZ()V

    return-void
.end method

.method public static synthetic lambda$bMU950nfD4MqG1huzh51ucHTDUM(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->ald()V

    return-void
.end method

.method public static synthetic lambda$gmnX4gcLE_yFYBJwhRN5icjHKY4(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->b(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$jz07IdrfZEOeEOKz7wLYbzyumkc(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->alc()V

    return-void
.end method

.method public static synthetic lambda$kyqx6zgK3CbQTvyKQHPXX2_wdSs(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->ale()V

    return-void
.end method

.method public static synthetic lambda$lsBdpA9c0VdP1NAplQXBJhWC0S4(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aL(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 2

    const/4 v0, 0x0

    .line 145
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setClipToPadding(Z)V

    .line 146
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setClipChildren(Z)V

    .line 147
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->layout_launcher_shortcut_menu:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 148
    sget v0, Lcom/android/launcher3/ba$j;->mask_view:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->coJ:Landroid/view/View;

    .line 149
    sget v0, Lcom/android/launcher3/ba$j;->iv_shortcut_settings:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    .line 150
    sget v0, Lcom/android/launcher3/ba$j;->rlv_shortcut_menu:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    .line 151
    sget v0, Lcom/android/launcher3/ba$j;->rlv_shortcut_menu_pool:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpP:Landroid/support/v7/widget/RecyclerView;

    .line 152
    sget v0, Lcom/android/launcher3/ba$j;->iv_shortcut_app_icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpQ:Landroid/widget/ImageView;

    .line 153
    sget v0, Lcom/android/launcher3/ba$j;->tv_shortcut_normal_mode_tip:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpT:Landroid/widget/TextView;

    .line 154
    sget v0, Lcom/android/launcher3/ba$j;->iv_shortcut_del_tip:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpU:Landroid/widget/ImageView;

    .line 156
    sget v0, Lcom/android/launcher3/ba$j;->layout_shortcut_menu_pool:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpW:Landroid/view/View;

    .line 157
    sget v0, Lcom/android/launcher3/ba$j;->layout_shortcut_edit_mode_tip:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpV:Landroid/view/View;

    .line 158
    sget v0, Lcom/android/launcher3/ba$j;->layout_shortcut_menu_pool_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpX:Landroid/view/View;

    return-void
.end method

.method public aca()V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 164
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getData()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->c(Ljava/util/List;Z)Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$c;

    .line 167
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$c;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;I)V

    .line 166
    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqc:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eo(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->aB(Ljava/util/List;)V

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 171
    new-instance v0, Landroid/support/v7/widget/helper/ItemTouchHelper;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-direct {v2, p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$a;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;)V

    invoke-direct {v0, v2}, Landroid/support/v7/widget/helper/ItemTouchHelper;-><init>(Landroid/support/v7/widget/helper/ItemTouchHelper$Callback;)V

    .line 172
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/helper/ItemTouchHelper;->attachToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpP:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 176
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpP:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$c;

    .line 178
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer$c;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;I)V

    .line 177
    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpP:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpP:Landroid/support/v7/widget/RecyclerView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->getData()Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->c(Ljava/util/List;Z)Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpX:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 184
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akO()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 190
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$lsBdpA9c0VdP1NAplQXBJhWC0S4;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$lsBdpA9c0VdP1NAplQXBJhWC0S4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpN:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$Aojqzf5gM_-PYLIEITqnKyQThCE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$Aojqzf5gM_-PYLIEITqnKyQThCE;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpU:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$K_HPRIbKmiRsPsGVOCQwnroq6Yc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$K_HPRIbKmiRsPsGVOCQwnroq6Yc;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$WuxC_zo2bK-5SYDNOFhLL9IACXU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$WuxC_zo2bK-5SYDNOFhLL9IACXU;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$c;)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$gmnX4gcLE_yFYBJwhRN5icjHKY4;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$gmnX4gcLE_yFYBJwhRN5icjHKY4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$d;)V

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$_GijcPLo2-8jsCsdLJub-6TqVAk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$_GijcPLo2-8jsCsdLJub-6TqVAk;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$b;)V

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpS:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$9nP9N5q_Ckh-Rg_r84X1nwtcSuk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$9nP9N5q_Ckh-Rg_r84X1nwtcSuk;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method public afS()Z
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->afS()Z

    move-result v0

    return v0
.end method

.method public akM()Z
    .locals 2

    .line 301
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public fB(Ljava/lang/String;)V
    .locals 1

    .line 279
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public lC(I)Z
    .locals 2

    .line 575
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->alb()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 578
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bh()V

    .line 579
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->setVisibility(I)V

    .line 580
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpT:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 581
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->coJ:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 582
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$P4gVxIzoTRiFimO9iMi4G8tscLc;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$P4gVxIzoTRiFimO9iMi4G8tscLc;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;I)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public lD(I)Z
    .locals 4

    .line 609
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->alb()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 612
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->bh()V

    .line 613
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->coJ:Landroid/view/View;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    new-instance v3, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$jz07IdrfZEOeEOKz7wLYbzyumkc;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$ShortcutMenuContainer$jz07IdrfZEOeEOKz7wLYbzyumkc;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;)V

    invoke-static {p1, v1, v0, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    .line 615
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    const/4 p1, 0x1

    return p1
.end method

.method public onBackPressed()Z
    .locals 3

    .line 561
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->aku()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 564
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 565
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akO()V

    return v1

    .line 567
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->mMode:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 568
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akP()V

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public onFinish()V
    .locals 0

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 604
    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    const/4 p1, 0x1

    .line 605
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqg:Z

    return-void
.end method

.method public setIsPreview(Z)V
    .locals 1

    .line 135
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cox:Z

    .line 136
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->akX()V

    .line 137
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cox:Z

    if-eqz p1, :cond_0

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->coJ:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 139
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpO:Landroid/support/v7/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setItemAnimator(Landroid/support/v7/widget/RecyclerView$ItemAnimator;)V

    :cond_0
    return-void
.end method

.method public setIsShowAppLabel(Z)V
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->setIsShowAppLabel(Z)V

    .line 289
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cox:Z

    if-eqz p1, :cond_0

    .line 290
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->getItemCount()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyItemRangeChanged(II)V

    goto :goto_0

    .line 292
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cpR:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;->notifyDataSetChanged()V

    :goto_0
    return-void
.end method

.method public setShortcutMenuManager(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer;->cqb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d;

    return-void
.end method

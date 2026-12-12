.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;
.super Landroid/widget/RelativeLayout;
.source "QuickMenuContainer.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;
.implements Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;
.implements Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;
.implements Ldef/bij;


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuContainer"


# instance fields
.field private coH:Landroid/support/v7/widget/RecyclerView;

.field private coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

.field private coJ:Landroid/view/View;

.field private coK:Landroid/widget/ImageView;

.field private coL:Z

.field private coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

.field private coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

.field private coO:I

.field private coP:[I

.field private coQ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

.field private coR:Ljava/lang/Runnable;

.field private coS:Ljava/lang/Runnable;

.field private mAnimator:Landroid/animation/Animator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 34
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coL:Z

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coO:I

    const/4 p1, 0x2

    .line 38
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coP:[I

    .line 46
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 34
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coL:Z

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coO:I

    const/4 p1, 0x2

    .line 38
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coP:[I

    .line 51
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 34
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coL:Z

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coO:I

    const/4 p1, 0x2

    .line 38
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coP:[I

    .line 56
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->init()V

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 1

    .line 87
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/launcher_settings/quick_menu_setting"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 88
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 2

    .line 181
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coQ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    if-eqz p1, :cond_0

    .line 182
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coQ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coQ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->akk()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;->ly(I)V

    :cond_0
    return-void
.end method

.method private akt()V
    .locals 2

    const/4 v0, 0x0

    .line 252
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setEditting(Z)V

    .line 253
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->dM(Z)V

    .line 254
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setVisibility(I)V

    .line 255
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Gc()V

    return-void
.end method

.method private aku()Z
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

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

.method private akv()V
    .locals 3

    const/4 v0, 0x0

    .line 305
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setEditting(Z)V

    .line 306
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->dM(Z)V

    .line 307
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 308
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$RRg55Gg8WBBAOiQxHoxDbKALwUU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$RRg55Gg8WBBAOiQxHoxDbKALwUU;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    .line 309
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$CA2P2QFy6wV7y8da-h8GpfzAGug;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$CA2P2QFy6wV7y8da-h8GpfzAGug;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    .line 310
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    .line 315
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Gc()V

    return-void
.end method

.method private synthetic akw()V
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coS:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 312
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coS:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private synthetic akx()V
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setVisibility(I)V

    return-void
.end method

.method private synthetic aky()V
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coR:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coR:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private synthetic akz()V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private bh()V
    .locals 2

    .line 297
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "QuickMenuContainer"

    const-string v1, "cancelAnimation: "

    .line 298
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 301
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    return-void
.end method

.method private synthetic d(ILjava/lang/Runnable;)V
    .locals 3

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coJ:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    const/4 v2, 0x1

    invoke-static {p1, v2, v0, v1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    .line 276
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method private dN(Z)V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    if-ne v0, v1, :cond_0

    return-void

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_1

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 130
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 133
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    :goto_0
    return-void
.end method

.method private dO(Z)V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    if-eq v0, v1, :cond_0

    return-void

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 143
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 144
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$2GXHZ63ombZ6b8bOB1JmcdFx8TQ;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$2GXHZ63ombZ6b8bOB1JmcdFx8TQ;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    .line 145
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 147
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 148
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private init()V
    .locals 0

    .line 60
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->abY()V

    .line 61
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aca()V

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->acf()V

    return-void
.end method

.method public static synthetic lambda$2GXHZ63ombZ6b8bOB1JmcdFx8TQ(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akz()V

    return-void
.end method

.method public static synthetic lambda$CA2P2QFy6wV7y8da-h8GpfzAGug(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akw()V

    return-void
.end method

.method public static synthetic lambda$L3Aw6yltJezqHqpm3HHex-qB_5k(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aky()V

    return-void
.end method

.method public static synthetic lambda$RRg55Gg8WBBAOiQxHoxDbKALwUU(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akx()V

    return-void
.end method

.method public static synthetic lambda$VkzKNQz_c_O5g7RhPIk4Qh9Zv9U(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;ILjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->d(ILjava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic lambda$Z4yYoeKhWrdoDnP0aUIwLNFG-AI(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$mSdNoiZrbSarVvcCPfxtOutdfIw(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aU(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)V
    .locals 4

    .line 213
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coO:I

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coP:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p1, 0x1

    .line 218
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setEditting(Z)V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->dM(Z)V

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->akI()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    .line 221
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->getData()Ljava/util/List;

    move-result-object v3

    .line 220
    invoke-virtual {v1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->d(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->setData(Ljava/util/List;)V

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->getItemCount()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 223
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->akH()I

    move-result v1

    rem-int v1, v0, v1

    sub-int/2addr v0, v1

    .line 224
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {v1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)I

    move-result p2

    add-int/2addr v0, p2

    .line 225
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setTranslationX(F)V

    .line 226
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setAlpha(F)V

    .line 227
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setVisibility(I)V

    .line 228
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coP:[I

    aget p1, v2, p1

    invoke-virtual {p2, v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->scrollToPositionWithOffset(II)V

    .line 229
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 230
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 231
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    .line 232
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    .line 233
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$L3Aw6yltJezqHqpm3HHex-qB_5k;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$L3Aw6yltJezqHqpm3HHex-qB_5k;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    .line 234
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method public abY()V
    .locals 3

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setClipChildren(Z)V

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->layout_launcher_quick_menu:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 81
    sget v0, Lcom/android/launcher3/ba$j;->quick_menu_container_list:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 83
    sget v0, Lcom/android/launcher3/ba$j;->quick_menu_container_pool:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 85
    sget v0, Lcom/android/launcher3/ba$j;->quick_menu_container_mask:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coJ:Landroid/view/View;

    .line 86
    sget v0, Lcom/android/launcher3/ba$j;->iv_settings:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coK:Landroid/widget/ImageView;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$Z4yYoeKhWrdoDnP0aUIwLNFG-AI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$Z4yYoeKhWrdoDnP0aUIwLNFG-AI;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public aca()V
    .locals 4

    .line 93
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$a;)V

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    sget-object v1, Lcom/daimajia/swipe/util/Attributes$Mode;->Single:Lcom/daimajia/swipe/util/Attributes$Mode;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/daimajia/swipe/util/Attributes$Mode;)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$c;)V

    .line 97
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/support/v7/widget/RecyclerView;->getItemAnimator()Landroid/support/v7/widget/RecyclerView$ItemAnimator;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/support/v7/widget/RecyclerView$ItemAnimator;->setChangeDuration(J)V

    .line 100
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;->setListener(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView$a;)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->akI()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->ek(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->setData(Ljava/util/List;)V

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->akI()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->getData()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->d(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->setData(Ljava/util/List;)V

    const/16 v0, 0x8

    .line 108
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setVisibility(I)V

    const/4 v0, 0x1

    .line 109
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setFitsSystemWindows(Z)V

    .line 112
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akt()V

    return-void
.end method

.method public acf()V
    .locals 1

    .line 180
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$mSdNoiZrbSarVvcCPfxtOutdfIw;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$mSdNoiZrbSarVvcCPfxtOutdfIw;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public agG()V
    .locals 0

    .line 248
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akt()V

    return-void
.end method

.method public aks()Z
    .locals 1

    .line 204
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coL:Z

    return v0
.end method

.method public b(ILjava/lang/Runnable;)V
    .locals 2

    .line 268
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 271
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->bh()V

    const/4 v0, 0x0

    .line 272
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->setVisibility(I)V

    .line 273
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coJ:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 274
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$VkzKNQz_c_O5g7RhPIk4Qh9Zv9U;

    invoke-direct {v0, p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/-$$Lambda$QuickMenuContainer$VkzKNQz_c_O5g7RhPIk4Qh9Zv9U;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;ILjava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public c(ILjava/lang/Runnable;)V
    .locals 3

    .line 282
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aku()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 285
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->bh()V

    const/4 v0, 0x1

    .line 286
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->dO(Z)V

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Gc()V

    const/4 v0, 0x0

    .line 288
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coJ:Landroid/view/View;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    invoke-static {p1, v0, v1, v2, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b;->a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    .line 289
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->mAnimator:Landroid/animation/Animator;

    invoke-virtual {p1}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public fB(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getQuickMenuPoolView()Landroid/support/v7/widget/RecyclerView;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coI:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView;

    return-object v0
.end method

.method public getQuickMenuRecyclerView()Landroid/support/v7/widget/RecyclerView;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    return-object v0
.end method

.method public k(Landroid/view/ViewGroup;)V
    .locals 0

    const/4 p1, 0x1

    .line 155
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->dN(Z)V

    return-void
.end method

.method public l(Landroid/view/ViewGroup;)V
    .locals 5

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->Gd()Ljava/util/List;

    move-result-object v0

    .line 161
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v3, :cond_0

    .line 162
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coH:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, p1}, Landroid/support/v7/widget/RecyclerView;->indexOfChild(Landroid/view/View;)I

    move-result p1

    if-eq v0, p1, :cond_1

    :cond_0
    const/4 v2, 0x1

    :cond_1
    const-string p1, "QuickMenuContainer"

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onItemClose: hasOpenItem="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v2, :cond_2

    .line 165
    invoke-direct {p0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->dO(Z)V

    :cond_2
    return-void
.end method

.method public lA(I)V
    .locals 3

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coO:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coN:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->a(ILcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    .line 319
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->aks()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->akv()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onFinish()V
    .locals 0

    return-void
.end method

.method public onHide()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public setEditting(Z)V
    .locals 0

    .line 208
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coL:Z

    return-void
.end method

.method public setItemOperateCallback(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->setItemOperateCallback(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a$b;)V

    :cond_0
    return-void
.end method

.method public setPreviewState(Z)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coM:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a;->setPreviewState(Z)V

    if-eqz p1, :cond_0

    .line 118
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coJ:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setQuickMenuManager(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coQ:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d;

    return-void
.end method

.method public setQuickPoolClosedRunnable(Ljava/lang/Runnable;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coS:Ljava/lang/Runnable;

    return-void
.end method

.method public setQuickPoolOpenedRunnable(Ljava/lang/Runnable;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer;->coR:Ljava/lang/Runnable;

    return-void
.end method

.class public Ldef/azi;
.super Ldef/azg;
.source "ServantViewProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantViewProxy"

.field private static final ctA:I = 0x12c

.field private static final ctB:I = 0x12c

.field private static final ctz:J = 0x1f4L


# instance fields
.field private ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field private ctC:Ljava/lang/Runnable;

.field private ctD:Ljava/lang/Runnable;

.field private ctE:Ljava/lang/Runnable;

.field private ctF:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

.field private ctg:Lcom/android/launcher3/CellLayout;

.field private ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

.field private ctu:Z

.field private ctv:Z

.field private ctw:Landroid/view/View;

.field private ctx:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;

.field private cty:Z


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 70
    invoke-direct {p0, p1}, Ldef/azg;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Ldef/azi;->ctu:Z

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Ldef/azi;->ctv:Z

    .line 51
    new-instance v0, Ldef/azi$1;

    invoke-direct {v0, p0}, Ldef/azi$1;-><init>(Ldef/azi;)V

    iput-object v0, p0, Ldef/azi;->ctC:Ljava/lang/Runnable;

    .line 60
    new-instance v0, Ldef/azi$2;

    invoke-direct {v0, p0}, Ldef/azi$2;-><init>(Ldef/azi;)V

    iput-object v0, p0, Ldef/azi;->ctD:Ljava/lang/Runnable;

    .line 277
    new-instance v0, Ldef/azi$3;

    invoke-direct {v0, p0}, Ldef/azi$3;-><init>(Ldef/azi;)V

    iput-object v0, p0, Ldef/azi;->ctF:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    .line 71
    iput-object p1, p0, Ldef/azi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 72
    const-class p1, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    invoke-static {p1}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    iput-object p1, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    return-void
.end method

.method static synthetic a(Ldef/azi;)Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;
    .locals 0

    .line 32
    iget-object p0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    return-object p0
.end method

.method private amk()V
    .locals 2

    .line 187
    iget-object v0, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    if-nez v0, :cond_0

    return-void

    .line 190
    :cond_0
    iget-object v0, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getFullScreenWidgetLayer()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Ldef/azi;->ctx:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method private aml()V
    .locals 4

    .line 194
    iget-object v0, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    if-nez v0, :cond_0

    return-void

    .line 197
    :cond_0
    iget-object v0, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->getFullScreenWidgetLayer()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Ldef/azi;->ctx:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic b(Ldef/azi;)Lcom/mimikko/mimikkoui/launcher3/customization/a;
    .locals 0

    .line 32
    iget-object p0, p0, Ldef/azi;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-object p0
.end method

.method private synthetic br(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x4

    .line 230
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 231
    iget-object p1, p0, Ldef/azi;->ctD:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic c(Ldef/azi;)Lcom/android/launcher3/CellLayout;
    .locals 0

    .line 32
    iget-object p0, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    return-object p0
.end method

.method private d(Landroid/view/View;Z)V
    .locals 2

    if-eqz p1, :cond_3

    .line 202
    iget-object v0, p0, Ldef/azi;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_1

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 206
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_1
    const/4 v0, 0x0

    .line 209
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 211
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 213
    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 215
    :goto_0
    iget-object p1, p0, Ldef/azi;->ctC:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private e(Landroid/view/View;Z)V
    .locals 2

    if-eqz p1, :cond_3

    .line 219
    iget-object v0, p0, Ldef/azi;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    goto :goto_1

    .line 222
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 223
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_1
    if-eqz p2, :cond_2

    .line 226
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    iget-object v0, p0, Ldef/azi;->mContext:Landroid/content/Context;

    .line 227
    invoke-static {v0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0x12c

    .line 228
    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v0, Ldef/-$$Lambda$azi$nbbWMkopsvLNQiieZ1rnJ6WdZvM;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$azi$nbbWMkopsvLNQiieZ1rnJ6WdZvM;-><init>(Ldef/azi;Landroid/view/View;)V

    .line 229
    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    :cond_2
    const/4 p2, 0x4

    .line 234
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 235
    iget-object p2, p0, Ldef/azi;->mContext:Landroid/content/Context;

    invoke-static {p2}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 236
    iget-object p1, p0, Ldef/azi;->ctD:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private eC(Landroid/content/Context;)Z
    .locals 2

    .line 100
    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_servant_enable"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private synthetic ea(Z)V
    .locals 1

    .line 267
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Ldef/azi;->d(Landroid/view/View;Z)V

    const/4 p1, 0x0

    .line 268
    iput-object p1, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    const/4 p1, 0x0

    .line 269
    iput-boolean p1, p0, Ldef/azi;->ctv:Z

    return-void
.end method

.method public static synthetic lambda$OfJsm34HVCKJ-CZQSUU-sHWw1bM(Ldef/azi;Z)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/azi;->ea(Z)V

    return-void
.end method

.method public static synthetic lambda$nbbWMkopsvLNQiieZ1rnJ6WdZvM(Ldef/azi;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/azi;->br(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public D(FF)V
    .locals 0

    return-void
.end method

.method public dY(Z)V
    .locals 3
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30018
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string v0, "ServantViewProxy"

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hideServantView HIDE_SERVANT_VIEW animate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isNormalStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/azi;->ctu:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    iget-boolean v0, p0, Ldef/azi;->ctu:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/azi;->cty:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 246
    iput-boolean v0, p0, Ldef/azi;->ctu:Z

    .line 247
    iput-boolean v0, p0, Ldef/azi;->ctv:Z

    .line 248
    iget-object v0, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 250
    iput-object v0, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    .line 252
    :cond_0
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Ldef/azi;->e(Landroid/view/View;Z)V

    :cond_1
    return-void
.end method

.method public dZ(Z)V
    .locals 3
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30016
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    const-string v0, "ServantViewProxy"

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showServantView SHOW_SERVANT_VIEW animate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isNormalStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/azi;->ctu:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    iget-boolean v0, p0, Ldef/azi;->ctu:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Ldef/azi;->cty:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 262
    iput-boolean v0, p0, Ldef/azi;->ctu:Z

    .line 265
    iput-boolean v0, p0, Ldef/azi;->ctv:Z

    .line 266
    new-instance v0, Ldef/-$$Lambda$azi$OfJsm34HVCKJ-CZQSUU-sHWw1bM;

    invoke-direct {v0, p0, p1}, Ldef/-$$Lambda$azi$OfJsm34HVCKJ-CZQSUU-sHWw1bM;-><init>(Ldef/azi;Z)V

    iput-object v0, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    .line 271
    iget-object p1, p0, Ldef/azi;->ctE:Ljava/lang/Runnable;

    const-wide/16 v0, 0x1f4

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    :cond_0
    return-void
.end method

.method public j(Lcom/android/launcher3/CellLayout;)V
    .locals 4

    .line 77
    iput-object p1, p0, Ldef/azi;->ctg:Lcom/android/launcher3/CellLayout;

    .line 78
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    if-nez v0, :cond_0

    return-void

    .line 81
    :cond_0
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    iget-object v1, p0, Ldef/azi;->mContext:Landroid/content/Context;

    iget-object v2, p0, Ldef/azi;->ctF:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;->getServantView(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    .line 82
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    if-nez v0, :cond_1

    const-string p1, "ServantViewProxy"

    const-string v0, "can\'t create servant widget view by invoke."

    .line 83
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 86
    :cond_1
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getFullScreenWidgetLayer()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 87
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getFullScreenWidgetLayer()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Ldef/azi;->ctw:Landroid/view/View;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;

    iget-object v1, p0, Ldef/azi;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/azi;->ctx:Lcom/mimikko/mimikkoui/launcher3/customization/shadowlayer/ShadowLayerView;

    .line 91
    iget-object v0, p0, Ldef/azi;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/azi;->eC(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Ldef/azi;->cty:Z

    .line 92
    invoke-virtual {p0}, Ldef/azi;->refresh()V

    .line 94
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->requestLayout()V

    .line 95
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->invalidate()V

    .line 96
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 142
    invoke-direct {p0}, Ldef/azi;->amk()V

    .line 143
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;->onDestroy()V

    .line 146
    :cond_0
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 129
    iget-boolean v0, p0, Ldef/azi;->ctu:Z

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Ldef/azi;->ctD:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 116
    iget-object v0, p0, Ldef/azi;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Ldef/azi;->eC(Landroid/content/Context;)Z

    move-result v0

    .line 117
    iget-boolean v1, p0, Ldef/azi;->cty:Z

    if-eq v0, v1, :cond_0

    .line 118
    iput-boolean v0, p0, Ldef/azi;->cty:Z

    .line 119
    invoke-virtual {p0}, Ldef/azi;->refresh()V

    goto :goto_0

    .line 120
    :cond_0
    iget-boolean v0, p0, Ldef/azi;->cty:Z

    if-eqz v0, :cond_1

    .line 121
    iget-boolean v0, p0, Ldef/azi;->ctu:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ldef/azi;->ctv:Z

    if-nez v0, :cond_1

    .line 122
    iget-object v0, p0, Ldef/azi;->ctC:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method

.method public refresh()V
    .locals 2

    .line 169
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 172
    :cond_0
    iget-boolean v0, p0, Ldef/azi;->cty:Z

    if-eqz v0, :cond_2

    .line 173
    iget-boolean v0, p0, Ldef/azi;->ctu:Z

    if-eqz v0, :cond_1

    .line 174
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 176
    :cond_1
    invoke-virtual {p0}, Ldef/azi;->onResume()V

    .line 177
    invoke-direct {p0}, Ldef/azi;->amk()V

    .line 178
    invoke-direct {p0}, Ldef/azi;->aml()V

    goto :goto_0

    .line 180
    :cond_2
    invoke-virtual {p0}, Ldef/azi;->onPause()V

    .line 181
    iget-object v0, p0, Ldef/azi;->ctw:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 182
    invoke-direct {p0}, Ldef/azi;->amk()V

    :goto_0
    return-void
.end method

.method public setDefault()V
    .locals 1

    .line 161
    invoke-super {p0}, Ldef/azg;->setDefault()V

    .line 162
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Ldef/azi;->ctt:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewService;->setDefault()V

    :cond_0
    return-void
.end method

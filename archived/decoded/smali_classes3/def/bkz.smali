.class public Ldef/bkz;
.super Ljava/lang/Object;
.source "ServantViewPresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantViewPresenter"

.field public static final dhY:I = 0x1

.field public static final dhZ:I


# instance fields
.field private dia:Ldef/bkx;

.field private dib:Lcom/mimikko/live2d/view/Live2dView;

.field private dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

.field private did:Z

.field private die:Z

.field private dif:Lcom/mimikko/live2d/view/a$a;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Ldef/bkz;->did:Z

    .line 38
    iput-boolean v0, p0, Ldef/bkz;->die:Z

    .line 125
    new-instance v0, Ldef/bkz$1;

    invoke-direct {v0, p0}, Ldef/bkz$1;-><init>(Ldef/bkz;)V

    iput-object v0, p0, Ldef/bkz;->dif:Lcom/mimikko/live2d/view/a$a;

    .line 43
    iput-object p1, p0, Ldef/bkz;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Ldef/bkz;)Landroid/content/Context;
    .locals 0

    .line 25
    iget-object p0, p0, Ldef/bkz;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic b(Ldef/bkz;)Ldef/bkx;
    .locals 0

    .line 25
    iget-object p0, p0, Ldef/bkz;->dia:Ldef/bkx;

    return-object p0
.end method

.method static synthetic c(Ldef/bkz;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Ldef/bkz;->die:Z

    return p0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;)Landroid/view/View;
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 47
    iput-object p1, p0, Ldef/bkz;->dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    .line 48
    invoke-virtual {p0}, Ldef/bkz;->ayr()Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public atu()V
    .locals 0

    .line 87
    invoke-virtual {p0}, Ldef/bkz;->ays()V

    return-void
.end method

.method public ayr()Landroid/view/View;
    .locals 3

    const-string v0, "ServantViewPresenter"

    const-string v1, "in ServantUIService getOverlayView"

    .line 52
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Ldef/bkz;->ays()V

    .line 57
    new-instance v0, Ldef/bkx;

    iget-object v1, p0, Ldef/bkz;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bkx;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    .line 58
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    iget-object v1, p0, Ldef/bkz;->mContext:Landroid/content/Context;

    iget-object v2, p0, Ldef/bkz;->dif:Lcom/mimikko/live2d/view/a$a;

    invoke-virtual {v0, v1, v2}, Ldef/bkx;->a(Landroid/content/Context;Lcom/mimikko/live2d/view/a$a;)Lcom/mimikko/live2d/view/Live2dView;

    move-result-object v0

    iput-object v0, p0, Ldef/bkz;->dib:Lcom/mimikko/live2d/view/Live2dView;

    .line 59
    iget-object v0, p0, Ldef/bkz;->dib:Lcom/mimikko/live2d/view/Live2dView;

    return-object v0
.end method

.method public ays()V
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    invoke-virtual {v0}, Ldef/bkx;->Zh()V

    :cond_0
    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Ldef/bkz;->dib:Lcom/mimikko/live2d/view/Live2dView;

    .line 99
    iput-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    return-void
.end method

.method public h(Ljava/lang/Boolean;)V
    .locals 1

    .line 104
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 106
    iget-boolean p1, p0, Ldef/bkz;->did:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 108
    iput-boolean p1, p0, Ldef/bkz;->did:Z

    .line 110
    iget-object v0, p0, Ldef/bkz;->dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Ldef/bkz;->dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;->overlayTouchLock(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 118
    iput-boolean p1, p0, Ldef/bkz;->did:Z

    .line 119
    iget-object v0, p0, Ldef/bkz;->dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    if-eqz v0, :cond_1

    .line 120
    iget-object v0, p0, Ldef/bkz;->dic:Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantBindViewCallBack;->overlayTouchLock(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public jI(I)V
    .locals 1

    .line 63
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    invoke-virtual {v0, p1}, Ldef/bkx;->jI(I)V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 2

    const-string v0, "ServantViewPresenter"

    const-string v1, "in onPause servant ui"

    .line 78
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Ldef/bkz;->die:Z

    .line 80
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    invoke-virtual {v0}, Ldef/bkx;->onPause()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    const-string v0, "ServantViewPresenter"

    const-string v1, "in onResume servant ui"

    .line 69
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Ldef/bkz;->die:Z

    .line 71
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bkz;->dib:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Ldef/bkz;->dia:Ldef/bkx;

    iget-object v1, p0, Ldef/bkz;->dif:Lcom/mimikko/live2d/view/a$a;

    invoke-virtual {v0, v1}, Ldef/bkx;->b(Lcom/mimikko/live2d/view/a$a;)V

    :cond_0
    return-void
.end method

.method public setDefault()V
    .locals 0

    return-void
.end method

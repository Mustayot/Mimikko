.class public Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;
.super Ljava/lang/Object;
.source "FloatBallProviderImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/providers/IFloatBallProvider;


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatBallProviderImpl"

.field static final cfJ:Z = false


# instance fields
.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 50
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/ee;->v(Landroid/content/Context;)Z

    return-void
.end method

.method public static synthetic lambda$vkndT9ak5LZp6Fcg9oGwUqCAa08(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->a(Landroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public agO()Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->mDialog:Landroid/app/Dialog;

    const/4 v0, 0x0

    return v0
.end method

.method public b(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 86
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;-><init>(Landroid/content/Context;Z)V

    return-object p2
.end method

.method public dO(Landroid/content/Context;)Z
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dW(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public dP(Landroid/content/Context;)Z
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "FloatBallProviderImpl"

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "toggleFloatBall isFloatBallShown="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->dO(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ee;->check(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 44
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->agO()Z

    .line 45
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string v1, "\u63d0\u793a!"

    .line 47
    invoke-virtual {v0, v1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u60a8\u7684\u624b\u673a\u6ca1\u6709\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650\uff0c\u8bf7\u5f00\u542f\u540e\u518d\u8bd5"

    .line 48
    invoke-virtual {v0, v1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const-string v1, "\u73b0\u5728\u53bb\u5f00\u542f"

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$FloatBallProviderImpl$vkndT9ak5LZp6Fcg9oGwUqCAa08;

    invoke-direct {v2, p1}, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$FloatBallProviderImpl$vkndT9ak5LZp6Fcg9oGwUqCAa08;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const-string v0, "\u6682\u4e0d\u5f00\u542f"

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->mDialog:Landroid/app/Dialog;

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 55
    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 56
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->dO(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 57
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dV(Landroid/content/Context;)V

    goto :goto_0

    .line 59
    :cond_2
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dR(Landroid/content/Context;)V

    .line 61
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/FloatBallProviderImpl;->dO(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/g;->j(Landroid/content/Context;Z)V

    const/4 p1, 0x1

    return p1
.end method

.method public dQ(Landroid/content/Context;)I
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 76
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dQ(Landroid/content/Context;)I

    move-result p1

    return p1
.end method

.method public isEnable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public p(Landroid/view/View;I)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 91
    instance-of v0, p1, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    if-eqz v0, :cond_0

    .line 92
    check-cast p1, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setTintColor(I)V

    :cond_0
    return-void
.end method

.method public v(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 81
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/d;->v(Landroid/content/Context;I)V

    return-void
.end method

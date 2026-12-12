.class public Ldef/auc;
.super Ljava/lang/Object;
.source "Live2dHelper.java"

# interfaces
.implements Ldef/aua;


# static fields
.field private static final TAG:Ljava/lang/String; = "Live2dHelper"

.field private static bPo:Ldef/auc;


# instance fields
.field private bPp:Ldef/aua;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ldef/auc;

    invoke-direct {v0}, Ldef/auc;-><init>()V

    sput-object v0, Ldef/auc;->bPo:Ldef/auc;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Yt()Ldef/auc;
    .locals 1

    .line 23
    sget-object v0, Ldef/auc;->bPo:Ldef/auc;

    return-object v0
.end method


# virtual methods
.method public D(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 1

    .line 42
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 43
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0, p1}, Ldef/aua;->D(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p1
.end method

.method public a(Ldef/aua;)V
    .locals 0
    .param p1    # Ldef/aua;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Ldef/auc;->bPp:Ldef/aua;

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 50
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0, p1, p2, p3}, Ldef/aua;->c(Landroid/content/Context;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    const-string p1, "Live2dHelper"

    const-string p2, "doOrder: nothing done"

    .line 53
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public d(Landroid/content/Context;J)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 59
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0, p1, p2, p3}, Ldef/aua;->d(Landroid/content/Context;J)V

    :cond_0
    return-void
.end method

.method public eQ(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0, p1}, Ldef/aua;->eQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public eR(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 75
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0, p1}, Ldef/aua;->eR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    const-string v0, "sounds"

    const-string v1, "lipsync"

    .line 79
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".ogg"

    const-string v1, ".mtn"

    .line 80
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getAppContext()Landroid/content/Context;
    .locals 1

    .line 34
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Ldef/auc;->bPp:Ldef/aua;

    invoke-interface {v0}, Ldef/aua;->getAppContext()Landroid/content/Context;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

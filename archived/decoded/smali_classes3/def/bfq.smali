.class public Ldef/bfq;
.super Ljava/lang/Object;
.source "Analytics.java"

# interfaces
.implements Ldef/bfs;


# static fields
.field public static final cRK:I = 0x1

.field public static final cRL:I = 0x2

.field public static final cRM:I = 0x4

.field private static final cRN:Ldef/bfq;


# instance fields
.field private bRp:Z

.field private cRO:Ldef/bfs;

.field private cRP:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ldef/bfq;

    invoke-direct {v0}, Ldef/bfq;-><init>()V

    sput-object v0, Ldef/bfq;->cRN:Ldef/bfq;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Ldef/bfq;->bRp:Z

    return-void
.end method

.method public static atz()Ldef/bfq;
    .locals 1

    .line 27
    sget-object v0, Ldef/bfq;->cRN:Ldef/bfq;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 88
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->a(Ldef/bfr;)V

    :cond_0
    return-void
.end method

.method public a(Ldef/bfs;)V
    .locals 0

    .line 31
    iput-object p1, p0, Ldef/bfq;->cRO:Ldef/bfs;

    return-void
.end method

.method public a(Ldef/bft;)V
    .locals 1
    .param p1    # Ldef/bft;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 81
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->a(Ldef/bft;)V

    :cond_0
    return-void
.end method

.method public atA()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Ldef/bfq;->cRP:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ldef/bfr;)V
    .locals 1
    .param p1    # Ldef/bfr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 95
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->b(Ldef/bfr;)V

    :cond_0
    return-void
.end method

.method public getChannel(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 52
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    .line 53
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->getChannel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public hY(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ldef/bfq;->cRP:Ljava/lang/String;

    return-void
.end method

.method public isDebug()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Ldef/bfq;->bRp:Z

    return v0
.end method

.method public jL(I)V
    .locals 1

    .line 74
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->jL(I)V

    :cond_0
    return-void
.end method

.method public onPause(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 67
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/bfq;->isDebug()Z

    move-result v0

    if-nez v0, :cond_0

    .line 68
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->onPause(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onResume(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 60
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ldef/bfq;->isDebug()Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    iget-object v0, p0, Ldef/bfq;->cRO:Ldef/bfs;

    invoke-interface {v0, p1}, Ldef/bfs;->onResume(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public setDebug(Z)V
    .locals 0

    .line 39
    iput-boolean p1, p0, Ldef/bfq;->bRp:Z

    return-void
.end method

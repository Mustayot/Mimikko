.class public Ldef/atr;
.super Ljava/lang/Object;
.source "MRouter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/atr$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MRouter"


# instance fields
.field bKo:Ldef/atq;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    const-string v0, "def.ato"

    .line 25
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/atq;

    iput-object v0, p0, Ldef/atr;->bKo:Ldef/atq;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "MRouter"

    const-string v1, "MRouter: can not find "

    .line 27
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    new-instance v0, Ldef/atp;

    invoke-direct {v0}, Ldef/atp;-><init>()V

    iput-object v0, p0, Ldef/atr;->bKo:Ldef/atq;

    :goto_0
    return-void
.end method

.method synthetic constructor <init>(Ldef/atr$1;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ldef/atr;-><init>()V

    return-void
.end method

.method public static XL()Ldef/atr;
    .locals 1

    .line 40
    invoke-static {}, Ldef/atr$a;->XM()Ldef/atr;

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/app/Application;)V
    .locals 1

    .line 44
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    iget-object v0, v0, Ldef/atr;->bKo:Ldef/atq;

    invoke-interface {v0, p0}, Ldef/atq;->b(Landroid/app/Application;)V

    return-void
.end method

.method public static fg()V
    .locals 1

    .line 52
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    iget-object v0, v0, Ldef/atr;->bKo:Ldef/atq;

    invoke-interface {v0}, Ldef/atq;->fg()V

    return-void
.end method

.method public static fi()V
    .locals 1

    .line 48
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    iget-object v0, v0, Ldef/atr;->bKo:Ldef/atq;

    invoke-interface {v0}, Ldef/atq;->fi()V

    return-void
.end method


# virtual methods
.method public e(Ldef/att;)V
    .locals 1
    .param p1    # Ldef/att;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 73
    iget-object v0, p0, Ldef/atr;->bKo:Ldef/atq;

    invoke-interface {v0, p1}, Ldef/atq;->e(Ldef/att;)V

    return-void
.end method

.method public eA(Ljava/lang/String;)Ldef/att;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    new-instance v0, Ldef/att;

    invoke-direct {v0, p1}, Ldef/att;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 57
    :cond_0
    invoke-static {}, Ldef/bjm;->avp()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "MRouter build Parameter invalid!"

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 58
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "MRouter Parameter invalid!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public inject(Ljava/lang/Object;)V
    .locals 1

    .line 78
    iget-object v0, p0, Ldef/atr;->bKo:Ldef/atq;

    invoke-interface {v0, p1}, Ldef/atq;->inject(Ljava/lang/Object;)V

    return-void
.end method

.method public s(Landroid/net/Uri;)Ldef/att;
    .locals 2

    if-eqz p1, :cond_0

    .line 64
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Ldef/att;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ldef/att;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    return-object v0

    .line 65
    :cond_0
    invoke-static {}, Ldef/bjm;->avp()Ljava/lang/Throwable;

    move-result-object p1

    const-string v0, "MRouter build Parameter invalid!"

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 66
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "MRouter Parameter invalid!"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.class public Ldef/bgl;
.super Ljava/lang/Object;
.source "LogUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bgl$a;
    }
.end annotation


# static fields
.field private static cSL:Ldef/bgk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Ldef/bgl$a;

    invoke-direct {v0}, Ldef/bgl$a;-><init>()V

    sput-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/bgk;)V
    .locals 0
    .param p0    # Ldef/bgk;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 11
    sput-object p0, Ldef/bgl;->cSL:Ldef/bgk;

    return-void
.end method

.method public static aB(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x2

    .line 24
    invoke-static {p0, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 32
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1}, Ldef/bgk;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 44
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1}, Ldef/bgk;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 48
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1, p2}, Ldef/bgk;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 36
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1}, Ldef/bgk;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 28
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1}, Ldef/bgk;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 40
    sget-object v0, Ldef/bgl;->cSL:Ldef/bgk;

    invoke-interface {v0, p0, p1}, Ldef/bgk;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

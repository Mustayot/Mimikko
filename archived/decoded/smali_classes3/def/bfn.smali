.class public final Ldef/bfn;
.super Ljava/lang/Object;
.source "ThemeLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfn$a;
    }
.end annotation


# static fields
.field static cRJ:Ldef/bev;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ldef/bfn$a;

    invoke-direct {v0}, Ldef/bfn$a;-><init>()V

    sput-object v0, Ldef/bfn;->cRJ:Ldef/bev;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/bev;)V
    .locals 0
    .param p0    # Ldef/bev;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 16
    sput-object p0, Ldef/bfn;->cRJ:Ldef/bev;

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 21
    sget-object v0, Ldef/bfn;->cRJ:Ldef/bev;

    invoke-interface {v0, p0, p1}, Ldef/bev;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 33
    sget-object v0, Ldef/bfn;->cRJ:Ldef/bev;

    invoke-interface {v0, p0, p1}, Ldef/bev;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 37
    sget-object p2, Ldef/bfn;->cRJ:Ldef/bev;

    invoke-interface {p2, p0, p1}, Ldef/bev;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 25
    sget-object v0, Ldef/bfn;->cRJ:Ldef/bev;

    invoke-interface {v0, p0, p1}, Ldef/bev;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 29
    sget-object v0, Ldef/bfn;->cRJ:Ldef/bev;

    invoke-interface {v0, p0, p1}, Ldef/bev;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

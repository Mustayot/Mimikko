.class public Ldef/io$a;
.super Ljava/lang/Object;
.source "DoubleSupplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/jx;)Ldef/io;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jx<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/io;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 33
    invoke-static {p0, v0, v1}, Ldef/io$a;->a(Ldef/jx;D)Ldef/io;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jx;D)Ldef/io;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jx<",
            "Ljava/lang/Throwable;",
            ">;D)",
            "Ldef/io;"
        }
    .end annotation

    .line 48
    new-instance v0, Ldef/io$a$1;

    invoke-direct {v0, p0, p1, p2}, Ldef/io$a$1;-><init>(Ldef/jx;D)V

    return-object v0
.end method

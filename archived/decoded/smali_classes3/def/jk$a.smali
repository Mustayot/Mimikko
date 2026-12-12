.class public Ldef/jk$a;
.super Ljava/lang/Object;
.source "LongSupplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jk;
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

.method public static a(Ldef/kg;)Ldef/jk;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kg<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jk;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 33
    invoke-static {p0, v0, v1}, Ldef/jk$a;->a(Ldef/kg;J)Ldef/jk;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kg;J)Ldef/jk;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kg<",
            "Ljava/lang/Throwable;",
            ">;J)",
            "Ldef/jk;"
        }
    .end annotation

    .line 48
    new-instance v0, Ldef/jk$a$1;

    invoke-direct {v0, p0, p1, p2}, Ldef/jk$a$1;-><init>(Ldef/kg;J)V

    return-object v0
.end method

.class public Ldef/ij$a;
.super Ljava/lang/Object;
.source "Consumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ij;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ij;Ldef/ij;)Ldef/ij;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ij<",
            "-TT;>;",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/ij<",
            "TT;>;"
        }
    .end annotation

    .line 37
    new-instance v0, Ldef/ij$a$1;

    invoke-direct {v0, p0, p1}, Ldef/ij$a$1;-><init>(Ldef/ij;Ldef/ij;)V

    return-object v0
.end method

.method public static a(Ldef/jt;)Ldef/ij;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jt<",
            "-TT;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/ij<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 56
    invoke-static {p0, v0}, Ldef/ij$a;->a(Ldef/jt;Ldef/ij;)Ldef/ij;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jt;Ldef/ij;)Ldef/ij;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jt<",
            "-TT;",
            "Ljava/lang/Throwable;",
            ">;",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/ij<",
            "TT;>;"
        }
    .end annotation

    .line 72
    new-instance v0, Ldef/ij$a$2;

    invoke-direct {v0, p0, p1}, Ldef/ij$a$2;-><init>(Ldef/jt;Ldef/ij;)V

    return-object v0
.end method

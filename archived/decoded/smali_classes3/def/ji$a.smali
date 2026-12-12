.class public Ldef/ji$a;
.super Ljava/lang/Object;
.source "LongFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ji;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ke;)Ldef/ji;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ke<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/ji<",
            "TR;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 38
    invoke-static {p0, v0}, Ldef/ji$a;->a(Ldef/ke;Ljava/lang/Object;)Ldef/ji;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/ke;Ljava/lang/Object;)Ldef/ji;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ke<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;TR;)",
            "Ldef/ji<",
            "TR;>;"
        }
    .end annotation

    .line 54
    new-instance v0, Ldef/ji$a$1;

    invoke-direct {v0, p0, p1}, Ldef/ji$a$1;-><init>(Ldef/ke;Ljava/lang/Object;)V

    return-object v0
.end method

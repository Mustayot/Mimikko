.class public Ldef/ja$a;
.super Ljava/lang/Object;
.source "IntFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ja;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ka;)Ldef/ja;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ka<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/ja<",
            "TR;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 42
    invoke-static {p0, v0}, Ldef/ja$a;->a(Ldef/ka;Ljava/lang/Object;)Ldef/ja;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/ka;Ljava/lang/Object;)Ldef/ja;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ka<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;TR;)",
            "Ldef/ja<",
            "TR;>;"
        }
    .end annotation

    .line 58
    new-instance v0, Ldef/ja$a$1;

    invoke-direct {v0, p0, p1}, Ldef/ja$a$1;-><init>(Ldef/ka;Ljava/lang/Object;)V

    return-object v0
.end method

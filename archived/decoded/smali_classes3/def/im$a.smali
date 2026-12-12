.class public Ldef/im$a;
.super Ljava/lang/Object;
.source "DoubleFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/im;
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

.method public static a(Ldef/jv;)Ldef/im;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jv<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/im<",
            "TR;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 38
    invoke-static {p0, v0}, Ldef/im$a;->a(Ldef/jv;Ljava/lang/Object;)Ldef/im;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jv;Ljava/lang/Object;)Ldef/im;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jv<",
            "+TR;",
            "Ljava/lang/Throwable;",
            ">;TR;)",
            "Ldef/im<",
            "TR;>;"
        }
    .end annotation

    .line 54
    new-instance v0, Ldef/im$a$1;

    invoke-direct {v0, p0, p1}, Ldef/im$a$1;-><init>(Ldef/jv;Ljava/lang/Object;)V

    return-object v0
.end method

.class public Ldef/iz$a;
.super Ljava/lang/Object;
.source "IntConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/iz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/iz;Ldef/iz;)Ldef/iz;
    .locals 1

    .line 38
    new-instance v0, Ldef/iz$a$1;

    invoke-direct {v0, p0, p1}, Ldef/iz$a$1;-><init>(Ldef/iz;Ldef/iz;)V

    return-object v0
.end method

.method public static a(Ldef/jz;)Ldef/iz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jz<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/iz;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 57
    invoke-static {p0, v0}, Ldef/iz$a;->a(Ldef/jz;Ldef/iz;)Ldef/iz;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jz;Ldef/iz;)Ldef/iz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jz<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ldef/iz;",
            ")",
            "Ldef/iz;"
        }
    .end annotation

    .line 73
    new-instance v0, Ldef/iz$a$2;

    invoke-direct {v0, p0, p1}, Ldef/iz$a$2;-><init>(Ldef/jz;Ldef/iz;)V

    return-object v0
.end method

.class public Ldef/jh$a;
.super Ljava/lang/Object;
.source "LongConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jh;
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

.method public static a(Ldef/jh;Ldef/jh;)Ldef/jh;
    .locals 1

    .line 34
    new-instance v0, Ldef/jh$a$1;

    invoke-direct {v0, p0, p1}, Ldef/jh$a$1;-><init>(Ldef/jh;Ldef/jh;)V

    return-object v0
.end method

.method public static a(Ldef/kd;)Ldef/jh;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kd<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jh;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 53
    invoke-static {p0, v0}, Ldef/jh$a;->a(Ldef/kd;Ldef/jh;)Ldef/jh;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kd;Ldef/jh;)Ldef/jh;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kd<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ldef/jh;",
            ")",
            "Ldef/jh;"
        }
    .end annotation

    .line 69
    new-instance v0, Ldef/jh$a$2;

    invoke-direct {v0, p0, p1}, Ldef/jh$a$2;-><init>(Ldef/kd;Ldef/jh;)V

    return-object v0
.end method

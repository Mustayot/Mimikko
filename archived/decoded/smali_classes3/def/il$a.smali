.class public Ldef/il$a;
.super Ljava/lang/Object;
.source "DoubleConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/il;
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

.method public static a(Ldef/il;Ldef/il;)Ldef/il;
    .locals 1

    .line 34
    new-instance v0, Ldef/il$a$1;

    invoke-direct {v0, p0, p1}, Ldef/il$a$1;-><init>(Ldef/il;Ldef/il;)V

    return-object v0
.end method

.method public static a(Ldef/ju;)Ldef/il;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ju<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/il;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 53
    invoke-static {p0, v0}, Ldef/il$a;->a(Ldef/ju;Ldef/il;)Ldef/il;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/ju;Ldef/il;)Ldef/il;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ju<",
            "Ljava/lang/Throwable;",
            ">;",
            "Ldef/il;",
            ")",
            "Ldef/il;"
        }
    .end annotation

    .line 69
    new-instance v0, Ldef/il$a$2;

    invoke-direct {v0, p0, p1}, Ldef/il$a$2;-><init>(Ldef/ju;Ldef/il;)V

    return-object v0
.end method

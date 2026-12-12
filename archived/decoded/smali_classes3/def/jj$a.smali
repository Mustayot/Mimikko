.class public Ldef/jj$a;
.super Ljava/lang/Object;
.source "LongPredicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/jj;Ldef/jj;)Ldef/jj;
    .locals 1

    .line 33
    new-instance v0, Ldef/jj$a$1;

    invoke-direct {v0, p0, p1}, Ldef/jj$a$1;-><init>(Ldef/jj;Ldef/jj;)V

    return-object v0
.end method

.method public static a(Ldef/kf;)Ldef/jj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kf<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jj;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 100
    invoke-static {p0, v0}, Ldef/jj$a;->a(Ldef/kf;Z)Ldef/jj;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kf;Z)Ldef/jj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kf<",
            "Ljava/lang/Throwable;",
            ">;Z)",
            "Ldef/jj;"
        }
    .end annotation

    .line 115
    new-instance v0, Ldef/jj$a$5;

    invoke-direct {v0, p0, p1}, Ldef/jj$a$5;-><init>(Ldef/kf;Z)V

    return-object v0
.end method

.method public static b(Ldef/jj;Ldef/jj;)Ldef/jj;
    .locals 1

    .line 50
    new-instance v0, Ldef/jj$a$2;

    invoke-direct {v0, p0, p1}, Ldef/jj$a$2;-><init>(Ldef/jj;Ldef/jj;)V

    return-object v0
.end method

.method public static c(Ldef/jj;Ldef/jj;)Ldef/jj;
    .locals 1

    .line 67
    new-instance v0, Ldef/jj$a$3;

    invoke-direct {v0, p0, p1}, Ldef/jj$a$3;-><init>(Ldef/jj;Ldef/jj;)V

    return-object v0
.end method

.method public static k(Ldef/jj;)Ldef/jj;
    .locals 1

    .line 83
    new-instance v0, Ldef/jj$a$4;

    invoke-direct {v0, p0}, Ldef/jj$a$4;-><init>(Ldef/jj;)V

    return-object v0
.end method

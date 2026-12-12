.class public Ldef/jb$a;
.super Ljava/lang/Object;
.source "IntPredicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/jb;Ldef/jb;)Ldef/jb;
    .locals 1

    .line 30
    new-instance v0, Ldef/jb$a$1;

    invoke-direct {v0, p0, p1}, Ldef/jb$a$1;-><init>(Ldef/jb;Ldef/jb;)V

    return-object v0
.end method

.method public static a(Ldef/kb;)Ldef/jb;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kb<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jb;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 97
    invoke-static {p0, v0}, Ldef/jb$a;->a(Ldef/kb;Z)Ldef/jb;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kb;Z)Ldef/jb;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kb<",
            "Ljava/lang/Throwable;",
            ">;Z)",
            "Ldef/jb;"
        }
    .end annotation

    .line 112
    new-instance v0, Ldef/jb$a$5;

    invoke-direct {v0, p0, p1}, Ldef/jb$a$5;-><init>(Ldef/kb;Z)V

    return-object v0
.end method

.method public static b(Ldef/jb;Ldef/jb;)Ldef/jb;
    .locals 1

    .line 47
    new-instance v0, Ldef/jb$a$2;

    invoke-direct {v0, p0, p1}, Ldef/jb$a$2;-><init>(Ldef/jb;Ldef/jb;)V

    return-object v0
.end method

.method public static c(Ldef/jb;Ldef/jb;)Ldef/jb;
    .locals 1

    .line 64
    new-instance v0, Ldef/jb$a$3;

    invoke-direct {v0, p0, p1}, Ldef/jb$a$3;-><init>(Ldef/jb;Ldef/jb;)V

    return-object v0
.end method

.method public static k(Ldef/jb;)Ldef/jb;
    .locals 1

    .line 80
    new-instance v0, Ldef/jb$a$4;

    invoke-direct {v0, p0}, Ldef/jb$a$4;-><init>(Ldef/jb;)V

    return-object v0
.end method

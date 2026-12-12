.class public Ldef/in$a;
.super Ljava/lang/Object;
.source "DoublePredicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/in;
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

.method public static a(Ldef/in;Ldef/in;)Ldef/in;
    .locals 1

    .line 33
    new-instance v0, Ldef/in$a$1;

    invoke-direct {v0, p0, p1}, Ldef/in$a$1;-><init>(Ldef/in;Ldef/in;)V

    return-object v0
.end method

.method public static a(Ldef/jw;)Ldef/in;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jw<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/in;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 100
    invoke-static {p0, v0}, Ldef/in$a;->a(Ldef/jw;Z)Ldef/in;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jw;Z)Ldef/in;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jw<",
            "Ljava/lang/Throwable;",
            ">;Z)",
            "Ldef/in;"
        }
    .end annotation

    .line 115
    new-instance v0, Ldef/in$a$5;

    invoke-direct {v0, p0, p1}, Ldef/in$a$5;-><init>(Ldef/jw;Z)V

    return-object v0
.end method

.method public static b(Ldef/in;Ldef/in;)Ldef/in;
    .locals 1

    .line 50
    new-instance v0, Ldef/in$a$2;

    invoke-direct {v0, p0, p1}, Ldef/in$a$2;-><init>(Ldef/in;Ldef/in;)V

    return-object v0
.end method

.method public static c(Ldef/in;Ldef/in;)Ldef/in;
    .locals 1

    .line 67
    new-instance v0, Ldef/in$a$3;

    invoke-direct {v0, p0, p1}, Ldef/in$a$3;-><init>(Ldef/in;Ldef/in;)V

    return-object v0
.end method

.method public static k(Ldef/in;)Ldef/in;
    .locals 1

    .line 83
    new-instance v0, Ldef/in$a$4;

    invoke-direct {v0, p0}, Ldef/in$a$4;-><init>(Ldef/in;)V

    return-object v0
.end method

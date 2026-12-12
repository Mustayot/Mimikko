.class public Ldef/jr$a;
.super Ljava/lang/Object;
.source "Predicate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jr;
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

.method public static a(Ldef/jr;Ldef/jr;)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 33
    new-instance v0, Ldef/jr$a$1;

    invoke-direct {v0, p0, p1}, Ldef/jr$a$1;-><init>(Ldef/jr;Ldef/jr;)V

    return-object v0
.end method

.method public static a(Ldef/kh;)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kh<",
            "-TT;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 117
    invoke-static {p0, v0}, Ldef/jr$a;->a(Ldef/kh;Z)Ldef/jr;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kh;Z)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kh<",
            "-TT;",
            "Ljava/lang/Throwable;",
            ">;Z)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 132
    new-instance v0, Ldef/jr$a$6;

    invoke-direct {v0, p0, p1}, Ldef/jr$a$6;-><init>(Ldef/kh;Z)V

    return-object v0
.end method

.method public static b(Ldef/jr;Ldef/jr;)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 51
    new-instance v0, Ldef/jr$a$2;

    invoke-direct {v0, p0, p1}, Ldef/jr$a$2;-><init>(Ldef/jr;Ldef/jr;)V

    return-object v0
.end method

.method public static c(Ldef/jr;Ldef/jr;)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 69
    new-instance v0, Ldef/jr$a$3;

    invoke-direct {v0, p0, p1}, Ldef/jr$a$3;-><init>(Ldef/jr;Ldef/jr;)V

    return-object v0
.end method

.method public static m(Ldef/jr;)Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 86
    new-instance v0, Ldef/jr$a$4;

    invoke-direct {v0, p0}, Ldef/jr$a$4;-><init>(Ldef/jr;)V

    return-object v0
.end method

.method public static vn()Ldef/jr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/jr<",
            "TT;>;"
        }
    .end annotation

    .line 101
    new-instance v0, Ldef/jr$a$5;

    invoke-direct {v0}, Ldef/jr$a$5;-><init>()V

    return-object v0
.end method

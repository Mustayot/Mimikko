.class public Ldef/js$a;
.super Ljava/lang/Object;
.source "Supplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/js;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/ki;Ljava/lang/Object;)Ldef/js;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ki<",
            "+TT;",
            "Ljava/lang/Throwable;",
            ">;TT;)",
            "Ldef/js<",
            "TT;>;"
        }
    .end annotation

    .line 49
    new-instance v0, Ldef/js$a$1;

    invoke-direct {v0, p0, p1}, Ldef/js$a$1;-><init>(Ldef/ki;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static b(Ldef/ki;)Ldef/js;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ki<",
            "+TT;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/js<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 33
    invoke-static {p0, v0}, Ldef/js$a;->a(Ldef/ki;Ljava/lang/Object;)Ldef/js;

    move-result-object p0

    return-object p0
.end method

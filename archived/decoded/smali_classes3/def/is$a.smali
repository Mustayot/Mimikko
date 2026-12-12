.class public Ldef/is$a;
.super Ljava/lang/Object;
.source "Function.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/is;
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

.method public static a(Ldef/jy;Ljava/lang/Object;)Ldef/is;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jy<",
            "-TT;+TR;",
            "Ljava/lang/Throwable;",
            ">;TR;)",
            "Ldef/is<",
            "TT;TR;>;"
        }
    .end annotation

    .line 99
    new-instance v0, Ldef/is$a$2;

    invoke-direct {v0, p0, p1}, Ldef/is$a$2;-><init>(Ldef/jy;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static b(Ldef/is;Ldef/is;)Ldef/is;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            "T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TR;>;",
            "Ldef/is<",
            "-TV;+TT;>;)",
            "Ldef/is<",
            "TV;TR;>;"
        }
    .end annotation

    .line 41
    invoke-static {p1, p0}, Ldef/is$a;->c(Ldef/is;Ldef/is;)Ldef/is;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ldef/is;Ldef/is;)Ldef/is;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TR;>;",
            "Ldef/is<",
            "-TR;+TV;>;)",
            "Ldef/is<",
            "TT;TV;>;"
        }
    .end annotation

    .line 61
    new-instance v0, Ldef/is$a$1;

    invoke-direct {v0, p1, p0}, Ldef/is$a$1;-><init>(Ldef/is;Ldef/is;)V

    return-object v0
.end method

.method public static c(Ldef/jy;)Ldef/is;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jy<",
            "-TT;+TR;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/is<",
            "TT;TR;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 82
    invoke-static {p0, v0}, Ldef/is$a;->a(Ldef/jy;Ljava/lang/Object;)Ldef/is;

    move-result-object p0

    return-object p0
.end method

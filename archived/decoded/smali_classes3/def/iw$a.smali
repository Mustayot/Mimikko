.class public Ldef/iw$a;
.super Ljava/lang/Object;
.source "IndexedFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/iw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static s(Ldef/is;)Ldef/iw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TR;>;)",
            "Ldef/iw<",
            "TT;TR;>;"
        }
    .end annotation

    .line 39
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    new-instance v0, Ldef/iw$a$1;

    invoke-direct {v0, p0}, Ldef/iw$a$1;-><init>(Ldef/is;)V

    return-object v0
.end method

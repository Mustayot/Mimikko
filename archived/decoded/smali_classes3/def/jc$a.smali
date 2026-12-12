.class public Ldef/jc$a;
.super Ljava/lang/Object;
.source "IntSupplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jc;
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

.method public static a(Ldef/kc;)Ldef/jc;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kc<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/jc;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 34
    invoke-static {p0, v0}, Ldef/jc$a;->a(Ldef/kc;I)Ldef/jc;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/kc;I)Ldef/jc;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kc<",
            "Ljava/lang/Throwable;",
            ">;I)",
            "Ldef/jc;"
        }
    .end annotation

    .line 49
    new-instance v0, Ldef/jc$a$1;

    invoke-direct {v0, p0, p1}, Ldef/jc$a$1;-><init>(Ldef/kc;I)V

    return-object v0
.end method

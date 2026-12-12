.class Ldef/mj$b;
.super Ldef/mk;
.source "AttributeStrategy.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/mj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/mk<",
        "Ldef/mj$a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ldef/mk;-><init>()V

    return-void
.end method


# virtual methods
.method f(IILandroid/graphics/Bitmap$Config;)Ldef/mj$a;
    .locals 1

    .line 68
    invoke-virtual {p0}, Ldef/mj$b;->yd()Ldef/mt;

    move-result-object v0

    check-cast v0, Ldef/mj$a;

    .line 69
    invoke-virtual {v0, p1, p2, p3}, Ldef/mj$a;->e(IILandroid/graphics/Bitmap$Config;)V

    return-object v0
.end method

.method protected yb()Ldef/mj$a;
    .locals 1

    .line 75
    new-instance v0, Ldef/mj$a;

    invoke-direct {v0, p0}, Ldef/mj$a;-><init>(Ldef/mj$b;)V

    return-object v0
.end method

.method protected synthetic yc()Ldef/mt;
    .locals 1

    .line 65
    invoke-virtual {p0}, Ldef/mj$b;->yb()Ldef/mj$a;

    move-result-object v0

    return-object v0
.end method

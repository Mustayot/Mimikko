.class Ldef/mv$b;
.super Ldef/mk;
.source "SizeConfigStrategy.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/mv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/mk<",
        "Ldef/mv$a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 178
    invoke-direct {p0}, Ldef/mk;-><init>()V

    return-void
.end method


# virtual methods
.method public d(ILandroid/graphics/Bitmap$Config;)Ldef/mv$a;
    .locals 1

    .line 181
    invoke-virtual {p0}, Ldef/mv$b;->yd()Ldef/mt;

    move-result-object v0

    check-cast v0, Ldef/mv$a;

    .line 182
    invoke-virtual {v0, p1, p2}, Ldef/mv$a;->c(ILandroid/graphics/Bitmap$Config;)V

    return-object v0
.end method

.method protected synthetic yc()Ldef/mt;
    .locals 1

    .line 177
    invoke-virtual {p0}, Ldef/mv$b;->yl()Ldef/mv$a;

    move-result-object v0

    return-object v0
.end method

.method protected yl()Ldef/mv$a;
    .locals 1

    .line 188
    new-instance v0, Ldef/mv$a;

    invoke-direct {v0, p0}, Ldef/mv$a;-><init>(Ldef/mv$b;)V

    return-object v0
.end method

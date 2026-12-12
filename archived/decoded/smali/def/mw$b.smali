.class Ldef/mw$b;
.super Ldef/mk;
.source "SizeStrategy.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/mw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/mk<",
        "Ldef/mw$a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 111
    invoke-direct {p0}, Ldef/mk;-><init>()V

    return-void
.end method


# virtual methods
.method public cz(I)Ldef/mw$a;
    .locals 1

    .line 114
    invoke-super {p0}, Ldef/mk;->yd()Ldef/mt;

    move-result-object v0

    check-cast v0, Ldef/mw$a;

    .line 115
    invoke-virtual {v0, p1}, Ldef/mw$a;->init(I)V

    return-object v0
.end method

.method protected synthetic yc()Ldef/mt;
    .locals 1

    .line 110
    invoke-virtual {p0}, Ldef/mw$b;->ym()Ldef/mw$a;

    move-result-object v0

    return-object v0
.end method

.method protected ym()Ldef/mw$a;
    .locals 1

    .line 121
    new-instance v0, Ldef/mw$a;

    invoke-direct {v0, p0}, Ldef/mw$a;-><init>(Ldef/mw$b;)V

    return-object v0
.end method

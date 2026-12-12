.class public Ldef/as;
.super Ldef/ak;
.source "TextKeyframeAnimation.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ak<",
        "Ldef/bb;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/dp<",
            "Ldef/bb;",
            ">;>;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1}, Ldef/ak;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method synthetic a(Ldef/dp;F)Ljava/lang/Object;
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2}, Ldef/as;->h(Ldef/dp;F)Ldef/bb;

    move-result-object p1

    return-object p1
.end method

.method h(Ldef/dp;F)Ldef/bb;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dp<",
            "Ldef/bb;",
            ">;F)",
            "Ldef/bb;"
        }
    .end annotation

    .line 14
    iget-object p1, p1, Ldef/dp;->ln:Ljava/lang/Object;

    check-cast p1, Ldef/bb;

    return-object p1
.end method

.class public Ldef/dw;
.super Ldef/dy;
.source "LottieRelativeIntegerValueCallback.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/dy<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ldef/dy;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Ldef/dq;)Ljava/lang/Object;
    .locals 0

    .line 9
    invoke-virtual {p0, p1}, Ldef/dw;->d(Ldef/dq;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/dq;)Ljava/lang/Integer;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dq<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    .line 14
    invoke-virtual {p1}, Ldef/dq;->ed()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 15
    invoke-virtual {p1}, Ldef/dq;->ee()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 16
    invoke-virtual {p1}, Ldef/dq;->eg()F

    move-result v2

    .line 13
    invoke-static {v0, v1, v2}, Ldef/dm;->lerp(IIF)I

    move-result v0

    .line 18
    invoke-virtual {p0, p1}, Ldef/dw;->e(Ldef/dq;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr v0, p1

    .line 19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/dq;)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/dq<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    .line 26
    iget-object p1, p0, Ldef/dw;->value:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 30
    iget-object p1, p0, Ldef/dw;->value:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    return-object p1

    .line 27
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You must provide a static value in the constructor , call setValue, or override getValue."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

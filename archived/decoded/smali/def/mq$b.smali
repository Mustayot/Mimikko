.class final Ldef/mq$b;
.super Ldef/mk;
.source "LruArrayPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/mq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/mk<",
        "Ldef/mq$a;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Ldef/mk;-><init>()V

    return-void
.end method


# virtual methods
.method f(ILjava/lang/Class;)Ldef/mq$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;)",
            "Ldef/mq$a;"
        }
    .end annotation

    .line 229
    invoke-virtual {p0}, Ldef/mq$b;->yd()Ldef/mt;

    move-result-object v0

    check-cast v0, Ldef/mq$a;

    .line 230
    invoke-virtual {v0, p1, p2}, Ldef/mq$a;->e(ILjava/lang/Class;)V

    return-object v0
.end method

.method protected synthetic yc()Ldef/mt;
    .locals 1

    .line 223
    invoke-virtual {p0}, Ldef/mq$b;->yh()Ldef/mq$a;

    move-result-object v0

    return-object v0
.end method

.method protected yh()Ldef/mq$a;
    .locals 1

    .line 236
    new-instance v0, Ldef/mq$a;

    invoke-direct {v0, p0}, Ldef/mq$a;-><init>(Ldef/mq$b;)V

    return-object v0
.end method

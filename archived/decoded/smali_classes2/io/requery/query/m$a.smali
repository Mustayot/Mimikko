.class Lio/requery/query/m$a;
.super Ljava/lang/Object;
.source "FieldExpression.java"

# interfaces
.implements Lio/requery/query/z;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/query/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/z<",
        "T",
        "L;",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final dFV:Lio/requery/query/Operator;

.field private final dFW:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "T",
            "L;"
        }
    .end annotation
.end field

.field private final dFX:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(T",
            "L;",
            "Lio/requery/query/Operator;",
            "TR;)V"
        }
    .end annotation

    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 394
    iput-object p1, p0, Lio/requery/query/m$a;->dFW:Ljava/lang/Object;

    .line 395
    iput-object p2, p0, Lio/requery/query/m$a;->dFV:Lio/requery/query/Operator;

    .line 396
    iput-object p3, p0, Lio/requery/query/m$a;->dFX:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/f;)Ljava/lang/Object;
    .locals 0

    .line 387
    invoke-virtual {p0, p1}, Lio/requery/query/m$a;->c(Lio/requery/query/f;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public aHM()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()T",
            "L;"
        }
    .end annotation

    .line 431
    iget-object v0, p0, Lio/requery/query/m$a;->dFW:Ljava/lang/Object;

    return-object v0
.end method

.method public aHN()Lio/requery/query/Operator;
    .locals 1

    .line 421
    iget-object v0, p0, Lio/requery/query/m$a;->dFV:Lio/requery/query/Operator;

    return-object v0
.end method

.method public aHO()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 426
    iget-object v0, p0, Lio/requery/query/m$a;->dFX:Ljava/lang/Object;

    return-object v0
.end method

.method public aIg()Lio/requery/query/z;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/z<",
            "Lio/requery/query/z<",
            "T",
            "L;",
            "TR;>;",
            "Lio/requery/query/f<",
            "**>;>;"
        }
    .end annotation

    .line 415
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT:Lio/requery/query/Operator;

    new-instance v2, Lio/requery/query/af;

    invoke-direct {v2}, Lio/requery/query/af;-><init>()V

    invoke-direct {v0, p0, v1, v2}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic aIh()Ljava/lang/Object;
    .locals 1

    .line 387
    invoke-virtual {p0}, Lio/requery/query/m$a;->aIg()Lio/requery/query/z;

    move-result-object v0

    return-object v0
.end method

.method public synthetic b(Lio/requery/query/f;)Ljava/lang/Object;
    .locals 0

    .line 387
    invoke-virtual {p0, p1}, Lio/requery/query/m$a;->d(Lio/requery/query/f;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public c(Lio/requery/query/f;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)",
            "Lio/requery/query/z<",
            "Lio/requery/query/z<",
            "T",
            "L;",
            "TR;>;",
            "Lio/requery/query/f<",
            "**>;>;"
        }
    .end annotation

    .line 402
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->AND:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public d(Lio/requery/query/f;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/f<",
            "TV;*>;)",
            "Lio/requery/query/z<",
            "Lio/requery/query/z<",
            "T",
            "L;",
            "TR;>;",
            "Lio/requery/query/f<",
            "**>;>;"
        }
    .end annotation

    .line 409
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->OR:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 436
    instance-of v0, p1, Lio/requery/query/m$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 437
    check-cast p1, Lio/requery/query/m$a;

    .line 438
    iget-object v0, p0, Lio/requery/query/m$a;->dFW:Ljava/lang/Object;

    iget-object v2, p1, Lio/requery/query/m$a;->dFW:Ljava/lang/Object;

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/query/m$a;->dFV:Lio/requery/query/Operator;

    iget-object v2, p1, Lio/requery/query/m$a;->dFV:Lio/requery/query/Operator;

    .line 439
    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/query/m$a;->dFX:Ljava/lang/Object;

    iget-object p1, p1, Lio/requery/query/m$a;->dFX:Ljava/lang/Object;

    .line 440
    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x3

    .line 447
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/query/m$a;->dFW:Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/query/m$a;->dFX:Ljava/lang/Object;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/query/m$a;->dFV:Lio/requery/query/Operator;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

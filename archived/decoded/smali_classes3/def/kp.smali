.class public final Ldef/kp;
.super Ljava/lang/Object;
.source "Operators.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/Iterator;Ldef/ja;)[Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/ja<",
            "[TR;>;)[TR;"
        }
    .end annotation

    .line 23
    invoke-static {p0}, Ldef/kp;->c(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    .line 24
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v1, v0

    .line 26
    invoke-static {v1, v2}, Ldef/kn;->R(J)V

    const/4 v1, 0x0

    .line 29
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ldef/kn;->a(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    .line 30
    invoke-interface {p1, v0}, Ldef/ja;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 33
    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1
.end method

.method public static b(Ldef/kx$a;)[D
    .locals 3

    .line 54
    new-instance v0, Ldef/kr$a;

    invoke-direct {v0}, Ldef/kr$a;-><init>()V

    .line 55
    :goto_0
    invoke-virtual {p0}, Ldef/kx$a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    invoke-virtual {p0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/kr$a;->accept(D)V

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {v0}, Ldef/kr$a;->vt()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [D

    return-object p0
.end method

.method public static b(Ldef/kx$b;)[I
    .locals 2

    .line 38
    new-instance v0, Ldef/kr$b;

    invoke-direct {v0}, Ldef/kr$b;-><init>()V

    .line 39
    :goto_0
    invoke-virtual {p0}, Ldef/kx$b;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 40
    invoke-virtual {p0}, Ldef/kx$b;->nextInt()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/kr$b;->accept(I)V

    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {v0}, Ldef/kr$b;->vt()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method

.method public static b(Ldef/kx$c;)[J
    .locals 3

    .line 46
    new-instance v0, Ldef/kr$c;

    invoke-direct {v0}, Ldef/kr$c;-><init>()V

    .line 47
    :goto_0
    invoke-virtual {p0}, Ldef/kx$c;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 48
    invoke-virtual {p0}, Ldef/kx$c;->nextLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ldef/kr$c;->accept(J)V

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {v0}, Ldef/kr$c;->vt()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    return-object p0
.end method

.method public static c(Ljava/util/Iterator;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 15
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

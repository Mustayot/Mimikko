.class public Ldef/ib;
.super Ljava/lang/Object;
.source "Stream.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# static fields
.field private static final MATCH_ALL:I = 0x1

.field private static final aqT:I = 0x0

.field private static final aqU:I = 0x2


# instance fields
.field private final aqo:Ldef/kq;

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ldef/kq;Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kq;",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    .line 457
    new-instance v0, Ldef/kt;

    invoke-direct {v0, p2}, Ldef/kt;-><init>(Ljava/lang/Iterable;)V

    invoke-direct {p0, p1, v0}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-void
.end method

.method constructor <init>(Ldef/kq;Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kq;",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 461
    iput-object p1, p0, Ldef/ib;->aqo:Ldef/kq;

    .line 462
    iput-object p2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Iterable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TT;>;)V"
        }
    .end annotation

    .line 453
    new-instance v0, Ldef/kt;

    invoke-direct {v0, p1}, Ldef/kt;-><init>(Ljava/lang/Iterable;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1, v0}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-void
.end method

.method private constructor <init>(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 449
    invoke-direct {p0, v0, p1}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-void
.end method

.method public static a(Ldef/ib;Ldef/ib;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ib<",
            "+TT;>;",
            "Ldef/ib<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 288
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/bn;

    iget-object v2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    iget-object v3, p1, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v1, v2, v3}, Lcom/annimon/stream/operator/bn;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    .line 291
    invoke-static {p0, p1}, Ldef/ko;->a(Ljava/io/Closeable;Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/ib;->r(Ljava/lang/Runnable;)Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/ib;Ldef/ib;Ldef/id;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<F:",
            "Ljava/lang/Object;",
            "S:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ib<",
            "+TF;>;",
            "Ldef/ib<",
            "+TS;>;",
            "Ldef/id<",
            "-TF;-TS;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 339
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    iget-object p0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    iget-object p1, p1, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-static {p0, p1, p2}, Ldef/ib;->a(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/Object;Ldef/jr;Ldef/km;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/jr<",
            "-TT;>;",
            "Ldef/km<",
            "TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 267
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    invoke-static {p0, p2}, Ldef/ib;->a(Ljava/lang/Object;Ldef/km;)Ldef/ib;

    move-result-object p0

    invoke-virtual {p0, p1}, Ldef/ib;->f(Ldef/jr;)Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/Object;Ldef/km;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ldef/km<",
            "TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 241
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/bz;

    invoke-direct {v1, p0, p1}, Lcom/annimon/stream/operator/bz;-><init>(Ljava/lang/Object;Ldef/km;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static a(Ljava/util/Iterator;)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 59
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    new-instance v0, Ldef/ib;

    invoke-direct {v0, p0}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static a(Ljava/util/Iterator;Ljava/util/Iterator;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 312
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/bn;

    invoke-direct {v1, p0, p1}, Lcom/annimon/stream/operator/bn;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static a(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<F:",
            "Ljava/lang/Object;",
            "S:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TF;>;",
            "Ljava/util/Iterator<",
            "+TS;>;",
            "Ldef/id<",
            "-TF;-TS;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 368
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/cq;

    invoke-direct {v1, p0, p1, p2}, Lcom/annimon/stream/operator/cq;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method private a(Ldef/jr;I)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;I)Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ne p2, v1, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 2053
    :cond_2
    :goto_1
    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2054
    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 2070
    invoke-interface {p1, v3}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v3

    xor-int v4, v3, p2

    if-eqz v4, :cond_2

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    xor-int/lit8 p1, v2, 0x1

    return p1
.end method

.method public static af(II)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/ib<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 169
    invoke-static {p0, p1}, Ldef/hs;->ab(II)Ldef/hs;

    move-result-object p0

    invoke-virtual {p0}, Ldef/hs;->ud()Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static ag(II)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/ib<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 194
    invoke-static {p0, p1}, Ldef/hs;->ac(II)Ldef/hs;

    move-result-object p0

    invoke-virtual {p0}, Ldef/hs;->ud()Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ldef/ib;Ldef/ib;Ldef/id;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ib<",
            "+TT;>;",
            "Ldef/ib<",
            "+TT;>;",
            "Ldef/id<",
            "-TT;-TT;",
            "Lcom/annimon/stream/operator/ObjMerge$MergeResult;",
            ">;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 403
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    iget-object p0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    iget-object p1, p1, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-static {p0, p1, p2}, Ldef/ib;->b(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/util/Iterator;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 143
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/ib;->a(Ljava/util/Iterator;)Ldef/ib;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static b(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ljava/util/Iterator<",
            "+TT;>;",
            "Ldef/id<",
            "-TT;-TT;",
            "Lcom/annimon/stream/operator/ObjMerge$MergeResult;",
            ">;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 438
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/ObjMerge;

    invoke-direct {v1, p0, p1, p2}, Lcom/annimon/stream/operator/ObjMerge;-><init>(Ljava/util/Iterator;Ljava/util/Iterator;Ldef/id;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static varargs b([Ljava/lang/Object;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 85
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    array-length v0, p0

    if-nez v0, :cond_0

    .line 87
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    return-object p0

    .line 89
    :cond_0
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/bl;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/bl;-><init>([Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static c(Ljava/lang/Iterable;)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 72
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    new-instance v0, Ldef/ib;

    invoke-direct {v0, p0}, Ldef/ib;-><init>(Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static c([Ljava/lang/Object;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 116
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static d(Ljava/lang/Iterable;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "+TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 156
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static i(JJ)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ldef/ib<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 181
    invoke-static {p0, p1, p2, p3}, Ldef/ht;->e(JJ)Ldef/ht;

    move-result-object p0

    invoke-virtual {p0}, Ldef/ht;->ud()Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static i(Ljava/util/Map;)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;)",
            "Ldef/ib<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 46
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    new-instance v0, Ldef/ib;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ldef/ib;-><init>(Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static j(JJ)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ldef/ib<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 206
    invoke-static {p0, p1, p2, p3}, Ldef/ht;->f(JJ)Ldef/ht;

    move-result-object p0

    invoke-virtual {p0}, Ldef/ht;->ud()Ldef/ib;

    move-result-object p0

    return-object p0
.end method

.method public static j(Ljava/util/Map;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;)",
            "Ldef/ib<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 130
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static o(Ldef/js;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/js<",
            "TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 218
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    new-instance v0, Ldef/ib;

    new-instance v1, Lcom/annimon/stream/operator/by;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/by;-><init>(Ldef/js;)V

    invoke-direct {v0, v1}, Ldef/ib;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public static uX()Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 33
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object v0

    return-object v0
.end method

.method public static v(Ljava/lang/Object;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 103
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {v0}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public P(J)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 1438
    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object p1

    return-object p1

    .line 1440
    :cond_0
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ca;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/ca;-><init>(Ljava/util/Iterator;J)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0

    .line 1435
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "maxSize cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public Q(J)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-object p0

    .line 1467
    :cond_0
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cj;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/cj;-><init>(Ljava/util/Iterator;J)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0

    .line 1465
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "n cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(IILdef/iw;)Ldef/ib;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(II",
            "Ldef/iw<",
            "-TT;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 738
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cc;

    new-instance v3, Ldef/ks;

    iget-object v4, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v3, p1, p2, v4}, Ldef/ks;-><init>(IILjava/util/Iterator;)V

    invoke-direct {v2, v3, p3}, Lcom/annimon/stream/operator/cc;-><init>(Ldef/ks;Ldef/iw;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(IILdef/ix;)Ldef/ib;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 612
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bt;

    new-instance v3, Ldef/ks;

    iget-object v4, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v3, p1, p2, v4}, Ldef/ks;-><init>(IILjava/util/Iterator;)V

    invoke-direct {v2, v3, p3}, Lcom/annimon/stream/operator/bt;-><init>(Ldef/ks;Ldef/ix;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(Ldef/id;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/id<",
            "TT;TT;TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1167
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1168
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ch;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ch;-><init>(Ljava/util/Iterator;Ldef/id;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(Ldef/iw;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/iw<",
            "-TT;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 712
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->a(IILdef/iw;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/ix;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 585
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->a(IILdef/ix;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;Ldef/id;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Ldef/id<",
            "-TR;-TT;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 1195
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ci;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/ci;-><init>(Ljava/util/Iterator;Ljava/lang/Object;Ldef/id;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(IILjava/lang/Object;Ldef/iu;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(IITR;",
            "Ldef/iu<",
            "-TR;-TT;+TR;>;)TR;"
        }
    .end annotation

    .line 1594
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1595
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1596
    invoke-interface {p4, p1, p3, v0}, Ldef/iu;->a(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    add-int/2addr p1, p2

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public a(Ldef/hm;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/hm<",
            "-TT;TA;TR;>;)TR;"
        }
    .end annotation

    .line 1709
    invoke-interface {p1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v0

    invoke-interface {v0}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object v0

    .line 1710
    :goto_0
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1711
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1712
    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    .line 1714
    :cond_0
    invoke-interface {p1}, Ldef/hm;->tG()Ldef/is;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1715
    invoke-interface {p1}, Ldef/hm;->tG()Ldef/is;

    move-result-object p1

    invoke-interface {p1, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 1716
    :cond_1
    invoke-static {}, Ldef/hn;->tM()Ldef/is;

    move-result-object p1

    invoke-interface {p1, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/js;Ldef/ic;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/js<",
            "TR;>;",
            "Ldef/ic<",
            "TR;-TT;>;)TR;"
        }
    .end annotation

    .line 1689
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    .line 1690
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1691
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1692
    invoke-interface {p2, p1, v0}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public a(Ljava/lang/Object;Ldef/iu;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Ldef/iu<",
            "-TR;-TT;+TR;>;)TR;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1562
    invoke-virtual {p0, v0, v1, p1, p2}, Ldef/ib;->a(IILjava/lang/Object;Ldef/iu;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(IILdef/iv;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/iv<",
            "-TT;>;)V"
        }
    .end annotation

    .line 1507
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1508
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p3, p1, v0}, Ldef/iv;->d(ILjava/lang/Object;)V

    add-int/2addr p1, p2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ldef/iv;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/iv<",
            "-TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1492
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->a(IILdef/iv;)V

    return-void
.end method

.method public ah(II)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/ib<",
            "Ldef/hr<",
            "TT;>;>;"
        }
    .end annotation

    .line 888
    new-instance v0, Ldef/ib$2;

    invoke-direct {v0, p0}, Ldef/ib$2;-><init>(Ldef/ib;)V

    invoke-virtual {p0, p1, p2, v0}, Ldef/ib;->a(IILdef/iw;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public ai(II)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/ib<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    if-lez p1, :cond_1

    if-lez p2, :cond_0

    .line 1131
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ck;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/ck;-><init>(Ljava/util/Iterator;II)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0

    .line 1130
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "stepWidth cannot be zero or negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1129
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "windowSize cannot be zero or negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ldef/id;)Ldef/hv;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/id<",
            "TT;TT;TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1614
    :goto_0
    iget-object v2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1615
    iget-object v2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move-object v1, v2

    goto :goto_0

    .line 1620
    :cond_0
    invoke-interface {p1, v1, v2}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 1623
    invoke-static {v1}, Ldef/hv;->t(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public b(IILdef/ix;)Ldef/ib;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1263
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cp;

    new-instance v3, Ldef/ks;

    iget-object v4, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v3, p1, p2, v4}, Ldef/ks;-><init>(IILjava/util/Iterator;)V

    invoke-direct {v2, v3, p3}, Lcom/annimon/stream/operator/cp;-><init>(Ldef/ks;Ldef/ix;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public b(Ldef/ix;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1237
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->b(IILdef/ix;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Object;Ldef/id;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Ldef/id<",
            "-TR;-TT;+TR;>;)TR;"
        }
    .end annotation

    .line 1533
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1534
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1535
    invoke-interface {p2, p1, v0}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public bT(I)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    if-lez p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 1068
    :cond_0
    invoke-virtual {p0, v0, p1}, Ldef/ib;->ai(II)Ldef/ib;

    move-result-object p1

    new-instance v0, Ldef/ib$4;

    invoke-direct {v0, p0}, Ldef/ib$4;-><init>(Ldef/ib;)V

    invoke-virtual {p1, v0}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object p1

    return-object p1

    .line 1066
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "stepWidth cannot be zero or negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bU(I)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ldef/ib<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1095
    invoke-virtual {p0, p1, v0}, Ldef/ib;->ai(II)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public c(IILdef/ix;)Ldef/ib;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1339
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cn;

    new-instance v3, Ldef/ks;

    iget-object v4, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v3, p1, p2, v4}, Ldef/ks;-><init>(IILjava/util/Iterator;)V

    invoke-direct {v2, v3, p3}, Lcom/annimon/stream/operator/cn;-><init>(Ldef/ks;Ldef/ix;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public c(Ldef/ix;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1311
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->c(IILdef/ix;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 2

    .line 2039
    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 2040
    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 2041
    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    const/4 v1, 0x0

    iput-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public count()J
    .locals 4

    const-wide/16 v0, 0x0

    .line 1766
    :goto_0
    iget-object v2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1767
    iget-object v2, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public d(IILdef/ix;)Ldef/ib;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1408
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/br;

    new-instance v3, Ldef/ks;

    iget-object v4, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v3, p1, p2, v4}, Ldef/ks;-><init>(IILjava/util/Iterator;)V

    invoke-direct {v2, v3, p3}, Lcom/annimon/stream/operator/br;-><init>(Ldef/ks;Ldef/ix;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public d(Ldef/ix;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1382
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->d(IILdef/ix;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/jr;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 562
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bs;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bs;-><init>(Ljava/util/Iterator;Ldef/jr;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public d(Ldef/ja;)[Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ja<",
            "[TR;>;)[TR;"
        }
    .end annotation

    .line 1654
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-static {v0, p1}, Ldef/kp;->a(Ljava/util/Iterator;Ldef/ja;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public e(IILdef/ix;)Ldef/hv;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/hv<",
            "Ldef/hr<",
            "TT;>;>;"
        }
    .end annotation

    .line 1889
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1890
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1891
    invoke-interface {p3, p1, v0}, Ldef/ix;->e(ILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1892
    new-instance p2, Ldef/hr;

    invoke-direct {p2, p1, v0}, Ldef/hr;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Ldef/hv;->t(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/2addr p1, p2

    goto :goto_0

    .line 1896
    :cond_1
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/ix;)Ldef/hv;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ix<",
            "-TT;>;)",
            "Ldef/hv<",
            "Ldef/hr<",
            "TT;>;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1861
    invoke-virtual {p0, v0, v1, p1}, Ldef/ib;->e(IILdef/ix;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/ij;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1143
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cg;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cg;-><init>(Ljava/util/Iterator;Ldef/ij;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public e(Ldef/jr;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 626
    invoke-static {p1}, Ldef/jr$a;->m(Ldef/jr;)Ldef/jr;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/kj;)Ldef/hp;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/hp;"
        }
    .end annotation

    .line 781
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cd;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cd;-><init>(Ljava/util/Iterator;Ldef/kj;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public f(Ldef/kk;)Ldef/hs;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/hs;"
        }
    .end annotation

    .line 753
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ce;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ce;-><init>(Ljava/util/Iterator;Ldef/kk;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public f(Ldef/kl;)Ldef/ht;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/ht;"
        }
    .end annotation

    .line 767
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cf;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cf;-><init>(Ljava/util/Iterator;Ldef/kl;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public f(Ldef/jr;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1215
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/co;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/co;-><init>(Ljava/util/Iterator;Ldef/jr;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/ib<",
            "TT;>;TR;>;)TR;"
        }
    .end annotation

    .line 542
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/ij;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;)V"
        }
    .end annotation

    .line 1478
    :goto_0
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1479
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/ij;->accept(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public g(Ldef/jr;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1287
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cm;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cm;-><init>(Ljava/util/Iterator;Ldef/jr;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public h(Ldef/jr;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1360
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bq;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bq;-><init>(Ljava/util/Iterator;Ldef/jr;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public i(Ljava/util/Comparator;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 980
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cl;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cl;-><init>(Ljava/util/Iterator;Ljava/util/Comparator;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public i(Ldef/jr;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1793
    invoke-direct {p0, p1, v0}, Ldef/ib;->a(Ldef/jr;I)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .line 482
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    return-object v0
.end method

.method public j(Ljava/util/Comparator;)Ldef/hv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 1735
    invoke-static {p1}, Ldef/ie$a;->l(Ljava/util/Comparator;)Ldef/ie;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ib;->b(Ldef/id;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public j(Ldef/is;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 690
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/cb;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/cb;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public j(Ldef/jr;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1816
    invoke-direct {p0, p1, v0}, Ldef/ib;->a(Ldef/jr;I)Z

    move-result p1

    return p1
.end method

.method public k(Ljava/util/Comparator;)Ldef/hv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 1754
    invoke-static {p1}, Ldef/ie$a;->m(Ljava/util/Comparator;)Ldef/ie;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ib;->b(Ldef/id;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public k(Ldef/is;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+",
            "Ldef/ib<",
            "+TR;>;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 803
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bu;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bu;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public k(Ldef/jr;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)Z"
        }
    .end annotation

    const/4 v0, 0x2

    .line 1839
    invoke-direct {p0, p1, v0}, Ldef/ib;->a(Ldef/jr;I)Z

    move-result p1

    return p1
.end method

.method public l(Ldef/is;)Ldef/hs;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/is<",
            "-TT;+",
            "Ldef/hs;",
            ">;)",
            "Ldef/hs;"
        }
    .end annotation

    .line 818
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bw;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bw;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public m(Ldef/is;)Ldef/ht;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/is<",
            "-TT;+",
            "Ldef/ht;",
            ">;)",
            "Ldef/ht;"
        }
    .end annotation

    .line 833
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bx;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bx;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public n(Ldef/is;)Ldef/hp;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/is<",
            "-TT;+",
            "Ldef/hp;",
            ">;)",
            "Ldef/hp;"
        }
    .end annotation

    .line 848
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bv;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bv;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public o(Ldef/is;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 933
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bp;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bp;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public p(Ldef/is;)Ldef/ib;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R::",
            "Ljava/lang/Comparable<",
            "-TR;>;>(",
            "Ldef/is<",
            "-TT;+TR;>;)",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 1001
    invoke-static {p1}, Ldef/ho;->d(Ldef/is;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public p(Ljava/lang/Class;)Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<TT:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TTT;>;)",
            "Ldef/ib<",
            "TTT;>;"
        }
    .end annotation

    .line 641
    new-instance v0, Ldef/ib$1;

    invoke-direct {v0, p0, p1}, Ldef/ib$1;-><init>(Ldef/ib;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object p1

    return-object p1
.end method

.method public q(Ldef/is;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;)",
            "Ldef/ib<",
            "Ljava/util/Map$Entry<",
            "TK;",
            "Ljava/util/List<",
            "TT;>;>;>;"
        }
    .end annotation

    .line 1021
    invoke-static {p1}, Ldef/hn;->c(Ldef/is;)Ldef/hm;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ib;->a(Ldef/hm;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 1022
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ldef/ib;-><init>(Ldef/kq;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public r(Ldef/is;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TK;>;)",
            "Ldef/ib<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 1046
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bm;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bm;-><init>(Ljava/util/Iterator;Ldef/is;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public r(Ljava/lang/Runnable;)Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 2017
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2019
    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    if-nez v0, :cond_0

    .line 2020
    new-instance v0, Ldef/kq;

    invoke-direct {v0}, Ldef/kq;-><init>()V

    .line 2021
    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    goto :goto_0

    .line 2023
    :cond_0
    iget-object v0, p0, Ldef/ib;->aqo:Ldef/kq;

    .line 2024
    iget-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 2025
    invoke-static {v1, p1}, Ldef/ko;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 2027
    :goto_0
    new-instance p1, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {p1, v0, v1}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object p1
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 1635
    new-instance v0, Ldef/ib$5;

    invoke-direct {v0, p0}, Ldef/ib$5;-><init>(Ldef/ib;)V

    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/ja;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public uY()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 473
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    return-object v0
.end method

.method public uZ()Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 658
    invoke-static {}, Ldef/jr$a;->vn()Ldef/jr;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/ib;->d(Ldef/jr;)Ldef/ib;

    move-result-object v0

    return-object v0
.end method

.method public va()Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 670
    invoke-static {}, Ldef/jr$a;->vn()Ldef/jr;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/ib;->e(Ldef/jr;)Ldef/ib;

    move-result-object v0

    return-object v0
.end method

.method public vb()Ldef/ib;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "Ldef/hr<",
            "TT;>;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 867
    invoke-virtual {p0, v0, v1}, Ldef/ib;->ah(II)Ldef/ib;

    move-result-object v0

    return-object v0
.end method

.method public vc()Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 911
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ib;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bo;

    iget-object v3, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-direct {v2, v3}, Lcom/annimon/stream/operator/bo;-><init>(Ljava/util/Iterator;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public vd()Ldef/ib;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 952
    new-instance v0, Ldef/ib$3;

    invoke-direct {v0, p0}, Ldef/ib$3;-><init>(Ldef/ib;)V

    invoke-virtual {p0, v0}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object v0

    return-object v0
.end method

.method public ve()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 1670
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1671
    :goto_0
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1672
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public vf()Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 1909
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1910
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldef/hv;->t(Ljava/lang/Object;)Ldef/hv;

    move-result-object v0

    return-object v0

    .line 1912
    :cond_0
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object v0

    return-object v0
.end method

.method public vg()Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 1926
    new-instance v0, Ldef/ib$6;

    invoke-direct {v0, p0}, Ldef/ib$6;-><init>(Ldef/ib;)V

    invoke-virtual {p0, v0}, Ldef/ib;->b(Ldef/id;)Ldef/hv;

    move-result-object v0

    return-object v0
.end method

.method public vh()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 1959
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1960
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1961
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 1962
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Stream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1967
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Stream contains no element"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public vi()Ldef/hv;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 1995
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1996
    iget-object v0, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1997
    iget-object v1, p0, Ldef/ib;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2000
    invoke-static {v0}, Ldef/hv;->t(Ljava/lang/Object;)Ldef/hv;

    move-result-object v0

    return-object v0

    .line 1998
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Stream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2003
    :cond_1
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object v0

    return-object v0
.end method

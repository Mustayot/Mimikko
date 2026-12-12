.class public final Ldef/ho;
.super Ljava/lang/Object;
.source "ComparatorCompat.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final apZ:Ldef/ho;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ho<",
            "Ljava/lang/Comparable<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final aqa:Ldef/ho;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ho<",
            "Ljava/lang/Comparable<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-TT;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$1;

    invoke-direct {v1}, Ldef/ho$1;-><init>()V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    sput-object v0, Ldef/ho;->apZ:Ldef/ho;

    .line 27
    new-instance v0, Ldef/ho;

    .line 28
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    sput-object v0, Ldef/ho;->aqa:Ldef/ho;

    return-void
.end method

.method public constructor <init>(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)V"
        }
    .end annotation

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    iput-object p1, p0, Ldef/ho;->comparator:Ljava/util/Comparator;

    return-void
.end method

.method public static a(Ldef/is;Ljava/util/Comparator;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TU;>;",
            "Ljava/util/Comparator<",
            "-TU;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 107
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$3;

    invoke-direct {v1, p0, p1}, Ldef/ho$3;-><init>(Ldef/is;Ljava/util/Comparator;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static a(ZLjava/util/Comparator;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(Z",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 263
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$8;

    invoke-direct {v1, p0, p1}, Ldef/ho$8;-><init>(ZLjava/util/Comparator;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method static synthetic a(Ldef/ho;)Ljava/util/Comparator;
    .locals 0

    .line 15
    iget-object p0, p0, Ldef/ho;->comparator:Ljava/util/Comparator;

    return-object p0
.end method

.method public static a(Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "TT;>;)",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 65
    invoke-static {p0}, Ljava/util/Collections;->reverseOrder(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/util/Comparator;Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TT;>;",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 81
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    new-instance v0, Ldef/ho$2;

    invoke-direct {v0, p0, p1}, Ldef/ho$2;-><init>(Ljava/util/Comparator;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static b(Ljava/util/Comparator;)Ldef/ho;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 234
    invoke-static {v0, p0}, Ldef/ho;->a(ZLjava/util/Comparator;)Ldef/ho;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ldef/kj;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 201
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$7;

    invoke-direct {v1, p0}, Ldef/ho$7;-><init>(Ldef/kj;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static c(Ldef/kk;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 155
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$5;

    invoke-direct {v1, p0}, Ldef/ho$5;-><init>(Ldef/kk;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static c(Ldef/kl;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 178
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$6;

    invoke-direct {v1, p0}, Ldef/ho$6;-><init>(Ldef/kl;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static c(Ljava/util/Comparator;)Ldef/ho;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 258
    invoke-static {v0, p0}, Ldef/ho;->a(ZLjava/util/Comparator;)Ldef/ho;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ldef/is;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U::",
            "Ljava/lang/Comparable<",
            "-TU;>;>(",
            "Ldef/is<",
            "-TT;+TU;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 132
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$4;

    invoke-direct {v1, p0}, Ldef/ho$4;-><init>(Ldef/is;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static d(Ljava/util/Comparator;)Ldef/ho;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 286
    new-instance v0, Ldef/ho;

    invoke-direct {v0, p0}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static tW()Ldef/ho;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 38
    sget-object v0, Ldef/ho;->apZ:Ldef/ho;

    return-object v0
.end method

.method public static tX()Ldef/ho;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 50
    sget-object v0, Ldef/ho;->aqa:Ldef/ho;

    return-object v0
.end method

.method public static tY()Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 221
    invoke-static {v0, v1}, Ldef/ho;->a(ZLjava/util/Comparator;)Ldef/ho;

    move-result-object v0

    return-object v0
.end method

.method public static tZ()Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 245
    invoke-static {v0, v1}, Ldef/ho;->a(ZLjava/util/Comparator;)Ldef/ho;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public b(Ldef/is;Ljava/util/Comparator;)Ldef/ho;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TU;>;",
            "Ljava/util/Comparator<",
            "-TU;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 337
    invoke-static {p1, p2}, Ldef/ho;->a(Ldef/is;Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public comparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "TT;>;"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Ldef/ho;->comparator:Ljava/util/Comparator;

    return-object v0
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 399
    iget-object v0, p0, Ldef/ho;->comparator:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public d(Ldef/kj;)Ldef/ho;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 383
    invoke-static {p1}, Ldef/ho;->c(Ldef/kj;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/kk;)Ldef/ho;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 361
    invoke-static {p1}, Ldef/ho;->c(Ldef/kk;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/kl;)Ldef/ho;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 372
    invoke-static {p1}, Ldef/ho;->c(Ldef/kl;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/is;)Ldef/ho;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U::",
            "Ljava/lang/Comparable<",
            "-TU;>;>(",
            "Ldef/is<",
            "-TT;+TU;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 350
    invoke-static {p1}, Ldef/ho;->d(Ldef/is;)Ldef/ho;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public e(Ljava/util/Comparator;)Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT;>;)",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 314
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    new-instance v0, Ldef/ho;

    new-instance v1, Ldef/ho$9;

    invoke-direct {v1, p0, p1}, Ldef/ho$9;-><init>(Ldef/ho;Ljava/util/Comparator;)V

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public synthetic reversed()Ljava/util/Comparator;
    .locals 1

    .line 15
    invoke-virtual {p0}, Ldef/ho;->ua()Ldef/ho;

    move-result-object v0

    return-object v0
.end method

.method public synthetic thenComparing(Ljava/util/Comparator;)Ljava/util/Comparator;
    .locals 0

    .line 15
    invoke-virtual {p0, p1}, Ldef/ho;->e(Ljava/util/Comparator;)Ldef/ho;

    move-result-object p1

    return-object p1
.end method

.method public ua()Ldef/ho;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ho<",
            "TT;>;"
        }
    .end annotation

    .line 303
    new-instance v0, Ldef/ho;

    iget-object v1, p0, Ldef/ho;->comparator:Ljava/util/Comparator;

    invoke-static {v1}, Ljava/util/Collections;->reverseOrder(Ljava/util/Comparator;)Ljava/util/Comparator;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/ho;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

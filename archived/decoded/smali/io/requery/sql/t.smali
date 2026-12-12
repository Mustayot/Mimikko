.class public Lio/requery/sql/t;
.super Ljava/lang/Object;
.source "EntityDataStore.java"

# interfaces
.implements Lio/requery/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/t$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/a<",
        "TT;>;"
    }
.end annotation

.annotation runtime Ljavax/annotation/ParametersAreNonnullByDefault;
.end annotation


# instance fields
.field private final configuration:Lio/requery/sql/m;

.field private final dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final dHN:Lio/requery/sql/p;

.field private dHR:Lio/requery/sql/TransactionMode;

.field private final dIk:Lio/requery/meta/f;

.field private final dIl:Lio/requery/f;

.field private final dIm:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/sql/u<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final dIn:Lio/requery/util/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/b<",
            "Lio/requery/sql/EntityWriter<",
            "**>;>;"
        }
    .end annotation
.end field

.field private final dIo:Lio/requery/sql/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/j<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final dIp:Lio/requery/sql/k;

.field private final dIq:Lio/requery/sql/br;

.field private final dIr:Lio/requery/sql/bd;

.field private final dIs:Lio/requery/sql/bn;

.field private dIt:Lio/requery/sql/at;

.field private dIu:Lio/requery/sql/av$b;

.field private dIv:Ldef/bsd;

.field private dIw:Z

.field private dIx:Z

.field private final dIy:Lio/requery/sql/t$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/t<",
            "TT;>.a;"
        }
    .end annotation
.end field

.field private mapping:Lio/requery/sql/ak;

.field private platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Lio/requery/sql/m;)V
    .locals 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lio/requery/sql/t;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 137
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/t;->dIm:Lio/requery/util/b;

    .line 138
    new-instance v0, Lio/requery/util/b;

    invoke-direct {v0}, Lio/requery/util/b;-><init>()V

    iput-object v0, p0, Lio/requery/sql/t;->dIn:Lio/requery/util/b;

    .line 139
    invoke-interface {p1}, Lio/requery/sql/m;->aJK()Lio/requery/meta/f;

    move-result-object v0

    invoke-static {v0}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/f;

    iput-object v0, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    .line 140
    invoke-interface {p1}, Lio/requery/sql/m;->aJG()Lio/requery/sql/p;

    move-result-object v0

    invoke-static {v0}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/p;

    iput-object v0, p0, Lio/requery/sql/t;->dHN:Lio/requery/sql/p;

    .line 141
    invoke-interface {p1}, Lio/requery/sql/m;->aJJ()Lio/requery/sql/ak;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/t;->mapping:Lio/requery/sql/ak;

    .line 142
    invoke-interface {p1}, Lio/requery/sql/m;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/t;->platform:Lio/requery/sql/aq;

    .line 143
    invoke-interface {p1}, Lio/requery/sql/m;->aJS()Lio/requery/sql/TransactionMode;

    move-result-object v0

    iput-object v0, p0, Lio/requery/sql/t;->dHR:Lio/requery/sql/TransactionMode;

    .line 144
    iput-object p1, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    .line 145
    new-instance v0, Lio/requery/sql/k;

    invoke-interface {p1}, Lio/requery/sql/m;->aJR()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/requery/sql/k;-><init>(Ljava/util/Set;)V

    iput-object v0, p0, Lio/requery/sql/t;->dIp:Lio/requery/sql/k;

    .line 146
    new-instance v0, Lio/requery/sql/j;

    invoke-direct {v0}, Lio/requery/sql/j;-><init>()V

    iput-object v0, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    .line 148
    invoke-interface {p1}, Lio/requery/sql/m;->aJH()Lio/requery/f;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lio/requery/cache/a;

    invoke-direct {v0}, Lio/requery/cache/a;-><init>()V

    goto :goto_0

    .line 149
    :cond_0
    invoke-interface {p1}, Lio/requery/sql/m;->aJH()Lio/requery/f;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lio/requery/sql/t;->dIl:Lio/requery/f;

    .line 150
    invoke-interface {p1}, Lio/requery/sql/m;->aJQ()I

    move-result v0

    if-lez v0, :cond_1

    .line 152
    new-instance v1, Lio/requery/sql/at;

    invoke-direct {v1, v0}, Lio/requery/sql/at;-><init>(I)V

    iput-object v1, p0, Lio/requery/sql/t;->dIt:Lio/requery/sql/at;

    .line 155
    :cond_1
    iget-object v0, p0, Lio/requery/sql/t;->platform:Lio/requery/sql/aq;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/requery/sql/t;->mapping:Lio/requery/sql/ak;

    if-nez v0, :cond_2

    .line 156
    new-instance v0, Lio/requery/sql/ae;

    iget-object v1, p0, Lio/requery/sql/t;->platform:Lio/requery/sql/aq;

    invoke-direct {v0, v1}, Lio/requery/sql/ae;-><init>(Lio/requery/sql/aq;)V

    iput-object v0, p0, Lio/requery/sql/t;->mapping:Lio/requery/sql/ak;

    .line 158
    :cond_2
    new-instance v0, Lio/requery/sql/t$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/requery/sql/t$a;-><init>(Lio/requery/sql/t;Lio/requery/sql/t$1;)V

    iput-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    .line 159
    new-instance v0, Lio/requery/sql/bn;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1}, Lio/requery/sql/bn;-><init>(Lio/requery/sql/bb;)V

    iput-object v0, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    .line 160
    new-instance v0, Lio/requery/sql/br;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1}, Lio/requery/sql/br;-><init>(Lio/requery/sql/bb;)V

    iput-object v0, p0, Lio/requery/sql/t;->dIq:Lio/requery/sql/br;

    .line 161
    new-instance v0, Lio/requery/sql/bd;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1}, Lio/requery/sql/bd;-><init>(Lio/requery/sql/bb;)V

    iput-object v0, p0, Lio/requery/sql/t;->dIr:Lio/requery/sql/bd;

    .line 162
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 163
    invoke-interface {p1}, Lio/requery/sql/m;->aJV()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 164
    new-instance v1, Lio/requery/sql/ai;

    invoke-direct {v1}, Lio/requery/sql/ai;-><init>()V

    .line 165
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object v2, p0, Lio/requery/sql/t;->dIp:Lio/requery/sql/k;

    invoke-virtual {v2, v1}, Lio/requery/sql/k;->a(Lio/requery/sql/bj;)V

    .line 168
    :cond_3
    invoke-interface {p1}, Lio/requery/sql/m;->aJI()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 170
    invoke-interface {p1}, Lio/requery/sql/m;->aJI()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/sql/w;

    .line 171
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 174
    :cond_4
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    .line 175
    iget-object p1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lio/requery/sql/j;->go(Z)V

    .line 176
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/sql/w;

    .line 177
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/t;)V

    .line 178
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/s;)V

    .line 179
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/r;)V

    .line 180
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/u;)V

    .line 181
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/w;)V

    .line 182
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/v;)V

    .line 183
    iget-object v1, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    invoke-virtual {v1, v0}, Lio/requery/sql/j;->a(Lio/requery/proxy/x;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public constructor <init>(Ljavax/sql/DataSource;Lio/requery/meta/f;)V
    .locals 1

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/t;-><init>(Ljavax/sql/DataSource;Lio/requery/meta/f;Lio/requery/sql/ak;)V

    return-void
.end method

.method public constructor <init>(Ljavax/sql/DataSource;Lio/requery/meta/f;Lio/requery/sql/ak;)V
    .locals 1
    .param p3    # Lio/requery/sql/ak;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 125
    new-instance v0, Lio/requery/sql/n;

    invoke-direct {v0, p1, p2}, Lio/requery/sql/n;-><init>(Ljavax/sql/CommonDataSource;Lio/requery/meta/f;)V

    .line 126
    invoke-virtual {v0, p3}, Lio/requery/sql/n;->a(Lio/requery/sql/ak;)Lio/requery/sql/n;

    move-result-object p1

    .line 127
    invoke-virtual {p1}, Lio/requery/sql/n;->aJY()Lio/requery/sql/m;

    move-result-object p1

    .line 125
    invoke-direct {p0, p1}, Lio/requery/sql/t;-><init>(Lio/requery/sql/m;)V

    return-void
.end method

.method static synthetic a(Lio/requery/sql/t;Ldef/bsd;)Ldef/bsd;
    .locals 0

    .line 81
    iput-object p1, p0, Lio/requery/sql/t;->dIv:Ldef/bsd;

    return-object p1
.end method

.method static synthetic a(Lio/requery/sql/t;)Lio/requery/meta/f;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    return-object p0
.end method

.method static synthetic a(Lio/requery/sql/t;Lio/requery/sql/ak;)Lio/requery/sql/ak;
    .locals 0

    .line 81
    iput-object p1, p0, Lio/requery/sql/t;->mapping:Lio/requery/sql/ak;

    return-object p1
.end method

.method static synthetic a(Lio/requery/sql/t;Lio/requery/sql/aq;)Lio/requery/sql/aq;
    .locals 0

    .line 81
    iput-object p1, p0, Lio/requery/sql/t;->platform:Lio/requery/sql/aq;

    return-object p1
.end method

.method static synthetic b(Lio/requery/sql/t;)Lio/requery/sql/bn;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    return-object p0
.end method

.method static synthetic c(Lio/requery/sql/t;)Lio/requery/sql/p;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dHN:Lio/requery/sql/p;

    return-object p0
.end method

.method static synthetic d(Lio/requery/sql/t;)Lio/requery/sql/at;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIt:Lio/requery/sql/at;

    return-object p0
.end method

.method static synthetic e(Lio/requery/sql/t;)Lio/requery/sql/aq;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->platform:Lio/requery/sql/aq;

    return-object p0
.end method

.method static synthetic f(Lio/requery/sql/t;)Lio/requery/sql/ak;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->mapping:Lio/requery/sql/ak;

    return-object p0
.end method

.method static synthetic g(Lio/requery/sql/t;)Lio/requery/util/b;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIm:Lio/requery/util/b;

    return-object p0
.end method

.method static synthetic h(Lio/requery/sql/t;)Lio/requery/util/b;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIn:Lio/requery/util/b;

    return-object p0
.end method

.method static synthetic i(Lio/requery/sql/t;)Lio/requery/sql/j;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIo:Lio/requery/sql/j;

    return-object p0
.end method

.method static synthetic j(Lio/requery/sql/t;)Z
    .locals 0

    .line 81
    iget-boolean p0, p0, Lio/requery/sql/t;->dIx:Z

    return p0
.end method

.method static synthetic k(Lio/requery/sql/t;)Lio/requery/sql/m;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    return-object p0
.end method

.method static synthetic l(Lio/requery/sql/t;)Lio/requery/sql/av$b;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIu:Lio/requery/sql/av$b;

    return-object p0
.end method

.method static synthetic m(Lio/requery/sql/t;)Lio/requery/f;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIl:Lio/requery/f;

    return-object p0
.end method

.method static synthetic n(Lio/requery/sql/t;)Ldef/bsd;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIv:Ldef/bsd;

    return-object p0
.end method

.method static synthetic o(Lio/requery/sql/t;)Lio/requery/sql/k;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dIp:Lio/requery/sql/k;

    return-object p0
.end method

.method static synthetic p(Lio/requery/sql/t;)Lio/requery/sql/TransactionMode;
    .locals 0

    .line 81
    iget-object p0, p0, Lio/requery/sql/t;->dHR:Lio/requery/sql/TransactionMode;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/Class;Ljava/util/Set;)Lio/requery/query/aq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/meta/n<",
            "TE;*>;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "TE;>;>;"
        }
    .end annotation

    .line 467
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Lio/requery/meta/n;

    invoke-interface {p2, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lio/requery/meta/n;

    .line 468
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/t;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    return-object p1
.end method

.method public varargs a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;[",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "TE;>;>;"
        }
    .end annotation

    .line 448
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 449
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0, p1}, Lio/requery/sql/t$a;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v0

    .line 452
    array-length v1, p2

    if-nez v1, :cond_0

    .line 453
    invoke-virtual {v0}, Lio/requery/sql/u;->aKk()Ljava/util/Set;

    move-result-object p2

    .line 454
    invoke-virtual {v0}, Lio/requery/sql/u;->aKl()[Lio/requery/meta/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/sql/u;->b([Lio/requery/meta/a;)Lio/requery/sql/ay;

    move-result-object v0

    goto :goto_0

    .line 456
    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 457
    invoke-virtual {v0, p2}, Lio/requery/sql/u;->b([Lio/requery/meta/a;)Lio/requery/sql/ay;

    move-result-object v0

    move-object p2, v1

    .line 459
    :goto_0
    new-instance v1, Lio/requery/sql/be;

    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v1, v2, v0}, Lio/requery/sql/be;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ay;)V

    .line 460
    new-instance v0, Lio/requery/query/element/k;

    sget-object v2, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v3, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-direct {v0, v2, v3, v1}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    .line 461
    invoke-virtual {v0, p2}, Lio/requery/query/element/k;->h(Ljava/util/Set;)Lio/requery/query/element/k;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p2, v0}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Lio/requery/meta/n;)Lio/requery/query/aq;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 521
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 522
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIr:Lio/requery/sql/bd;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    new-array v1, v1, [Lio/requery/query/l;

    .line 523
    invoke-static {p1}, Ldef/bqn;->b([Lio/requery/meta/n;)Ldef/bqn;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->f([Lio/requery/query/l;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Lio/requery/query/l;)Lio/requery/query/aq;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/query/l<",
            "*>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 421
    new-instance v0, Lio/requery/sql/bp;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1}, Lio/requery/sql/bp;-><init>(Lio/requery/sql/bb;)V

    .line 422
    new-instance v1, Lio/requery/sql/be;

    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v1, v2, v0}, Lio/requery/sql/be;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ay;)V

    .line 423
    new-instance v0, Lio/requery/query/element/k;

    sget-object v2, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v3, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-direct {v0, v2, v3, v1}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->f([Lio/requery/query/l;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;
    .locals 5
    .param p2    # Ljava/lang/Class;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;",
            "Ljava/lang/Class<",
            "TK;>;)",
            "Ljava/lang/Iterable<",
            "TK;>;"
        }
    .end annotation

    .line 222
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 223
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 224
    new-instance v1, Lio/requery/sql/bo;

    iget-object v3, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v1, v3}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    .line 225
    :try_start_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 226
    iget-object v3, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v4}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 227
    iget-object v3, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v3, v0}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 228
    :goto_0
    invoke-virtual {v0, p1, v4}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Iterable;Z)Lio/requery/sql/ac;

    move-result-object p1

    .line 229
    invoke-virtual {v1}, Lio/requery/sql/bo;->commit()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 224
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v2, :cond_1

    .line 233
    :try_start_2
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception p2

    invoke-virtual {v2, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V

    :goto_2
    throw p1

    :cond_2
    return-object v2
.end method

.method public varargs a(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "**>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 320
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 321
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 322
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 323
    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 324
    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/requery/sql/t$a;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v0

    .line 325
    check-cast p2, [Lio/requery/meta/a;

    invoke-virtual {v0, p1, p2}, Lio/requery/sql/u;->g(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p1
.end method

.method public varargs a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)TE;"
        }
    .end annotation

    .line 253
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 254
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 255
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 256
    :try_start_1
    iget-object v4, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v5

    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v4

    check-cast p2, [Lio/requery/meta/a;

    .line 257
    invoke-virtual {v4, p1, v2, p2}, Lio/requery/sql/EntityWriter;->b(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)V

    .line 258
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V

    .line 259
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 261
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    .line 260
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 253
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_0
    if-eqz v1, :cond_0

    .line 261
    :try_start_5
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    :catch_1
    move-exception p2

    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_1
    throw p1
.end method

.method public a(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 560
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/t;->a(Ljava/util/concurrent/Callable;Lio/requery/TransactionIsolation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/concurrent/Callable;Lio/requery/TransactionIsolation;)Ljava/lang/Object;
    .locals 2
    .param p2    # Lio/requery/TransactionIsolation;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;",
            "Lio/requery/TransactionIsolation;",
            ")TV;"
        }
    .end annotation

    .line 540
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 542
    iget-object v0, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-virtual {v0}, Lio/requery/sql/bn;->aKU()Lio/requery/sql/x;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 547
    :try_start_0
    invoke-interface {v0, p2}, Lio/requery/ak;->a(Lio/requery/TransactionIsolation;)Lio/requery/ak;

    .line 548
    invoke-interface {p1}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p1

    .line 549
    invoke-interface {v0}, Lio/requery/ak;->commit()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 555
    invoke-interface {v0}, Lio/requery/ak;->close()V

    :cond_0
    return-object p1

    :catch_0
    move-exception p1

    .line 552
    :try_start_1
    invoke-interface {v0}, Lio/requery/ak;->rollback()V

    .line 553
    new-instance p2, Lio/requery/ah;

    invoke-direct {p2, p1}, Lio/requery/ah;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 544
    :cond_1
    new-instance p1, Lio/requery/al;

    const-string p2, "no transaction"

    invoke-direct {p1, p2}, Lio/requery/al;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v1, p1

    .line 542
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    if-eqz v0, :cond_3

    if-eqz v1, :cond_2

    .line 555
    :try_start_3
    invoke-interface {v0}, Lio/requery/ak;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception p2

    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_2
    invoke-interface {v0}, Lio/requery/ak;->close()V

    :cond_3
    :goto_1
    throw p1
.end method

.method aA(Ljava/lang/Class;)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+TT;>;)",
            "Ljava/util/Set<",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation

    .line 489
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/sql/t$a;->aJK()Lio/requery/meta/f;

    move-result-object v0

    invoke-interface {v0, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object p1

    .line 490
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 491
    invoke-interface {p1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 492
    invoke-interface {v1}, Lio/requery/meta/a;->aGQ()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 493
    check-cast v1, Lio/requery/query/l;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public aFJ()Lio/requery/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/a<",
            "TT;>;"
        }
    .end annotation

    return-object p0
.end method

.method public aFU()Lio/requery/query/aw;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aw<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 435
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 436
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->UPDATE:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIq:Lio/requery/sql/br;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    return-object v0
.end method

.method public aFV()Lio/requery/query/h;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/h<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 441
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 442
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->DELETE:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIq:Lio/requery/sql/br;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    return-object v0
.end method

.method public aFZ()Lio/requery/ak;
    .locals 1

    .line 405
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 406
    iget-object v0, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-virtual {v0}, Lio/requery/sql/bn;->aKU()Lio/requery/sql/x;

    move-result-object v0

    return-object v0
.end method

.method protected declared-synchronized aKd()V
    .locals 11

    monitor-enter p0

    .line 570
    :try_start_0
    iget-boolean v0, p0, Lio/requery/sql/t;->dIw:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_3

    .line 571
    :try_start_1
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/sql/t$a;->getConnection()Ljava/sql/Connection;

    move-result-object v0
    :try_end_1
    .catch Ljava/sql/SQLException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v1, 0x0

    .line 572
    :try_start_2
    invoke-interface {v0}, Ljava/sql/Connection;->getMetaData()Ljava/sql/DatabaseMetaData;

    move-result-object v2

    .line 573
    invoke-interface {v2}, Ljava/sql/DatabaseMetaData;->supportsTransactions()Z

    move-result v3

    if-nez v3, :cond_0

    .line 574
    sget-object v3, Lio/requery/sql/TransactionMode;->NONE:Lio/requery/sql/TransactionMode;

    iput-object v3, p0, Lio/requery/sql/t;->dHR:Lio/requery/sql/TransactionMode;

    .line 576
    :cond_0
    invoke-interface {v2}, Ljava/sql/DatabaseMetaData;->supportsBatchUpdates()Z

    move-result v3

    iput-boolean v3, p0, Lio/requery/sql/t;->dIx:Z

    .line 577
    invoke-interface {v2}, Ljava/sql/DatabaseMetaData;->getIdentifierQuoteString()Ljava/lang/String;

    move-result-object v5

    .line 578
    new-instance v2, Lio/requery/sql/av$b;

    const/4 v6, 0x1

    iget-object v3, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    .line 579
    invoke-interface {v3}, Lio/requery/sql/m;->aJO()Ldef/bts;

    move-result-object v7

    iget-object v3, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    .line 580
    invoke-interface {v3}, Lio/requery/sql/m;->aJP()Ldef/bts;

    move-result-object v8

    iget-object v3, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    .line 581
    invoke-interface {v3}, Lio/requery/sql/m;->aJM()Z

    move-result v9

    iget-object v3, p0, Lio/requery/sql/t;->configuration:Lio/requery/sql/m;

    .line 582
    invoke-interface {v3}, Lio/requery/sql/m;->aJN()Z

    move-result v10

    move-object v4, v2

    invoke-direct/range {v4 .. v10}, Lio/requery/sql/av$b;-><init>(Ljava/lang/String;ZLdef/bts;Ldef/bts;ZZ)V

    iput-object v2, p0, Lio/requery/sql/t;->dIu:Lio/requery/sql/av$b;

    const/4 v2, 0x1

    .line 583
    iput-boolean v2, p0, Lio/requery/sql/t;->dIw:Z
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_3

    .line 584
    :try_start_3
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_3
    .catch Ljava/sql/SQLException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_0
    move-exception v2

    goto :goto_0

    :catch_0
    move-exception v1

    .line 571
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    .line 584
    :try_start_5
    invoke-interface {v0}, Ljava/sql/Connection;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Ljava/sql/Connection;->close()V

    :cond_2
    :goto_1
    throw v2
    :try_end_6
    .catch Ljava/sql/SQLException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_2
    move-exception v0

    .line 585
    :try_start_7
    new-instance v1, Lio/requery/w;

    invoke-direct {v1, v0}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 588
    :cond_3
    :goto_2
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    .line 569
    monitor-exit p0

    throw v0
.end method

.method protected aKe()V
    .locals 2

    .line 591
    iget-object v0, p0, Lio/requery/sql/t;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 592
    :cond_0
    new-instance v0, Lio/requery/w;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Lio/requery/w;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected aKf()Lio/requery/sql/s;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/sql/s<",
            "TT;>;"
        }
    .end annotation

    .line 597
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    return-object v0
.end method

.method public ah(Ljava/lang/Class;)Lio/requery/query/t;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/t<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 473
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 474
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->aA(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v0

    .line 475
    new-instance v1, Lio/requery/sql/ah;

    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v1, v2, v0}, Lio/requery/sql/ah;-><init>(Lio/requery/sql/bb;Ljava/util/Set;)V

    .line 476
    new-instance v0, Lio/requery/query/element/k;

    sget-object v2, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    iget-object v3, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-direct {v0, v2, v3, v1}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public ai(Ljava/lang/Class;)Lio/requery/query/aw;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/aw<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 501
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 502
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->UPDATE:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIq:Lio/requery/sql/br;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public aj(Ljava/lang/Class;)Lio/requery/query/h;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/h<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 507
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 508
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->DELETE:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIq:Lio/requery/sql/br;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public ak(Ljava/lang/Class;)Lio/requery/query/aq;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/an<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 513
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 514
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    new-instance v0, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    iget-object v3, p0, Lio/requery/sql/t;->dIr:Lio/requery/sql/bd;

    invoke-direct {v0, v1, v2, v3}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    const/4 v1, 0x1

    new-array v2, v1, [Lio/requery/query/l;

    .line 516
    invoke-static {p1}, Ldef/bqn;->aw(Ljava/lang/Class;)Ldef/bqn;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Lio/requery/query/element/k;->f([Lio/requery/query/l;)Lio/requery/query/element/k;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Class;

    aput-object p1, v1, v4

    invoke-virtual {v0, v1}, Lio/requery/query/element/k;->b([Ljava/lang/Class;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public varargs b(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/s;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;[",
            "Lio/requery/meta/n<",
            "**>;)",
            "Lio/requery/query/s<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 482
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 483
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->aA(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object p1

    .line 484
    new-instance v0, Lio/requery/sql/ah;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1, p1}, Lio/requery/sql/ah;-><init>(Lio/requery/sql/bb;Ljava/util/Set;)V

    .line 485
    new-instance p1, Lio/requery/query/element/k;

    sget-object v1, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    iget-object v2, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-direct {p1, v1, v2, v0}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    invoke-virtual {p1, p2}, Lio/requery/query/element/k;->g([Lio/requery/query/l;)Lio/requery/query/s;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .param p2    # Ljava/lang/Class;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 80
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/t;->a(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1, p2}, Lio/requery/sql/t;->a(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 7
    .param p2    # Ljava/lang/Class;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "E:TT;>(TE;",
            "Ljava/lang/Class<",
            "TK;>;)TK;"
        }
    .end annotation

    .line 196
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 197
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 198
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 199
    :try_start_1
    iget-object v4, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v5

    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v4

    if-eqz p2, :cond_1

    .line 202
    new-instance v5, Lio/requery/sql/ac;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v6

    invoke-interface {v6}, Lio/requery/meta/r;->isImmutable()Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v1

    goto :goto_0

    :cond_0
    move-object v6, v2

    :goto_0
    invoke-direct {v5, v6}, Lio/requery/sql/ac;-><init>(Lio/requery/proxy/i;)V

    goto :goto_1

    :cond_1
    move-object v5, v1

    .line 204
    :goto_1
    invoke-virtual {v4, p1, v2, v5}, Lio/requery/sql/EntityWriter;->a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/sql/ac;)V

    .line 205
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V

    if-eqz v5, :cond_2

    .line 206
    invoke-virtual {v5}, Lio/requery/sql/ac;->size()I

    move-result p1

    if-lez p1, :cond_2

    const/4 p1, 0x0

    .line 207
    invoke-virtual {v5, p1}, Lio/requery/sql/ac;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 210
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    .line 209
    :cond_2
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 210
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object v1

    :catchall_0
    move-exception p1

    .line 209
    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 196
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_2
    if-eqz v1, :cond_3

    .line 210
    :try_start_6
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    :catch_1
    move-exception p2

    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_3
    throw p1
.end method

.method public varargs b(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;[",
            "Lio/requery/meta/a<",
            "**>;)TE;"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 312
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/requery/sql/t$a;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v2

    check-cast p2, [Lio/requery/meta/a;

    .line 313
    invoke-virtual {v2, p1, v0, p2}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_0
    move-exception p1

    .line 314
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bo(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 190
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/t;->b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    return-object p1
.end method

.method public bp(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)TE;"
        }
    .end annotation

    .line 240
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 241
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 242
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 243
    :try_start_1
    iget-object v4, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v5

    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Lio/requery/sql/EntityWriter;->k(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 244
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V

    .line 245
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 247
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    .line 246
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 240
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_0
    if-eqz v1, :cond_0

    .line 247
    :try_start_5
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_1
    throw p1
.end method

.method public bq(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)TE;"
        }
    .end annotation

    .line 277
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 278
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 279
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 280
    :try_start_1
    iget-object v4, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v5

    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v4

    .line 281
    invoke-virtual {v4, p1, v2}, Lio/requery/sql/EntityWriter;->j(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 282
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V

    .line 283
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    .line 284
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 277
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_0
    if-eqz v1, :cond_0

    .line 285
    :try_start_5
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_1
    throw p1
.end method

.method public br(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)TE;"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 303
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/requery/sql/t$a;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Lio/requery/sql/u;->h(Ljava/lang/Object;Lio/requery/proxy/i;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_0
    move-exception p1

    .line 304
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bs(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)TE;"
        }
    .end annotation

    .line 332
    iget-object v0, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 333
    invoke-virtual {v0}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 334
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/requery/sql/t$a;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Lio/requery/sql/u;->i(Ljava/lang/Object;Lio/requery/proxy/i;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_0
    move-exception p1

    .line 335
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bt(Ljava/lang/Object;)Ljava/lang/Void;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(TE;)",
            "Ljava/lang/Void;"
        }
    .end annotation

    .line 340
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 341
    :try_start_0
    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v2

    .line 342
    invoke-virtual {v2}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 343
    :try_start_1
    iget-object v4, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v2}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v5

    invoke-interface {v5}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v4

    invoke-virtual {v4, p1, v2}, Lio/requery/sql/EntityWriter;->l(Ljava/lang/Object;Lio/requery/proxy/i;)V

    .line 344
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V

    .line 345
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 346
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object v1

    :catchall_0
    move-exception p1

    .line 345
    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 340
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_0
    if-eqz v1, :cond_0

    .line 346
    :try_start_5
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_1
    throw p1
.end method

.method public synthetic bu(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->bt(Ljava/lang/Object;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 3

    .line 411
    iget-object v0, p0, Lio/requery/sql/t;->dFO:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lio/requery/sql/t;->dIl:Lio/requery/f;

    invoke-interface {v0}, Lio/requery/f;->clear()V

    .line 413
    iget-object v0, p0, Lio/requery/sql/t;->dIt:Lio/requery/sql/at;

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, p0, Lio/requery/sql/t;->dIt:Lio/requery/sql/at;

    invoke-virtual {v0}, Lio/requery/sql/at;->close()V

    :cond_0
    return-void
.end method

.method public varargs d(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/aj<",
            "TE;>;"
        }
    .end annotation

    .line 534
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 535
    new-instance v0, Lio/requery/sql/aw;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1, p1, p2, p3}, Lio/requery/sql/aw;-><init>(Lio/requery/sql/s;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lio/requery/sql/aw;->aKO()Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;K:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;TK;)TE;"
        }
    .end annotation

    .line 373
    iget-object v0, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-interface {v0, p1}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v0

    .line 374
    invoke-interface {v0}, Lio/requery/meta/r;->xU()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/requery/sql/t;->dIl:Lio/requery/f;

    if-eqz v1, :cond_0

    .line 375
    iget-object v1, p0, Lio/requery/sql/t;->dIl:Lio/requery/f;

    invoke-interface {v1, p1, p2}, Lio/requery/f;->e(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 380
    :cond_0
    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    .line 381
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v1, 0x0

    .line 384
    new-array v1, v1, [Lio/requery/meta/n;

    invoke-virtual {p0, p1, v1}, Lio/requery/sql/t;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p1

    .line 385
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 386
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    invoke-static {v0}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v0

    .line 387
    invoke-interface {v0, p2}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    goto :goto_1

    .line 389
    :cond_1
    instance-of v1, p2, Lio/requery/proxy/f;

    if-eqz v1, :cond_3

    .line 390
    check-cast p2, Lio/requery/proxy/f;

    .line 391
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 392
    invoke-static {v1}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v1

    .line 393
    invoke-virtual {p2, v1}, Lio/requery/proxy/f;->get(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v2

    .line 394
    invoke-interface {v1, v2}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p1, v1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    goto :goto_0

    .line 400
    :cond_2
    :goto_1
    invoke-interface {p1}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/aj;

    invoke-interface {p1}, Lio/requery/query/aj;->aHI()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 397
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "CompositeKey required"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 382
    :cond_4
    new-instance p1, Lio/requery/sql/al;

    invoke-direct {p1}, Lio/requery/sql/al;-><init>()V

    throw p1
.end method

.method public e(Ljava/lang/Iterable;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 216
    invoke-virtual {p0, p1, v0}, Lio/requery/sql/t;->a(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    return-object p1
.end method

.method public f(Ljava/lang/Iterable;)Ljava/lang/Iterable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 266
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 267
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 268
    invoke-virtual {p0, v3}, Lio/requery/sql/t;->bp(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 270
    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 271
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 266
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v1, :cond_1

    .line 271
    :try_start_2
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_2
    throw p1
.end method

.method public g(Ljava/util/Set;)Lio/requery/query/aq;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/query/aq<",
            "+",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;>;"
        }
    .end annotation

    .line 428
    new-instance v0, Lio/requery/sql/bp;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1}, Lio/requery/sql/bp;-><init>(Lio/requery/sql/bb;)V

    .line 429
    new-instance v1, Lio/requery/sql/be;

    iget-object v2, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v1, v2, v0}, Lio/requery/sql/be;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ay;)V

    .line 430
    new-instance v0, Lio/requery/query/element/k;

    sget-object v2, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v3, p0, Lio/requery/sql/t;->dIk:Lio/requery/meta/f;

    invoke-direct {v0, v2, v3, v1}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    invoke-virtual {v0, p1}, Lio/requery/query/element/k;->h(Ljava/util/Set;)Lio/requery/query/element/k;

    move-result-object p1

    return-object p1
.end method

.method public g(Ljava/lang/Iterable;)Ljava/lang/Iterable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 290
    new-instance v0, Lio/requery/sql/bo;

    iget-object v1, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v0, v1}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    const/4 v1, 0x0

    .line 291
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 292
    invoke-virtual {p0, v3}, Lio/requery/sql/t;->bq(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 294
    :cond_0
    invoke-virtual {v0}, Lio/requery/sql/bo;->commit()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, p1

    .line 290
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    if-eqz v1, :cond_1

    .line 295
    :try_start_2
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    invoke-virtual {v0}, Lio/requery/sql/bo;->close()V

    :goto_2
    throw p1
.end method

.method public h(Ljava/lang/Iterable;)Ljava/lang/Void;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:TT;>(",
            "Ljava/lang/Iterable<",
            "TE;>;)",
            "Ljava/lang/Void;"
        }
    .end annotation

    .line 352
    instance-of v0, p1, Lio/requery/query/aj;

    if-eqz v0, :cond_0

    .line 355
    check-cast p1, Lio/requery/query/aj;

    .line 356
    invoke-interface {p1}, Lio/requery/query/aj;->ve()Ljava/util/List;

    move-result-object p1

    .line 358
    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 359
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 360
    new-instance v1, Lio/requery/sql/bo;

    iget-object v3, p0, Lio/requery/sql/t;->dIs:Lio/requery/sql/bn;

    invoke-direct {v1, v3}, Lio/requery/sql/bo;-><init>(Ldef/btu;)V

    .line 361
    :try_start_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 362
    iget-object v3, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v4}, Lio/requery/sql/t$a;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v0

    .line 363
    iget-object v3, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-virtual {v0}, Lio/requery/proxy/i;->aHD()Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v3, v0}, Lio/requery/sql/t$a;->az(Ljava/lang/Class;)Lio/requery/sql/EntityWriter;

    move-result-object v0

    .line 364
    invoke-virtual {v0, p1}, Lio/requery/sql/EntityWriter;->G(Ljava/lang/Iterable;)V

    .line 365
    invoke-virtual {v1}, Lio/requery/sql/bo;->commit()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 360
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz v2, :cond_1

    .line 366
    :try_start_2
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lio/requery/sql/bo;->close()V

    :goto_1
    throw p1

    :cond_2
    :goto_2
    return-object v2
.end method

.method public synthetic i(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->e(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method public varargs j(Ljava/lang/String;[Ljava/lang/Object;)Lio/requery/query/aj;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    .line 528
    invoke-virtual {p0}, Lio/requery/sql/t;->aKe()V

    .line 529
    new-instance v0, Lio/requery/sql/ax;

    iget-object v1, p0, Lio/requery/sql/t;->dIy:Lio/requery/sql/t$a;

    invoke-direct {v0, v1, p1, p2}, Lio/requery/sql/ax;-><init>(Lio/requery/sql/bb;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lio/requery/sql/ax;->aKO()Lio/requery/query/aj;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->f(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->g(Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Ljava/lang/Iterable;)Ljava/lang/Object;
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lio/requery/sql/t;->h(Ljava/lang/Iterable;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

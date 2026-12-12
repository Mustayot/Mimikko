.class Lcom/bumptech/glide/load/engine/b;
.super Ljava/lang/Object;
.source "DataCacheGenerator.java"

# interfaces
.implements Lcom/bumptech/glide/load/engine/e;
.implements Ldef/lr$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/load/engine/e;",
        "Ldef/lr$a<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private final ayD:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bumptech/glide/load/d;",
            ">;"
        }
    .end annotation
.end field

.field private final ayE:Lcom/bumptech/glide/load/engine/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/f<",
            "*>;"
        }
    .end annotation
.end field

.field private final ayF:Lcom/bumptech/glide/load/engine/e$a;

.field private ayG:I

.field private ayH:Lcom/bumptech/glide/load/d;

.field private ayI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/od<",
            "Ljava/io/File;",
            "*>;>;"
        }
    .end annotation
.end field

.field private ayJ:I

.field private volatile ayK:Ldef/od$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/od$a<",
            "*>;"
        }
    .end annotation
.end field

.field private ayL:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/load/engine/f;Lcom/bumptech/glide/load/engine/e$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/f<",
            "*>;",
            "Lcom/bumptech/glide/load/engine/e$a;",
            ")V"
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Lcom/bumptech/glide/load/engine/f;->xt()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/bumptech/glide/load/engine/b;-><init>(Ljava/util/List;Lcom/bumptech/glide/load/engine/f;Lcom/bumptech/glide/load/engine/e$a;)V

    return-void
.end method

.method constructor <init>(Ljava/util/List;Lcom/bumptech/glide/load/engine/f;Lcom/bumptech/glide/load/engine/e$a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bumptech/glide/load/d;",
            ">;",
            "Lcom/bumptech/glide/load/engine/f<",
            "*>;",
            "Lcom/bumptech/glide/load/engine/e$a;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/bumptech/glide/load/engine/b;->ayG:I

    .line 40
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/b;->ayD:Ljava/util/List;

    .line 41
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 42
    iput-object p3, p0, Lcom/bumptech/glide/load/engine/b;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    return-void
.end method

.method private xg()Z
    .locals 2

    .line 82
    iget v0, p0, Lcom/bumptech/glide/load/engine/b;->ayJ:I

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/b;->ayI:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public G(Ljava/lang/Object;)V
    .locals 6

    .line 95
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/b;->ayH:Lcom/bumptech/glide/load/d;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    iget-object v3, v2, Ldef/od$a;->aDP:Ldef/lr;

    sget-object v4, Lcom/bumptech/glide/load/DataSource;->DATA_DISK_CACHE:Lcom/bumptech/glide/load/DataSource;

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/b;->ayH:Lcom/bumptech/glide/load/d;

    move-object v2, p1

    invoke-interface/range {v0 .. v5}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Object;Ldef/lr;Lcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/d;)V

    return-void
.end method

.method public cancel()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, v0, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v0}, Ldef/lr;->cancel()V

    :cond_0
    return-void
.end method

.method public d(Ljava/lang/Exception;)V
    .locals 4
    .param p1    # Ljava/lang/Exception;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 100
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/b;->ayH:Lcom/bumptech/glide/load/d;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    iget-object v2, v2, Ldef/od$a;->aDP:Ldef/lr;

    sget-object v3, Lcom/bumptech/glide/load/DataSource;->DATA_DISK_CACHE:Lcom/bumptech/glide/load/DataSource;

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Exception;Ldef/lr;Lcom/bumptech/glide/load/DataSource;)V

    return-void
.end method

.method public xf()Z
    .locals 7

    .line 47
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayI:Ljava/util/List;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/bumptech/glide/load/engine/b;->xg()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    .line 68
    invoke-direct {p0}, Lcom/bumptech/glide/load/engine/b;->xg()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 69
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayI:Ljava/util/List;

    iget v3, p0, Lcom/bumptech/glide/load/engine/b;->ayJ:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/bumptech/glide/load/engine/b;->ayJ:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/od;

    .line 70
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/b;->ayL:Ljava/io/File;

    iget-object v4, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 71
    invoke-virtual {v4}, Lcom/bumptech/glide/load/engine/f;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v5}, Lcom/bumptech/glide/load/engine/f;->getHeight()I

    move-result v5

    iget-object v6, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 72
    invoke-virtual {v6}, Lcom/bumptech/glide/load/engine/f;->xm()Lcom/bumptech/glide/load/g;

    move-result-object v6

    .line 71
    invoke-interface {v0, v3, v4, v5, v6}, Ldef/od;->b(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    .line 73
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    iget-object v3, v3, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v3}, Ldef/lr;->wW()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bumptech/glide/load/engine/f;->s(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayK:Ldef/od$a;

    iget-object v0, v0, Ldef/od$a;->aDP:Ldef/lr;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/f;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ldef/lr;->a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    return v1

    .line 48
    :cond_4
    :goto_2
    iget v0, p0, Lcom/bumptech/glide/load/engine/b;->ayG:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/bumptech/glide/load/engine/b;->ayG:I

    .line 49
    iget v0, p0, Lcom/bumptech/glide/load/engine/b;->ayG:I

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayD:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_5

    return v1

    .line 53
    :cond_5
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayD:Ljava/util/List;

    iget v2, p0, Lcom/bumptech/glide/load/engine/b;->ayG:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/load/d;

    .line 57
    new-instance v2, Lcom/bumptech/glide/load/engine/c;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v3}, Lcom/bumptech/glide/load/engine/f;->xn()Lcom/bumptech/glide/load/d;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lcom/bumptech/glide/load/engine/c;-><init>(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/d;)V

    .line 58
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v3}, Lcom/bumptech/glide/load/engine/f;->xj()Ldef/mx;

    move-result-object v3

    invoke-interface {v3, v2}, Ldef/mx;->e(Lcom/bumptech/glide/load/d;)Ljava/io/File;

    move-result-object v2

    iput-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayL:Ljava/io/File;

    .line 59
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayL:Ljava/io/File;

    if-eqz v2, :cond_0

    .line 60
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayH:Lcom/bumptech/glide/load/d;

    .line 61
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayE:Lcom/bumptech/glide/load/engine/f;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/b;->ayL:Ljava/io/File;

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/load/engine/f;->m(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/load/engine/b;->ayI:Ljava/util/List;

    .line 62
    iput v1, p0, Lcom/bumptech/glide/load/engine/b;->ayJ:I

    goto/16 :goto_0
.end method

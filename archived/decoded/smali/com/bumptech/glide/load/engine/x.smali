.class Lcom/bumptech/glide/load/engine/x;
.super Ljava/lang/Object;
.source "SourceGenerator.java"

# interfaces
.implements Lcom/bumptech/glide/load/engine/e;
.implements Lcom/bumptech/glide/load/engine/e$a;
.implements Ldef/lr$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/load/engine/e;",
        "Lcom/bumptech/glide/load/engine/e$a;",
        "Ldef/lr$a<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SourceGenerator"


# instance fields
.field private aAP:I

.field private aAQ:Lcom/bumptech/glide/load/engine/b;

.field private aAR:Ljava/lang/Object;

.field private aAS:Lcom/bumptech/glide/load/engine/c;

.field private final ayE:Lcom/bumptech/glide/load/engine/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/engine/f<",
            "*>;"
        }
    .end annotation
.end field

.field private final ayF:Lcom/bumptech/glide/load/engine/e$a;

.field private volatile ayK:Ldef/od$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/od$a<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/bumptech/glide/load/engine/f;Lcom/bumptech/glide/load/engine/e$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/f<",
            "*>;",
            "Lcom/bumptech/glide/load/engine/e$a;",
            ")V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 38
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    return-void
.end method

.method private I(Ljava/lang/Object;)V
    .locals 7

    .line 73
    invoke-static {}, Ldef/rt;->BE()J

    move-result-wide v0

    .line 75
    :try_start_0
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v2, p1}, Lcom/bumptech/glide/load/engine/f;->z(Ljava/lang/Object;)Lcom/bumptech/glide/load/a;

    move-result-object v2

    .line 76
    new-instance v3, Lcom/bumptech/glide/load/engine/d;

    iget-object v4, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 77
    invoke-virtual {v4}, Lcom/bumptech/glide/load/engine/f;->xm()Lcom/bumptech/glide/load/g;

    move-result-object v4

    invoke-direct {v3, v2, p1, v4}, Lcom/bumptech/glide/load/engine/d;-><init>(Lcom/bumptech/glide/load/a;Ljava/lang/Object;Lcom/bumptech/glide/load/g;)V

    .line 78
    new-instance v4, Lcom/bumptech/glide/load/engine/c;

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v5, v5, Ldef/od$a;->ayH:Lcom/bumptech/glide/load/d;

    iget-object v6, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v6}, Lcom/bumptech/glide/load/engine/f;->xn()Lcom/bumptech/glide/load/d;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/bumptech/glide/load/engine/c;-><init>(Lcom/bumptech/glide/load/d;Lcom/bumptech/glide/load/d;)V

    iput-object v4, p0, Lcom/bumptech/glide/load/engine/x;->aAS:Lcom/bumptech/glide/load/engine/c;

    .line 79
    iget-object v4, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v4}, Lcom/bumptech/glide/load/engine/f;->xj()Ldef/mx;

    move-result-object v4

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/x;->aAS:Lcom/bumptech/glide/load/engine/c;

    invoke-interface {v4, v5, v3}, Ldef/mx;->a(Lcom/bumptech/glide/load/d;Ldef/mx$b;)V

    const-string v3, "SourceGenerator"

    const/4 v4, 0x2

    .line 80
    invoke-static {v3, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "SourceGenerator"

    .line 81
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Finished encoding source to cache, key: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/x;->aAS:Lcom/bumptech/glide/load/engine/c;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", data: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", encoder: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", duration: "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-static {v0, v1}, Ldef/rt;->ab(J)D

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    :cond_0
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object p1, p1, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {p1}, Ldef/lr;->cleanup()V

    .line 91
    new-instance p1, Lcom/bumptech/glide/load/engine/b;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v0, v0, Ldef/od$a;->ayH:Lcom/bumptech/glide/load/d;

    .line 92
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-direct {p1, v0, v1, p0}, Lcom/bumptech/glide/load/engine/b;-><init>(Ljava/util/List;Lcom/bumptech/glide/load/engine/f;Lcom/bumptech/glide/load/engine/e$a;)V

    iput-object p1, p0, Lcom/bumptech/glide/load/engine/x;->aAQ:Lcom/bumptech/glide/load/engine/b;

    return-void

    :catchall_0
    move-exception p1

    .line 88
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v0, v0, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v0}, Ldef/lr;->cleanup()V

    throw p1
.end method

.method private xg()Z
    .locals 2

    .line 69
    iget v0, p0, Lcom/bumptech/glide/load/engine/x;->aAP:I

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/f;->xs()Ljava/util/List;

    move-result-object v1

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

    .line 105
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/f;->xk()Lcom/bumptech/glide/load/engine/h;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 106
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v1, v1, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v1}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/load/engine/h;->b(Lcom/bumptech/glide/load/DataSource;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/x;->aAR:Ljava/lang/Object;

    .line 110
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    invoke-interface {p1}, Lcom/bumptech/glide/load/engine/e$a;->xi()V

    goto :goto_0

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v1, v1, Ldef/od$a;->ayH:Lcom/bumptech/glide/load/d;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v3, v2, Ldef/od$a;->aDP:Ldef/lr;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v2, v2, Ldef/od$a;->aDP:Ldef/lr;

    .line 113
    invoke-interface {v2}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v4

    iget-object v5, p0, Lcom/bumptech/glide/load/engine/x;->aAS:Lcom/bumptech/glide/load/engine/c;

    move-object v2, p1

    .line 112
    invoke-interface/range {v0 .. v5}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Object;Ldef/lr;Lcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/d;)V

    :goto_0
    return-void
.end method

.method public a(Lcom/bumptech/glide/load/d;Ljava/lang/Exception;Ldef/lr;Lcom/bumptech/glide/load/DataSource;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Ljava/lang/Exception;",
            "Ldef/lr<",
            "*>;",
            "Lcom/bumptech/glide/load/DataSource;",
            ")V"
        }
    .end annotation

    .line 141
    iget-object p4, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v0, v0, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v0}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v0

    invoke-interface {p4, p1, p2, p3, v0}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Exception;Ldef/lr;Lcom/bumptech/glide/load/DataSource;)V

    return-void
.end method

.method public a(Lcom/bumptech/glide/load/d;Ljava/lang/Object;Ldef/lr;Lcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/d;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Ljava/lang/Object;",
            "Ldef/lr<",
            "*>;",
            "Lcom/bumptech/glide/load/DataSource;",
            "Lcom/bumptech/glide/load/d;",
            ")V"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object p4, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object p4, p4, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {p4}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v4

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Object;Ldef/lr;Lcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/d;)V

    return-void
.end method

.method public cancel()V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    if-eqz v0, :cond_0

    .line 99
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

    .line 119
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayF:Lcom/bumptech/glide/load/engine/e$a;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->aAS:Lcom/bumptech/glide/load/engine/c;

    iget-object v2, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v2, v2, Ldef/od$a;->aDP:Ldef/lr;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v3, v3, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v3}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v3

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/bumptech/glide/load/engine/e$a;->a(Lcom/bumptech/glide/load/d;Ljava/lang/Exception;Ldef/lr;Lcom/bumptech/glide/load/DataSource;)V

    return-void
.end method

.method public xf()Z
    .locals 5

    .line 43
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->aAR:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->aAR:Ljava/lang/Object;

    .line 45
    iput-object v1, p0, Lcom/bumptech/glide/load/engine/x;->aAR:Ljava/lang/Object;

    .line 46
    invoke-direct {p0, v0}, Lcom/bumptech/glide/load/engine/x;->I(Ljava/lang/Object;)V

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->aAQ:Lcom/bumptech/glide/load/engine/b;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->aAQ:Lcom/bumptech/glide/load/engine/b;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/b;->xf()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 52
    :cond_1
    iput-object v1, p0, Lcom/bumptech/glide/load/engine/x;->aAQ:Lcom/bumptech/glide/load/engine/b;

    .line 54
    iput-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    const/4 v0, 0x0

    :cond_2
    :goto_0
    if-nez v0, :cond_4

    .line 56
    invoke-direct {p0}, Lcom/bumptech/glide/load/engine/x;->xg()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 57
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/f;->xs()Ljava/util/List;

    move-result-object v1

    iget v3, p0, Lcom/bumptech/glide/load/engine/x;->aAP:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/bumptech/glide/load/engine/x;->aAP:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/od$a;

    iput-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    .line 58
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    .line 59
    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/f;->xk()Lcom/bumptech/glide/load/engine/h;

    move-result-object v1

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v3, v3, Ldef/od$a;->aDP:Ldef/lr;

    invoke-interface {v3}, Ldef/lr;->wX()Lcom/bumptech/glide/load/DataSource;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/load/engine/h;->b(Lcom/bumptech/glide/load/DataSource;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    iget-object v3, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v3, v3, Ldef/od$a;->aDP:Ldef/lr;

    .line 60
    invoke-interface {v3}, Ldef/lr;->wW()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/load/engine/f;->s(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 62
    :cond_3
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/x;->ayK:Ldef/od$a;

    iget-object v0, v0, Ldef/od$a;->aDP:Ldef/lr;

    iget-object v1, p0, Lcom/bumptech/glide/load/engine/x;->ayE:Lcom/bumptech/glide/load/engine/f;

    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/f;->xl()Lcom/bumptech/glide/Priority;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ldef/lr;->a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    return v0
.end method

.method public xi()V
    .locals 1

    .line 126
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

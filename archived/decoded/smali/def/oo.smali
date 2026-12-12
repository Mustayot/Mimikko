.class public abstract Ldef/oo;
.super Ljava/lang/Object;
.source "BaseGlideUrlLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Model:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/od<",
        "TModel;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final aEl:Ldef/od;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/od<",
            "Ldef/nw;",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation
.end field

.field private final aEm:Ldef/oc;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/oc<",
            "TModel;",
            "Ldef/nw;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Ldef/od;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/od<",
            "Ldef/nw;",
            "Ljava/io/InputStream;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Ldef/oo;-><init>(Ldef/od;Ldef/oc;)V

    return-void
.end method

.method protected constructor <init>(Ldef/od;Ldef/oc;)V
    .locals 0
    .param p2    # Ldef/oc;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/od<",
            "Ldef/nw;",
            "Ljava/io/InputStream;",
            ">;",
            "Ldef/oc<",
            "TModel;",
            "Ldef/nw;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Ldef/oo;->aEl:Ldef/od;

    .line 35
    iput-object p2, p0, Ldef/oo;->aEm:Ldef/oc;

    return-void
.end method

.method private static b(Ljava/util/Collection;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/bumptech/glide/load/d;",
            ">;"
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 77
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 78
    new-instance v2, Ldef/nw;

    invoke-direct {v2, v1}, Ldef/nw;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public b(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 3
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/bumptech/glide/load/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Ldef/oo;->aEm:Ldef/oc;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Ldef/oo;->aEm:Ldef/oc;

    invoke-virtual {v0, p1, p2, p3}, Ldef/oc;->c(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/nw;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_3

    .line 48
    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/oo;->c(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ljava/lang/String;

    move-result-object v0

    .line 49
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 53
    :cond_1
    new-instance v1, Ldef/nw;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/oo;->e(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/nx;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ldef/nw;-><init>(Ljava/lang/String;Ldef/nx;)V

    .line 55
    iget-object v0, p0, Ldef/oo;->aEm:Ldef/oc;

    if-eqz v0, :cond_2

    .line 56
    iget-object v0, p0, Ldef/oo;->aEm:Ldef/oc;

    invoke-virtual {v0, p1, p2, p3, v1}, Ldef/oc;->a(Ljava/lang/Object;IILjava/lang/Object;)V

    :cond_2
    move-object v0, v1

    .line 62
    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/oo;->d(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ljava/util/List;

    move-result-object p1

    .line 63
    iget-object v1, p0, Ldef/oo;->aEl:Ldef/od;

    invoke-interface {v1, v0, p2, p3, p4}, Ldef/od;->b(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 65
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_1

    .line 68
    :cond_4
    new-instance p3, Ldef/od$a;

    iget-object p4, p2, Ldef/od$a;->ayH:Lcom/bumptech/glide/load/d;

    invoke-static {p1}, Ldef/oo;->b(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p2, Ldef/od$a;->aDP:Ldef/lr;

    invoke-direct {p3, p4, p1, p2}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ljava/util/List;Ldef/lr;)V

    return-object p3

    :cond_5
    :goto_1
    return-object p2
.end method

.method protected abstract c(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method protected d(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 105
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected e(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/nx;
    .locals 0
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/nx;"
        }
    .end annotation

    .line 120
    sget-object p1, Ldef/nx;->aDD:Ldef/nx;

    return-object p1
.end method

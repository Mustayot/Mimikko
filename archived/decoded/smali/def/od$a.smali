.class public Ldef/od$a;
.super Ljava/lang/Object;
.source "ModelLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/od;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final aDO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bumptech/glide/load/d;",
            ">;"
        }
    .end annotation
.end field

.field public final aDP:Ldef/lr;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/lr<",
            "TData;>;"
        }
    .end annotation
.end field

.field public final ayH:Lcom/bumptech/glide/load/d;


# direct methods
.method public constructor <init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/lr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Ldef/lr<",
            "TData;>;)V"
        }
    .end annotation

    .line 51
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ljava/util/List;Ldef/lr;)V

    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/load/d;Ljava/util/List;Ldef/lr;)V
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ldef/lr;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/d;",
            "Ljava/util/List<",
            "Lcom/bumptech/glide/load/d;",
            ">;",
            "Ldef/lr<",
            "TData;>;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/load/d;

    iput-object p1, p0, Ldef/od$a;->ayH:Lcom/bumptech/glide/load/d;

    .line 57
    invoke-static {p2}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Ldef/od$a;->aDO:Ljava/util/List;

    .line 58
    invoke-static {p3}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/lr;

    iput-object p1, p0, Ldef/od$a;->aDP:Ldef/lr;

    return-void
.end method

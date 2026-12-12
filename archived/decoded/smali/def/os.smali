.class public Ldef/os;
.super Ljava/lang/Object;
.source "MediaStoreVideoThumbLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/os$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/od<",
        "Landroid/net/Uri;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/os;->context:Landroid/content/Context;

    return-void
.end method

.method private c(Lcom/bumptech/glide/load/g;)Z
    .locals 4

    .line 47
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/aa;->aFL:Lcom/bumptech/glide/load/f;

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public synthetic M(Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 26
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ldef/os;->p(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method

.method public a(Landroid/net/Uri;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 0
    .param p1    # Landroid/net/Uri;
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
            "(",
            "Landroid/net/Uri;",
            "II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-static {p2, p3}, Ldef/md;->ap(II)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p4}, Ldef/os;->c(Lcom/bumptech/glide/load/g;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 40
    new-instance p2, Ldef/od$a;

    new-instance p3, Ldef/rn;

    invoke-direct {p3, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    iget-object p4, p0, Ldef/os;->context:Landroid/content/Context;

    invoke-static {p4, p1}, Ldef/me;->b(Landroid/content/Context;Landroid/net/Uri;)Ldef/me;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V

    return-object p2

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 0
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

    .line 26
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/os;->a(Landroid/net/Uri;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p1

    return-object p1
.end method

.method public p(Landroid/net/Uri;)Z
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 53
    invoke-static {p1}, Ldef/md;->j(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method

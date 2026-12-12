.class public Ldef/nq;
.super Ljava/lang/Object;
.source "AssetUriLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nq$b;,
        Ldef/nq$c;,
        Ldef/nq$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/od<",
        "Landroid/net/Uri;",
        "TData;>;"
    }
.end annotation


# static fields
.field private static final aDf:Ljava/lang/String; = "android_asset"

.field private static final aDg:Ljava/lang/String; = "file:///android_asset/"

.field private static final aDh:I


# instance fields
.field private final aDi:Ldef/nq$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nq$a<",
            "TData;>;"
        }
    .end annotation
.end field

.field private final hW:Landroid/content/res/AssetManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "file:///android_asset/"

    .line 24
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sput v0, Ldef/nq;->aDh:I

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Ldef/nq$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/AssetManager;",
            "Ldef/nq$a<",
            "TData;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Ldef/nq;->hW:Landroid/content/res/AssetManager;

    .line 33
    iput-object p2, p0, Ldef/nq;->aDi:Ldef/nq$a;

    return-void
.end method


# virtual methods
.method public synthetic M(Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 20
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ldef/nq;->p(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method

.method public a(Landroid/net/Uri;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 1
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/bumptech/glide/load/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "TData;>;"
        }
    .end annotation

    .line 39
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    sget p3, Ldef/nq;->aDh:I

    invoke-virtual {p2, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 40
    new-instance p3, Ldef/od$a;

    new-instance p4, Ldef/rn;

    invoke-direct {p4, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    iget-object p1, p0, Ldef/nq;->aDi:Ldef/nq$a;

    iget-object v0, p0, Ldef/nq;->hW:Landroid/content/res/AssetManager;

    invoke-interface {p1, v0, p2}, Ldef/nq$a;->d(Landroid/content/res/AssetManager;Ljava/lang/String;)Ldef/lr;

    move-result-object p1

    invoke-direct {p3, p4, p1}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V

    return-object p3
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

    .line 20
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/nq;->a(Landroid/net/Uri;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p1

    return-object p1
.end method

.method public p(Landroid/net/Uri;)Z
    .locals 2
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "file"

    .line 45
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    .line 46
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android_asset"

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

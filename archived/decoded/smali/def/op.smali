.class public Ldef/op;
.super Ljava/lang/Object;
.source "HttpGlideUrlLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/op$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/od<",
        "Ldef/nw;",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field public static final aEn:Lcom/bumptech/glide/load/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/f<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final aEm:Ldef/oc;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/oc<",
            "Ldef/nw;",
            "Ldef/nw;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "com.bumptech.glide.load.model.stream.HttpGlideUrlLoader.Timeout"

    const/16 v1, 0x9c4

    .line 29
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 28
    invoke-static {v0, v1}, Lcom/bumptech/glide/load/f;->e(Ljava/lang/String;Ljava/lang/Object;)Lcom/bumptech/glide/load/f;

    move-result-object v0

    sput-object v0, Ldef/op;->aEn:Lcom/bumptech/glide/load/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, v0}, Ldef/op;-><init>(Ldef/oc;)V

    return-void
.end method

.method public constructor <init>(Ldef/oc;)V
    .locals 0
    .param p1    # Ldef/oc;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oc<",
            "Ldef/nw;",
            "Ldef/nw;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldef/op;->aEm:Ldef/oc;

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
    check-cast p1, Ldef/nw;

    invoke-virtual {p0, p1}, Ldef/op;->a(Ldef/nw;)Z

    move-result p1

    return p1
.end method

.method public a(Ldef/nw;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 0
    .param p1    # Ldef/nw;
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
            "Ldef/nw;",
            "II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object p2, p0, Ldef/op;->aEm:Ldef/oc;

    if-eqz p2, :cond_1

    .line 48
    iget-object p2, p0, Ldef/op;->aEm:Ldef/oc;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3, p3}, Ldef/oc;->c(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/nw;

    if-nez p2, :cond_0

    .line 50
    iget-object p2, p0, Ldef/op;->aEm:Ldef/oc;

    invoke-virtual {p2, p1, p3, p3, p1}, Ldef/oc;->a(Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    move-object p1, p2

    .line 54
    :cond_1
    :goto_0
    sget-object p2, Ldef/op;->aEn:Lcom/bumptech/glide/load/f;

    invoke-virtual {p4, p2}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/f;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 55
    new-instance p3, Ldef/od$a;

    new-instance p4, Ldef/lx;

    invoke-direct {p4, p1, p2}, Ldef/lx;-><init>(Ldef/nw;I)V

    invoke-direct {p3, p1, p4}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V

    return-object p3
.end method

.method public a(Ldef/nw;)Z
    .locals 0
    .param p1    # Ldef/nw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    return p1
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
    check-cast p1, Ldef/nw;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/op;->a(Ldef/nw;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p1

    return-object p1
.end method

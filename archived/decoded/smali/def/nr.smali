.class public Ldef/nr;
.super Ljava/lang/Object;
.source "ByteArrayLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nr$d;,
        Ldef/nr$a;,
        Ldef/nr$c;,
        Ldef/nr$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/od<",
        "[BTData;>;"
    }
.end annotation


# instance fields
.field private final aDj:Ldef/nr$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nr$b<",
            "TData;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/nr$b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nr$b<",
            "TData;>;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Ldef/nr;->aDj:Ldef/nr$b;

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
    check-cast p1, [B

    invoke-virtual {p0, p1}, Ldef/nr;->t([B)Z

    move-result p1

    return p1
.end method

.method public a([BIILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 1
    .param p1    # [B
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/bumptech/glide/load/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "TData;>;"
        }
    .end annotation

    .line 31
    new-instance p2, Ldef/od$a;

    new-instance p3, Ldef/rn;

    invoke-direct {p3, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    new-instance p4, Ldef/nr$c;

    iget-object v0, p0, Ldef/nr;->aDj:Ldef/nr$b;

    invoke-direct {p4, p1, v0}, Ldef/nr$c;-><init>([BLdef/nr$b;)V

    invoke-direct {p2, p3, p4}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V

    return-object p2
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
    check-cast p1, [B

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/nr;->a([BIILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p1

    return-object p1
.end method

.method public t([B)Z
    .locals 0
    .param p1    # [B
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    return p1
.end method

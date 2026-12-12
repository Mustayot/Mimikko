.class public Ldef/nt;
.super Ljava/lang/Object;
.source "ByteBufferFileLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nt$a;,
        Ldef/nt$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/od<",
        "Ljava/io/File;",
        "Ljava/nio/ByteBuffer;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBufferFileLoader"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic M(Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 19
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Ldef/nt;->n(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public a(Ljava/io/File;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 0
    .param p1    # Ljava/io/File;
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
            "Ljava/io/File;",
            "II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 25
    new-instance p2, Ldef/od$a;

    new-instance p3, Ldef/rn;

    invoke-direct {p3, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    new-instance p4, Ldef/nt$a;

    invoke-direct {p4, p1}, Ldef/nt$a;-><init>(Ljava/io/File;)V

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

    .line 19
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/nt;->a(Ljava/io/File;IILcom/bumptech/glide/load/g;)Ldef/od$a;

    move-result-object p1

    return-object p1
.end method

.method public n(Ljava/io/File;)Z
    .locals 0
    .param p1    # Ljava/io/File;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 p1, 0x1

    return p1
.end method

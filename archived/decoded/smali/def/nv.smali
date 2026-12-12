.class public Ldef/nv;
.super Ljava/lang/Object;
.source "FileLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nv$b;,
        Ldef/nv$e;,
        Ldef/nv$a;,
        Ldef/nv$c;,
        Ldef/nv$d;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/od<",
        "Ljava/io/File;",
        "TData;>;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FileLoader"


# instance fields
.field private final aDu:Ldef/nv$d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nv$d<",
            "TData;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/nv$d;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nv$d<",
            "TData;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Ldef/nv;->aDu:Ldef/nv$d;

    return-void
.end method


# virtual methods
.method public synthetic M(Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 23
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Ldef/nv;->n(Ljava/io/File;)Z

    move-result p1

    return p1
.end method

.method public a(Ljava/io/File;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 1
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
            "TData;>;"
        }
    .end annotation

    .line 37
    new-instance p2, Ldef/od$a;

    new-instance p3, Ldef/rn;

    invoke-direct {p3, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    new-instance p4, Ldef/nv$c;

    iget-object v0, p0, Ldef/nv;->aDu:Ldef/nv$d;

    invoke-direct {p4, p1, v0}, Ldef/nv$c;-><init>(Ljava/io/File;Ldef/nv$d;)V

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

    .line 23
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/nv;->a(Ljava/io/File;IILcom/bumptech/glide/load/g;)Ldef/od$a;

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

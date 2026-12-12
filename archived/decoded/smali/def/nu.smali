.class public final Ldef/nu;
.super Ljava/lang/Object;
.source "DataUrlLoader.java"

# interfaces
.implements Ldef/od;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/nu$c;,
        Ldef/nu$b;,
        Ldef/nu$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Model:",
        "Ljava/lang/Object;",
        "Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/od<",
        "TModel;TData;>;"
    }
.end annotation


# static fields
.field private static final aDn:Ljava/lang/String; = "data:image"

.field private static final aDo:Ljava/lang/String; = ";base64"


# instance fields
.field private final aDp:Ldef/nu$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nu$a<",
            "TData;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/nu$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/nu$a<",
            "TData;>;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Ldef/nu;->aDp:Ldef/nu$a;

    return-void
.end method


# virtual methods
.method public M(Ljava/lang/Object;)Z
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;)Z"
        }
    .end annotation

    .line 49
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "data:image"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public b(Ljava/lang/Object;IILcom/bumptech/glide/load/g;)Ldef/od$a;
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/bumptech/glide/load/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TModel;II",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Ldef/od$a<",
            "TData;>;"
        }
    .end annotation

    .line 41
    new-instance p2, Ldef/od$a;

    new-instance p3, Ldef/rn;

    invoke-direct {p3, p1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    new-instance p4, Ldef/nu$b;

    .line 42
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ldef/nu;->aDp:Ldef/nu$a;

    invoke-direct {p4, p1, v0}, Ldef/nu$b;-><init>(Ljava/lang/String;Ldef/nu$a;)V

    invoke-direct {p2, p3, p4}, Ldef/od$a;-><init>(Lcom/bumptech/glide/load/d;Ldef/lr;)V

    return-object p2
.end method

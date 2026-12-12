.class public abstract Ldef/qz;
.super Ljava/lang/Object;
.source "BitmapContainerTransitionFactory.java"

# interfaces
.implements Ldef/rf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/qz$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/rf<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final aJm:Ldef/rf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/rf<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/rf;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/rf<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Ldef/qz;->aJm:Ldef/rf;

    return-void
.end method


# virtual methods
.method protected abstract U(Ljava/lang/Object;)Landroid/graphics/Bitmap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation
.end method

.method public a(Lcom/bumptech/glide/load/DataSource;Z)Ldef/re;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/DataSource;",
            "Z)",
            "Ldef/re<",
            "TR;>;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Ldef/qz;->aJm:Ldef/rf;

    invoke-interface {v0, p1, p2}, Ldef/rf;->a(Lcom/bumptech/glide/load/DataSource;Z)Ldef/re;

    move-result-object p1

    .line 29
    new-instance p2, Ldef/qz$a;

    invoke-direct {p2, p0, p1}, Ldef/qz$a;-><init>(Ldef/qz;Ldef/re;)V

    return-object p2
.end method

.class public final Ldef/ly;
.super Ljava/lang/Object;
.source "InputStreamRewinder.java"

# interfaces
.implements Ldef/ls;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ly$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ls<",
        "Ljava/io/InputStream;",
        ">;"
    }
.end annotation


# static fields
.field private static final axZ:I = 0x500000


# instance fields
.field private final aya:Lcom/bumptech/glide/load/resource/bitmap/t;


# direct methods
.method constructor <init>(Ljava/io/InputStream;Ldef/mi;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/t;

    invoke-direct {v0, p1, p2}, Lcom/bumptech/glide/load/resource/bitmap/t;-><init>(Ljava/io/InputStream;Ldef/mi;)V

    iput-object v0, p0, Ldef/ly;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    .line 23
    iget-object p1, p0, Ldef/ly;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    const/high16 p2, 0x500000

    invoke-virtual {p1, p2}, Lcom/bumptech/glide/load/resource/bitmap/t;->mark(I)V

    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 1

    .line 35
    iget-object v0, p0, Ldef/ly;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/resource/bitmap/t;->release()V

    return-void
.end method

.method public synthetic wZ()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    invoke-virtual {p0}, Ldef/ly;->xa()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public xa()Ljava/io/InputStream;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Ldef/ly;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/resource/bitmap/t;->reset()V

    .line 30
    iget-object v0, p0, Ldef/ly;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    return-object v0
.end method

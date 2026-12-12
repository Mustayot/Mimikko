.class public interface abstract Ldef/li;
.super Ljava/lang/Object;
.source "GifDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/li$a;,
        Ldef/li$b;
    }
.end annotation


# static fields
.field public static final STATUS_OK:I = 0x0

.field public static final awc:I = 0x1

.field public static final awd:I = 0x2

.field public static final awe:I = 0x3

.field public static final awf:I


# virtual methods
.method public abstract a(Ljava/io/InputStream;I)I
    .param p1    # Ljava/io/InputStream;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract a(Landroid/graphics/Bitmap$Config;)V
    .param p1    # Landroid/graphics/Bitmap$Config;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract a(Ldef/lk;Ljava/nio/ByteBuffer;)V
    .param p1    # Ldef/lk;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/nio/ByteBuffer;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract a(Ldef/lk;Ljava/nio/ByteBuffer;I)V
    .param p1    # Ldef/lk;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/nio/ByteBuffer;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract a(Ldef/lk;[B)V
    .param p1    # Ldef/lk;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # [B
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract advance()V
.end method

.method public abstract clear()V
.end method

.method public abstract co(I)I
.end method

.method public abstract getData()Ljava/nio/ByteBuffer;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method public abstract getFrameCount()I
.end method

.method public abstract getHeight()I
.end method

.method public abstract getStatus()I
.end method

.method public abstract getWidth()I
.end method

.method public abstract read([B)I
    .param p1    # [B
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
.end method

.method public abstract wA()I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract wB()I
.end method

.method public abstract wC()I
.end method

.method public abstract wD()I
.end method

.method public abstract wE()Landroid/graphics/Bitmap;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract wx()I
.end method

.method public abstract wy()I
.end method

.method public abstract wz()V
.end method

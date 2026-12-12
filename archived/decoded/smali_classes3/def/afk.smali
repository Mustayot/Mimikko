.class public abstract Ldef/afk;
.super Ljava/lang/Object;
.source "GroupEntry.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract H(Ljava/nio/ByteBuffer;)V
.end method

.method public abstract Ns()Ljava/nio/ByteBuffer;
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public size()I
    .locals 1

    .line 27
    invoke-virtual {p0}, Ldef/afk;->Ns()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    return v0
.end method

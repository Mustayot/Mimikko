.class public Ldef/agb$a$a;
.super Ldef/agb$a;
.source "PlayReadyHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/agb$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field bmr:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 238
    invoke-direct {p0, p1}, Ldef/agb$a;-><init>(I)V

    return-void
.end method


# virtual methods
.method public H(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 243
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Ldef/agb$a$a;->bmr:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public Og()Ljava/nio/ByteBuffer;
    .locals 1

    .line 248
    iget-object v0, p0, Ldef/agb$a$a;->bmr:Ljava/nio/ByteBuffer;

    return-object v0
.end method

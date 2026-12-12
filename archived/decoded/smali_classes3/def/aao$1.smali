.class Ldef/aao$1;
.super Ldef/aal;
.source "BasicContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Ldef/aal;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected A(Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 0

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

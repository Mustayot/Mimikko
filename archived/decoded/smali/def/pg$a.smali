.class Ldef/pg$a;
.super Ljava/lang/Object;
.source "ByteBufferGifDecoder.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/pg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a(Ldef/li$a;Ldef/lk;Ljava/nio/ByteBuffer;I)Ldef/li;
    .locals 1

    .line 147
    new-instance v0, Ldef/ln;

    invoke-direct {v0, p1, p2, p3, p4}, Ldef/ln;-><init>(Ldef/li$a;Ldef/lk;Ljava/nio/ByteBuffer;I)V

    return-object v0
.end method

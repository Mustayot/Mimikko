.class public Ldef/ub;
.super Ldef/ss;
.source "NullMediaHeaderBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "nmhd"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "nmhd"

    .line 29
    invoke-direct {p0, v0}, Ldef/ss;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public A(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 39
    invoke-virtual {p0, p1}, Ldef/ub;->F(Ljava/nio/ByteBuffer;)J

    return-void
.end method

.method protected B(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 44
    invoke-virtual {p0, p1}, Ldef/ub;->G(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method protected BS()J
    .locals 2

    const-wide/16 v0, 0x4

    return-wide v0
.end method

.class public Ldef/amb;
.super Ljava/lang/Object;
.source "ChannelConstants.java"


# static fields
.field public static final btZ:I = -0x77eeaa01

.field public static final bua:Ljava/lang/String; = "UTF-8"

.field static final bub:I = 0x2

.field static final buc:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    .line 27
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Ldef/amb;->buc:[B

    return-void

    :array_0
    .array-data 1
        0x6ct
        0x74t
        0x6ct
        0x6ft
        0x76t
        0x65t
        0x7at
        0x68t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.class Ldef/amf$a;
.super Ljava/lang/Object;
.source "ApkSignatureSchemeV2Verifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/amf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final buA:Ljava/nio/ByteBuffer;

.field private final buw:Ljava/nio/ByteBuffer;

.field private final bux:J

.field private final buy:J

.field private final buz:J


# direct methods
.method private constructor <init>(Ljava/nio/ByteBuffer;JJJLjava/nio/ByteBuffer;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Ldef/amf$a;->buw:Ljava/nio/ByteBuffer;

    .line 104
    iput-wide p2, p0, Ldef/amf$a;->bux:J

    .line 105
    iput-wide p4, p0, Ldef/amf$a;->buy:J

    .line 106
    iput-wide p6, p0, Ldef/amf$a;->buz:J

    .line 107
    iput-object p8, p0, Ldef/amf$a;->buA:Ljava/nio/ByteBuffer;

    return-void
.end method

.method synthetic constructor <init>(Ljava/nio/ByteBuffer;JJJLjava/nio/ByteBuffer;Ldef/amf$1;)V
    .locals 0

    .line 71
    invoke-direct/range {p0 .. p8}, Ldef/amf$a;-><init>(Ljava/nio/ByteBuffer;JJJLjava/nio/ByteBuffer;)V

    return-void
.end method

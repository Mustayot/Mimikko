.class public Ldef/aga;
.super Ldef/afu;
.source "GenericHeader.java"


# static fields
.field public static bmp:Ljava/util/UUID;


# instance fields
.field aET:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "00000000-0000-0000-0000-000000000000"

    .line 29
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Ldef/aga;->bmp:Ljava/util/UUID;

    .line 32
    sget-object v0, Ldef/afu;->blY:Ljava/util/Map;

    sget-object v1, Ldef/aga;->bmp:Ljava/util/UUID;

    const-class v2, Ldef/aga;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ldef/afu;-><init>()V

    return-void
.end method


# virtual methods
.method public H(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 44
    iput-object p1, p0, Ldef/aga;->aET:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public NP()Ljava/util/UUID;
    .locals 1

    .line 39
    sget-object v0, Ldef/aga;->bmp:Ljava/util/UUID;

    return-object v0
.end method

.method public getData()Ljava/nio/ByteBuffer;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/aga;->aET:Ljava/nio/ByteBuffer;

    return-object v0
.end method

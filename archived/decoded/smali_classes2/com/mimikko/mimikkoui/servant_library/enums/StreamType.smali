.class public final enum Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;
.super Ljava/lang/Enum;
.source "StreamType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_DTMF:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_NOTIFICATION:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_RING:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_SYSTEM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field public static final enum STREAM_VOICE_CALL:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

.field private static final synthetic cLx:[Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;


# instance fields
.field systemStreamType:I

.field type:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 9
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_ALARM"

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2, v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 10
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_DTMF"

    const/16 v4, 0x8

    const/4 v5, 0x1

    invoke-direct {v0, v1, v5, v4, v4}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_DTMF:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 11
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_MUSIC"

    const/4 v4, 0x3

    const/4 v6, 0x2

    invoke-direct {v0, v1, v6, v4, v4}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 12
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_NOTIFICATION"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v4, v7, v7}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_NOTIFICATION:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 13
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_RING"

    invoke-direct {v0, v1, v2, v6, v6}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_RING:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 14
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_SYSTEM"

    invoke-direct {v0, v1, v7, v5, v5}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_SYSTEM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 15
    new-instance v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const-string v1, "STREAM_VOICE_CALL"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8, v3, v3}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_VOICE_CALL:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    const/4 v0, 0x7

    .line 8
    new-array v0, v0, [Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_ALARM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_DTMF:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_NOTIFICATION:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_RING:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_SYSTEM:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v7

    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_VOICE_CALL:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    aput-object v1, v0, v8

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->cLx:[Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput p3, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->type:I

    .line 22
    iput p4, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->systemStreamType:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;
    .locals 1

    .line 8
    const-class v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;
    .locals 1

    .line 8
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->cLx:[Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    return-object v0
.end method


# virtual methods
.method public getSystemStreamType()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->systemStreamType:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->type:I

    return v0
.end method

.method public setSystemStreamType(I)V
    .locals 0

    .line 38
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->systemStreamType:I

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->type:I

    return-void
.end method

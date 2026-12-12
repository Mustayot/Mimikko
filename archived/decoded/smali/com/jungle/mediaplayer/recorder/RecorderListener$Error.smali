.class public final enum Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;
.super Ljava/lang/Enum;
.source "RecorderListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/recorder/RecorderListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Error"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum NoAudioOutputFile:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

.field public static final enum NoRecordPermission:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

.field public static final enum RecordInternalFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

.field public static final enum StartFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

.field private static final synthetic bru:[Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 24
    new-instance v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    const-string v1, "StartFailed"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->StartFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    .line 25
    new-instance v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    const-string v1, "RecordInternalFailed"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->RecordInternalFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    .line 26
    new-instance v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    const-string v1, "NoRecordPermission"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->NoRecordPermission:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    .line 27
    new-instance v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    const-string v1, "NoAudioOutputFile"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->NoAudioOutputFile:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    const/4 v0, 0x4

    .line 23
    new-array v0, v0, [Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    sget-object v1, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->StartFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    aput-object v1, v0, v2

    sget-object v1, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->RecordInternalFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    aput-object v1, v0, v3

    sget-object v1, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->NoRecordPermission:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    aput-object v1, v0, v4

    sget-object v1, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->NoAudioOutputFile:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    aput-object v1, v0, v5

    sput-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->bru:[Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;
    .locals 1

    .line 23
    const-class v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    return-object p0
.end method

.method public static values()[Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;
    .locals 1

    .line 23
    sget-object v0, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->bru:[Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-virtual {v0}, [Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    return-object v0
.end method

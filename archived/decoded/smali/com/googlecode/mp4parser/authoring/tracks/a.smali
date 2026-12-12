.class public Lcom/googlecode/mp4parser/authoring/tracks/a;
.super Ldef/aay;
.source "AACTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/a$a;
    }
.end annotation


# static fields
.field static bbO:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static bbP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private aND:Ldef/aap;

.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baO:Ldef/uk;

.field baT:Ldef/abg;

.field bbQ:[J

.field bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

.field bbS:I

.field bbT:J

.field bbU:J

.field private lang:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    .line 40
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "AAC Main"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "AAC LC (Low Complexity)"

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "AAC SSR (Scalable Sample Rate)"

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "AAC LTP (Long Term Prediction)"

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "SBR (Spectral Band Replication)"

    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v6, 0x6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "AAC Scalable"

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/4 v7, 0x7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "TwinVQ"

    invoke-interface {v0, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v8, 0x8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "CELP (Code Excited Linear Prediction)"

    invoke-interface {v0, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v9, 0x9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "HXVC (Harmonic Vector eXcitation Coding)"

    invoke-interface {v0, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v10, 0xa

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "Reserved"

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v11, 0xb

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Reserved"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0xc

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "TTSI (Text-To-Speech Interface)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0xd

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Main Synthesis"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0xe

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Wavetable Synthesis"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0xf

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "General MIDI"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x10

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Algorithmic Synthesis and Audio Effects"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER (Error Resilient) AAC LC"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Reserved"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER AAC LTP"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER AAC Scalable"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x15

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER TwinVQ"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x16

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER BSAC (Bit-Sliced Arithmetic Coding)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x17

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER AAC LD (Low Delay)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x18

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER CELP"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x19

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER HVXC"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1a

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER HILN (Harmonic and Individual Lines plus Noise)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1b

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER Parametric"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SSC (SinuSoidal Coding)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1d

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "PS (Parametric Stereo)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1e

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "MPEG Surround"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x1f

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "(Escape value)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x20

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Layer-1"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x21

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Layer-2"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x22

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Layer-3"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x23

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "DST (Direct Stream Transfer)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x24

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ALS (Audio Lossless)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x25

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SLS (Scalable LosslesS)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x26

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SLS non-core"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x27

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "ER AAC ELD (Enhanced Low Delay)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x28

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SMR (Symbolic Music Representation) Simple"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x29

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SMR Main"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x2a

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "USAC (Unified Speech and Audio Coding) (no SBR)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x2b

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "SAOC (Spatial Audio Object Coding)"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x2c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "LD MPEG Surround"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbO:Ljava/util/Map;

    const/16 v12, 0x2d

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "USAC"

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    .line 90
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const v12, 0x17700

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x0

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const v13, 0x15888

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v0, v15, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const v13, 0xfa00

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v0, v15, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const v13, 0xbb80

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const v13, 0xac44

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x7d00

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x5dc0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x5622

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x3e80

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x2ee0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x2b11

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    const/16 v13, 0x1f40

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v0, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v12, 0x15888

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0xfa00

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0xbb80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0xac44

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x7d00

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x5dc0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x5622

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x3e80

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2ee0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x2b11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x1f40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ldef/aap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "eng"

    .line 135
    invoke-direct {p0, p1, v0}, Lcom/googlecode/mp4parser/authoring/tracks/a;-><init>(Ldef/aap;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ldef/aap;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 116
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    const-string v0, "eng"

    .line 127
    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->lang:Ljava/lang/String;

    .line 139
    iput-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->lang:Ljava/lang/String;

    .line 140
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aND:Ldef/aap;

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    .line 142
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/a;->c(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    .line 144
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget p1, p1, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcb:I

    int-to-double v0, p1

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    .line 145
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    .line 148
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 149
    iget-object v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v5, 0x0

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_2

    const-wide/16 v0, 0x8

    mul-long v5, v5, v0

    long-to-double v0, v5

    .line 168
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    double-to-int p1, v0

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbU:J

    const/16 p1, 0x600

    .line 170
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbS:I

    .line 172
    new-instance p1, Ldef/uk;

    invoke-direct {p1}, Ldef/uk;-><init>()V

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baO:Ldef/uk;

    .line 173
    new-instance p1, Ldef/wg;

    const-string v0, "mp4a"

    invoke-direct {p1, v0}, Ldef/wg;-><init>(Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcc:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1

    const/16 v0, 0x8

    .line 175
    invoke-virtual {p1, v0}, Ldef/wg;->ei(I)V

    goto :goto_1

    .line 177
    :cond_1
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcc:I

    invoke-virtual {p1, v0}, Ldef/wg;->ei(I)V

    .line 179
    :goto_1
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v0, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcb:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Ldef/wg;->aI(J)V

    const/4 v0, 0x1

    .line 180
    invoke-virtual {p1, v0}, Ldef/wg;->eh(I)V

    const/16 v0, 0x10

    .line 181
    invoke-virtual {p1, v0}, Ldef/wg;->dN(I)V

    .line 184
    new-instance v0, Ldef/aer;

    invoke-direct {v0}, Ldef/aer;-><init>()V

    .line 185
    new-instance v1, Ldef/afa;

    invoke-direct {v1}, Ldef/afa;-><init>()V

    .line 186
    invoke-virtual {v1, v8}, Ldef/afa;->gP(I)V

    .line 188
    new-instance v2, Ldef/afh;

    invoke-direct {v2}, Ldef/afh;-><init>()V

    const/4 v3, 0x2

    .line 189
    invoke-virtual {v2, v3}, Ldef/afh;->gX(I)V

    .line 190
    invoke-virtual {v1, v2}, Ldef/afa;->a(Ldef/afh;)V

    .line 192
    new-instance v2, Ldef/aex;

    invoke-direct {v2}, Ldef/aex;-><init>()V

    const/16 v4, 0x40

    .line 193
    invoke-virtual {v2, v4}, Ldef/aex;->gL(I)V

    const/4 v4, 0x5

    .line 194
    invoke-virtual {v2, v4}, Ldef/aex;->setStreamType(I)V

    .line 195
    iget v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbS:I

    invoke-virtual {v2, v4}, Ldef/aex;->gN(I)V

    .line 196
    iget-wide v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbT:J

    invoke-virtual {v2, v4, v5}, Ldef/aex;->bl(J)V

    .line 197
    iget-wide v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbU:J

    invoke-virtual {v2, v4, v5}, Ldef/aex;->bj(J)V

    .line 199
    new-instance v4, Ldef/aet;

    invoke-direct {v4}, Ldef/aet;-><init>()V

    .line 200
    invoke-virtual {v4, v3}, Ldef/aet;->gG(I)V

    .line 201
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v3, v3, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bbY:I

    invoke-virtual {v4, v3}, Ldef/aet;->gH(I)V

    .line 202
    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v3, v3, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcc:I

    invoke-virtual {v4, v3}, Ldef/aet;->gJ(I)V

    .line 203
    invoke-virtual {v2, v4}, Ldef/aex;->a(Ldef/aet;)V

    .line 205
    invoke-virtual {v1, v2}, Ldef/afa;->a(Ldef/aex;)V

    .line 207
    invoke-virtual {v1}, Ldef/afa;->MM()Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 208
    invoke-virtual {v0, v1}, Ldef/aer;->a(Ldef/afa;)V

    .line 209
    invoke-virtual {v0, v2}, Ldef/aer;->C(Ljava/nio/ByteBuffer;)V

    .line 210
    invoke-virtual {p1, v0}, Ldef/wg;->b(Ldef/sv;)V

    .line 211
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baO:Ldef/uk;

    invoke-virtual {v0, p1}, Ldef/uk;->b(Ldef/sv;)V

    .line 213
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 214
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 215
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    invoke-virtual {p1, p2}, Ldef/abg;->setLanguage(Ljava/lang/String;)V

    .line 216
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Ldef/abg;->setVolume(F)V

    .line 217
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    iget-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget p2, p2, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcb:I

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Ldef/abg;->ai(J)V

    .line 218
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [J

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbQ:[J

    .line 219
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbQ:[J

    const-wide/16 v0, 0x400

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->fill([JJ)V

    return-void

    .line 149
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/abd;

    .line 150
    invoke-interface {v7}, Ldef/abd;->getSize()J

    move-result-wide v9

    long-to-int v7, v9

    int-to-long v9, v7

    add-long/2addr v5, v9

    .line 152
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 153
    :goto_2
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v7

    int-to-double v9, v7

    cmpl-double v7, v9, v0

    if-gtz v7, :cond_4

    .line 156
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v7

    double-to-int v9, v0

    if-ne v7, v9, :cond_0

    .line 158
    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_3

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    int-to-double v7, v8

    .line 161
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v9

    int-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v9

    mul-double v7, v7, v0

    .line 162
    iget-wide v9, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbT:J

    long-to-double v9, v9

    cmpl-double v11, v7, v9

    if-lez v11, :cond_0

    double-to-int v7, v7

    int-to-long v7, v7

    .line 163
    iput-wide v7, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbT:J

    goto/16 :goto_0

    .line 158
    :cond_3
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 159
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v8, v9

    goto :goto_3

    .line 154
    :cond_4
    invoke-virtual {p1}, Ljava/util/LinkedList;->pop()Ljava/lang/Object;

    goto :goto_2
.end method

.method static synthetic a(Lcom/googlecode/mp4parser/authoring/tracks/a;)Ldef/aap;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aND:Ldef/aap;

    return-object p0
.end method

.method private b(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/a$a;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    new-instance v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    invoke-direct {v0, p0}, Lcom/googlecode/mp4parser/authoring/tracks/a$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/a;)V

    const/4 v1, 0x7

    .line 283
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 284
    :cond_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    if-lt v3, v1, :cond_4

    .line 290
    new-instance v1, Ldef/aev;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-direct {v1, v2}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 v2, 0xc

    .line 291
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v2

    const/16 v3, 0xfff

    if-ne v2, v3, :cond_3

    const/4 v2, 0x1

    .line 295
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v3

    iput v3, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bbZ:I

    const/4 v3, 0x2

    .line 296
    invoke-virtual {v1, v3}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->aMz:I

    .line 297
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bca:I

    .line 298
    invoke-virtual {v1, v3}, Ldef/aev;->gK(I)I

    move-result v4

    add-int/2addr v4, v2

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->profile:I

    const/4 v4, 0x4

    .line 300
    invoke-virtual {v1, v4}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bbY:I

    .line 301
    sget-object v4, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbP:Ljava/util/Map;

    iget v5, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bbY:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcb:I

    .line 302
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    const/4 v4, 0x3

    .line 303
    invoke-virtual {v1, v4}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcc:I

    .line 304
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcd:I

    .line 305
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->home:I

    .line 306
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bce:I

    .line 307
    invoke-virtual {v1, v2}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcf:I

    const/16 v4, 0xd

    .line 308
    invoke-virtual {v1, v4}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcg:I

    const/16 v4, 0xb

    .line 310
    invoke-virtual {v1, v4}, Ldef/aev;->gK(I)I

    move-result v4

    iput v4, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bch:I

    .line 311
    invoke-virtual {v1, v3}, Ldef/aev;->gK(I)I

    move-result v1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bci:I

    .line 312
    iget v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bci:I

    if-ne v1, v2, :cond_2

    .line 315
    iget v1, v0, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bca:I

    if-nez v1, :cond_1

    .line 316
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {p1, v1}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    :cond_1
    return-object v0

    .line 313
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "This muxer can only work with 1 AAC frame per ADTS frame"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 293
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Expected Start Word 0xfff"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 285
    :cond_4
    invoke-interface {p1, v2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    const/4 p1, 0x0

    return-object p1
.end method

.method private c(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/a$a;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 325
    :goto_0
    invoke-direct {p0, p1}, Lcom/googlecode/mp4parser/authoring/tracks/a;->b(Ldef/aap;)Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    if-nez v0, :cond_1

    move-object v0, v1

    .line 330
    :cond_1
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v4

    .line 331
    iget v2, v1, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcg:I

    invoke-virtual {v1}, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->getSize()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-long v6, v2

    .line 332
    iget-object v8, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    new-instance v9, Lcom/googlecode/mp4parser/authoring/tracks/a$1;

    move-object v2, v9

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/googlecode/mp4parser/authoring/tracks/a$1;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/a;JJ)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 349
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v2

    iget v4, v1, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcg:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-virtual {v1}, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->getSize()I

    move-result v1

    int-to-long v4, v1

    sub-long/2addr v2, v4

    invoke-interface {p1, v2, v3}, Ldef/aap;->aO(J)V

    goto :goto_0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baO:Ldef/uk;

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 251
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbQ:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->close()V

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "soun"

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AACTrackImpl{sampleRate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 357
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v1, v1, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelconfig="

    .line 358
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/a;->bbR:Lcom/googlecode/mp4parser/authoring/tracks/a$a;

    iget v1, v1, Lcom/googlecode/mp4parser/authoring/tracks/a$a;->bcc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 359
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 356
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

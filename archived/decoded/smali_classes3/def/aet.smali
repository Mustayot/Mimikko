.class public Ldef/aet;
.super Ldef/aeu;
.source "AudioSpecificConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aet$a;,
        Ldef/aet$b;
    }
.end annotation

.annotation runtime Ldef/aez;
    Nb = {
        0x5
    }
    Nc = 0x40
.end annotation


# static fields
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

.field public static bjI:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field bjG:[B

.field public bjH:Ldef/aet$a;

.field public bjJ:I

.field public bjK:I

.field public bjL:I

.field public bjM:I

.field public bjN:I

.field public bjO:Z

.field public bjP:Z

.field public bjQ:I

.field public bjR:I

.field public bjS:I

.field public bjT:I

.field public bjU:I

.field public bjV:I

.field public bjW:I

.field public bjX:I

.field public bjY:I

.field public bjZ:I

.field public bka:I

.field public bkb:I

.field public bkc:I

.field public bkd:I

.field public bke:I

.field public bkf:Z

.field public bkg:Z

.field public bkh:Z

.field public bki:I

.field public bkj:Z

.field public bkk:I

.field public bkl:I

.field public bkm:I

.field public bkn:I

.field public bko:I

.field public bkp:I

.field public bkq:I

.field public bkr:I

.field public bks:I

.field public bkt:I

.field public bku:I

.field public bkv:I

.field public bkw:I

.field public bkx:I

.field public bky:Z


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 273
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    .line 274
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    .line 906
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0x17700

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 907
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x15888

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 908
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v4, 0xfa00

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 909
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0xbb80

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 910
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const v6, 0xac44

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 911
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x7d00

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 912
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v6, 0x6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x5dc0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 913
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/4 v7, 0x7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x5622

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v0, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 914
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/16 v8, 0x8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x3e80

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v0, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 915
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/16 v9, 0x9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x2ee0

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 916
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/16 v10, 0xa

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x2b11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 917
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    const/16 v11, 0xb

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x1f40

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v0, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 963
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v12, "AAC main"

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 964
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "AAC LC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 965
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "AAC SSR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 966
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "AAC LTP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 967
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SBR"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 968
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "AAC Scalable"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 969
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "TwinVQ"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 970
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "CELP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 971
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "HVXC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 972
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "(reserved)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 973
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "(reserved)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "TTSI"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 975
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Main synthetic"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 976
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Wavetable synthesis"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 977
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0xf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "General MIDI"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 978
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Algorithmic Synthesis and Audio FX"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 979
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER AAC LC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 980
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "(reserved)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 981
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER AAC LTP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER AAC Scalable"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 983
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER TwinVQ"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 984
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER BSAC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER AAC LD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER CELP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 987
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER HVXC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER HILN"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 989
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER Parametric"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 990
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SSC"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "MPEG Surround"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x1f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "(escape)"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Layer-1"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 995
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x21

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Layer-2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x22

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Layer-3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 997
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x23

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "DST"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 998
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x24

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ALS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 999
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x25

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SLS"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1000
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x26

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SLS non-core"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1001
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x27

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ER AAC ELD"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x28

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SMR Simple"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1003
    sget-object v0, Ldef/aet;->bjI:Ljava/util/Map;

    const/16 v1, 0x29

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SMR Main"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 268
    invoke-direct {p0}, Ldef/aeu;-><init>()V

    return-void
.end method

.method private MK()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private a(Ldef/aev;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 656
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v0

    const/16 v1, 0x1f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    .line 658
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result p1

    add-int/lit8 v0, p1, 0x20

    :cond_0
    return v0
.end method

.method private a(IIILdef/aev;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x1

    .line 668
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet;->bjY:I

    .line 669
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet;->bjZ:I

    .line 670
    iget v0, p0, Ldef/aet;->bjZ:I

    if-ne v0, p1, :cond_0

    const/16 v0, 0xe

    .line 671
    invoke-virtual {p4, v0}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet;->bka:I

    .line 673
    :cond_0
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet;->bkb:I

    if-eqz p2, :cond_7

    const/4 p2, 0x6

    const/16 v0, 0x14

    if-eq p3, p2, :cond_1

    if-ne p3, v0, :cond_2

    :cond_1
    const/4 p2, 0x3

    .line 679
    invoke-virtual {p4, p2}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bkc:I

    .line 681
    :cond_2
    iget p2, p0, Ldef/aet;->bkb:I

    if-ne p2, p1, :cond_6

    const/16 p2, 0x16

    if-ne p3, p2, :cond_3

    const/4 p2, 0x5

    .line 683
    invoke-virtual {p4, p2}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bkd:I

    const/16 p2, 0xb

    .line 684
    invoke-virtual {p4, p2}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bke:I

    :cond_3
    const/16 p2, 0x11

    if-eq p3, p2, :cond_4

    const/16 p2, 0x13

    if-eq p3, p2, :cond_4

    if-eq p3, v0, :cond_4

    const/16 p2, 0x17

    if-ne p3, p2, :cond_5

    .line 688
    :cond_4
    invoke-virtual {p4}, Ldef/aev;->IY()Z

    move-result p2

    iput-boolean p2, p0, Ldef/aet;->bkf:Z

    .line 689
    invoke-virtual {p4}, Ldef/aev;->IY()Z

    move-result p2

    iput-boolean p2, p0, Ldef/aet;->bkg:Z

    .line 690
    invoke-virtual {p4}, Ldef/aev;->IY()Z

    move-result p2

    iput-boolean p2, p0, Ldef/aet;->bkh:Z

    .line 692
    :cond_5
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bki:I

    .line 698
    :cond_6
    iput-boolean p1, p0, Ldef/aet;->bkj:Z

    return-void

    .line 675
    :cond_7
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "can\'t parse program_config_element yet"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private b(IIILdef/aev;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 712
    invoke-virtual {p4, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bkk:I

    .line 713
    iget v1, p0, Ldef/aet;->bkk:I

    if-ne v1, v0, :cond_0

    .line 714
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aet;->c(IIILdef/aev;)V

    goto :goto_0

    .line 716
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aet;->f(IIILdef/aev;)V

    :goto_0
    return-void
.end method

.method private c(IIILdef/aev;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 737
    invoke-virtual {p4, v0}, Ldef/aev;->gK(I)I

    move-result v0

    iput v0, p0, Ldef/aet;->bkl:I

    .line 739
    iget v0, p0, Ldef/aet;->bkl:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 740
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aet;->d(IIILdef/aev;)V

    .line 742
    :cond_0
    iget v0, p0, Ldef/aet;->bkl:I

    if-eqz v0, :cond_1

    .line 743
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/aet;->e(IIILdef/aev;)V

    .line 746
    :cond_1
    invoke-virtual {p4, v1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkm:I

    .line 747
    iput-boolean v1, p0, Ldef/aet;->bky:Z

    return-void
.end method

.method private d(IIILdef/aev;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x1

    .line 762
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bkn:I

    const/4 p2, 0x2

    .line 763
    invoke-virtual {p4, p2}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bko:I

    .line 764
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bkp:I

    .line 766
    iget p2, p0, Ldef/aet;->bkp:I

    if-ne p2, p1, :cond_0

    .line 767
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkq:I

    :cond_0
    return-void
.end method

.method private e(IIILdef/aev;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x1

    .line 782
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkr:I

    const/16 p1, 0x8

    .line 783
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bks:I

    const/4 p1, 0x4

    .line 784
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkt:I

    const/16 p1, 0xc

    .line 785
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bku:I

    const/4 p1, 0x2

    .line 786
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkv:I

    return-void
.end method

.method private f(IIILdef/aev;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p1, 0x1

    .line 799
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p2

    iput p2, p0, Ldef/aet;->bkw:I

    .line 800
    iget p2, p0, Ldef/aet;->bkw:I

    if-ne p2, p1, :cond_0

    const/4 p1, 0x2

    .line 801
    invoke-virtual {p4, p1}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bkx:I

    :cond_0
    return-void
.end method


# virtual methods
.method public ML()I
    .locals 2

    .line 630
    iget v0, p0, Ldef/aet;->bjJ:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 631
    invoke-direct {p0}, Ldef/aet;->MK()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    return v0

    .line 633
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "can\'t serialize that yet"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public MM()Ljava/nio/ByteBuffer;
    .locals 5

    .line 639
    invoke-virtual {p0}, Ldef/aet;->ML()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x5

    .line 640
    invoke-static {v0, v1}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 641
    invoke-virtual {p0}, Ldef/aet;->ML()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-static {v0, v2}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 642
    new-instance v2, Ldef/aew;

    invoke-direct {v2, v0}, Ldef/aew;-><init>(Ljava/nio/ByteBuffer;)V

    .line 643
    iget v3, p0, Ldef/aet;->bjJ:I

    invoke-virtual {v2, v3, v1}, Ldef/aew;->aS(II)V

    .line 644
    iget v1, p0, Ldef/aet;->bjK:I

    const/4 v3, 0x4

    invoke-virtual {v2, v1, v3}, Ldef/aew;->aS(II)V

    .line 645
    iget v1, p0, Ldef/aet;->bjK:I

    const/16 v4, 0xf

    if-eq v1, v4, :cond_0

    .line 648
    iget v1, p0, Ldef/aet;->bjM:I

    invoke-virtual {v2, v1, v3}, Ldef/aew;->aS(II)V

    return-object v0

    .line 646
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "can\'t serialize that yet"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public MN()[B
    .locals 1

    .line 806
    iget-object v0, p0, Ldef/aet;->bjG:[B

    return-object v0
.end method

.method public MO()I
    .locals 1

    .line 810
    iget v0, p0, Ldef/aet;->bjJ:I

    return v0
.end method

.method public MP()I
    .locals 1

    .line 814
    iget v0, p0, Ldef/aet;->bjN:I

    return v0
.end method

.method public MQ()I
    .locals 2

    .line 1087
    iget v0, p0, Ldef/aet;->bjK:I

    const/16 v1, 0xf

    if-ne v0, v1, :cond_0

    iget v0, p0, Ldef/aet;->bjL:I

    goto :goto_0

    :cond_0
    sget-object v0, Ldef/aet;->bbP:Ljava/util/Map;

    iget v1, p0, Ldef/aet;->bjK:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    return v0
.end method

.method public V(Ljava/nio/ByteBuffer;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 325
    iget v1, p0, Ldef/aet;->bkT:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 326
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget v2, p0, Ldef/aet;->bkT:I

    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 329
    iget p1, p0, Ldef/aet;->bkT:I

    new-array p1, p1, [B

    iput-object p1, p0, Ldef/aet;->bjG:[B

    .line 330
    iget-object p1, p0, Ldef/aet;->bjG:[B

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 331
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 333
    new-instance p1, Ldef/aev;

    invoke-direct {p1, v0}, Ldef/aev;-><init>(Ljava/nio/ByteBuffer;)V

    .line 334
    invoke-direct {p0, p1}, Ldef/aet;->a(Ldef/aev;)I

    move-result v0

    iput v0, p0, Ldef/aet;->bjJ:I

    const/4 v0, 0x4

    .line 335
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjK:I

    .line 337
    iget v1, p0, Ldef/aet;->bjK:I

    const/16 v2, 0x18

    const/16 v3, 0xf

    if-ne v1, v3, :cond_0

    .line 338
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjL:I

    .line 341
    :cond_0
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjM:I

    .line 343
    iget v1, p0, Ldef/aet;->bjJ:I

    const/16 v4, 0x16

    const/16 v5, 0x1d

    const/4 v6, 0x1

    const/4 v7, 0x5

    if-eq v1, v7, :cond_2

    .line 344
    iget v1, p0, Ldef/aet;->bjJ:I

    if-ne v1, v5, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 357
    iput v1, p0, Ldef/aet;->bjN:I

    goto :goto_1

    .line 345
    :cond_2
    :goto_0
    iput v7, p0, Ldef/aet;->bjN:I

    .line 346
    iput-boolean v6, p0, Ldef/aet;->bjO:Z

    .line 347
    iget v1, p0, Ldef/aet;->bjJ:I

    if-ne v1, v5, :cond_3

    .line 348
    iput-boolean v6, p0, Ldef/aet;->bjP:Z

    .line 350
    :cond_3
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjQ:I

    .line 351
    iget v1, p0, Ldef/aet;->bjQ:I

    if-ne v1, v3, :cond_4

    .line 352
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjR:I

    .line 353
    :cond_4
    invoke-direct {p0, p1}, Ldef/aet;->a(Ldef/aev;)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjJ:I

    .line 354
    iget v1, p0, Ldef/aet;->bjJ:I

    if-ne v1, v4, :cond_5

    .line 355
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjS:I

    .line 360
    :cond_5
    :goto_1
    iget v1, p0, Ldef/aet;->bjJ:I

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_2

    .line 442
    :pswitch_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse SymbolicMusicSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 438
    :pswitch_2
    new-instance v1, Ldef/aet$a;

    iget v5, p0, Ldef/aet;->bjM:I

    invoke-direct {v1, p0, v5, p1}, Ldef/aet$a;-><init>(Ldef/aet;ILdef/aev;)V

    iput-object v1, p0, Ldef/aet;->bjH:Ldef/aet$a;

    goto/16 :goto_2

    .line 434
    :pswitch_3
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse SLSSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 428
    :pswitch_4
    invoke-virtual {p1, v7}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bjU:I

    .line 429
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse ALSSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 424
    :pswitch_5
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse DSTSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 420
    :pswitch_6
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse MPEG_1_2_SpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 413
    :pswitch_7
    invoke-virtual {p1, v6}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bjT:I

    .line 414
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse SpatialSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 409
    :pswitch_8
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse SSCSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 405
    :pswitch_9
    iget v1, p0, Ldef/aet;->bjK:I

    iget v5, p0, Ldef/aet;->bjM:I

    iget v8, p0, Ldef/aet;->bjJ:I

    invoke-direct {p0, v1, v5, v8, p1}, Ldef/aet;->b(IIILdef/aev;)V

    goto :goto_2

    .line 400
    :pswitch_a
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse ErrorResilientHvxcSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 396
    :pswitch_b
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse ErrorResilientCelpSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 392
    :pswitch_c
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse StructuredAudioSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 385
    :pswitch_d
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse TTSSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 381
    :pswitch_e
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse HvxcSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 377
    :pswitch_f
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse CelpSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 373
    :pswitch_10
    iget v1, p0, Ldef/aet;->bjK:I

    iget v5, p0, Ldef/aet;->bjM:I

    iget v8, p0, Ldef/aet;->bjJ:I

    invoke-direct {p0, v1, v5, v8, p1}, Ldef/aet;->a(IIILdef/aev;)V

    .line 449
    :goto_2
    iget v1, p0, Ldef/aet;->bjJ:I

    const/16 v5, 0x11

    if-eq v1, v5, :cond_6

    const/16 v5, 0x27

    if-eq v1, v5, :cond_6

    packed-switch v1, :pswitch_data_1

    goto :goto_3

    :cond_6
    :pswitch_11
    const/4 v1, 0x2

    .line 461
    invoke-virtual {p1, v1}, Ldef/aev;->gK(I)I

    move-result v5

    iput v5, p0, Ldef/aet;->bjV:I

    .line 462
    iget v5, p0, Ldef/aet;->bjV:I

    if-eq v5, v1, :cond_d

    iget v1, p0, Ldef/aet;->bjV:I

    const/4 v5, 0x3

    if-eq v1, v5, :cond_d

    .line 466
    iget v1, p0, Ldef/aet;->bjV:I

    if-ne v1, v5, :cond_8

    .line 467
    invoke-virtual {p1, v6}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjW:I

    .line 468
    iget v1, p0, Ldef/aet;->bjW:I

    if-eqz v1, :cond_7

    goto :goto_3

    .line 470
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "not implemented"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 475
    :cond_8
    :goto_3
    iget v1, p0, Ldef/aet;->bjN:I

    if-eq v1, v7, :cond_c

    invoke-virtual {p1}, Ldef/aev;->MU()I

    move-result v1

    const/16 v5, 0x10

    if-lt v1, v5, :cond_c

    const/16 v1, 0xb

    .line 476
    invoke-virtual {p1, v1}, Ldef/aev;->gK(I)I

    move-result v5

    iput v5, p0, Ldef/aet;->bjX:I

    .line 477
    iget v5, p0, Ldef/aet;->bjX:I

    const/16 v6, 0x2b7

    if-ne v5, v6, :cond_c

    .line 478
    invoke-direct {p0, p1}, Ldef/aet;->a(Ldef/aev;)I

    move-result v5

    iput v5, p0, Ldef/aet;->bjN:I

    .line 479
    iget v5, p0, Ldef/aet;->bjN:I

    if-ne v5, v7, :cond_a

    .line 480
    invoke-virtual {p1}, Ldef/aev;->IY()Z

    move-result v5

    iput-boolean v5, p0, Ldef/aet;->bjO:Z

    .line 481
    iget-boolean v5, p0, Ldef/aet;->bjO:Z

    if-eqz v5, :cond_a

    .line 482
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v5

    iput v5, p0, Ldef/aet;->bjQ:I

    .line 483
    iget v5, p0, Ldef/aet;->bjQ:I

    if-ne v5, v3, :cond_9

    .line 484
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v5

    iput v5, p0, Ldef/aet;->bjR:I

    .line 486
    :cond_9
    invoke-virtual {p1}, Ldef/aev;->MU()I

    move-result v5

    const/16 v6, 0xc

    if-lt v5, v6, :cond_a

    .line 487
    invoke-virtual {p1, v1}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjX:I

    .line 488
    iget v1, p0, Ldef/aet;->bjX:I

    const/16 v5, 0x548

    if-ne v1, v5, :cond_a

    .line 489
    invoke-virtual {p1}, Ldef/aev;->IY()Z

    move-result v1

    iput-boolean v1, p0, Ldef/aet;->bjP:Z

    .line 494
    :cond_a
    iget v1, p0, Ldef/aet;->bjN:I

    if-ne v1, v4, :cond_c

    .line 495
    invoke-virtual {p1}, Ldef/aev;->IY()Z

    move-result v1

    iput-boolean v1, p0, Ldef/aet;->bjO:Z

    .line 496
    iget-boolean v1, p0, Ldef/aet;->bjO:Z

    if-eqz v1, :cond_b

    .line 497
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjQ:I

    .line 498
    iget v1, p0, Ldef/aet;->bjQ:I

    if-ne v1, v3, :cond_b

    .line 499
    invoke-virtual {p1, v2}, Ldef/aev;->gK(I)I

    move-result v1

    iput v1, p0, Ldef/aet;->bjR:I

    .line 502
    :cond_b
    invoke-virtual {p1, v0}, Ldef/aev;->gK(I)I

    move-result p1

    iput p1, p0, Ldef/aet;->bjS:I

    :cond_c
    return-void

    .line 463
    :cond_d
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "can\'t parse ErrorProtectionSpecificConfig yet"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_0
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_0
        :pswitch_0
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_10
        :pswitch_0
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
    .end packed-switch
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2d

    .line 1099
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto/16 :goto_0

    .line 1103
    :cond_1
    check-cast p1, Ldef/aet;

    .line 1105
    iget-boolean v2, p0, Ldef/aet;->bkg:Z

    iget-boolean v3, p1, Ldef/aet;->bkg:Z

    if-eq v2, v3, :cond_2

    return v1

    .line 1108
    :cond_2
    iget-boolean v2, p0, Ldef/aet;->bkf:Z

    iget-boolean v3, p1, Ldef/aet;->bkf:Z

    if-eq v2, v3, :cond_3

    return v1

    .line 1111
    :cond_3
    iget-boolean v2, p0, Ldef/aet;->bkh:Z

    iget-boolean v3, p1, Ldef/aet;->bkh:Z

    if-eq v2, v3, :cond_4

    return v1

    .line 1114
    :cond_4
    iget v2, p0, Ldef/aet;->bjJ:I

    iget v3, p1, Ldef/aet;->bjJ:I

    if-eq v2, v3, :cond_5

    return v1

    .line 1117
    :cond_5
    iget v2, p0, Ldef/aet;->bjM:I

    iget v3, p1, Ldef/aet;->bjM:I

    if-eq v2, v3, :cond_6

    return v1

    .line 1120
    :cond_6
    iget v2, p0, Ldef/aet;->bka:I

    iget v3, p1, Ldef/aet;->bka:I

    if-eq v2, v3, :cond_7

    return v1

    .line 1123
    :cond_7
    iget v2, p0, Ldef/aet;->bjZ:I

    iget v3, p1, Ldef/aet;->bjZ:I

    if-eq v2, v3, :cond_8

    return v1

    .line 1126
    :cond_8
    iget v2, p0, Ldef/aet;->bjW:I

    iget v3, p1, Ldef/aet;->bjW:I

    if-eq v2, v3, :cond_9

    return v1

    .line 1129
    :cond_9
    iget v2, p0, Ldef/aet;->bjV:I

    iget v3, p1, Ldef/aet;->bjV:I

    if-eq v2, v3, :cond_a

    return v1

    .line 1132
    :cond_a
    iget v2, p0, Ldef/aet;->bkp:I

    iget v3, p1, Ldef/aet;->bkp:I

    if-eq v2, v3, :cond_b

    return v1

    .line 1135
    :cond_b
    iget v2, p0, Ldef/aet;->bjN:I

    iget v3, p1, Ldef/aet;->bjN:I

    if-eq v2, v3, :cond_c

    return v1

    .line 1138
    :cond_c
    iget v2, p0, Ldef/aet;->bjS:I

    iget v3, p1, Ldef/aet;->bjS:I

    if-eq v2, v3, :cond_d

    return v1

    .line 1141
    :cond_d
    iget v2, p0, Ldef/aet;->bkb:I

    iget v3, p1, Ldef/aet;->bkb:I

    if-eq v2, v3, :cond_e

    return v1

    .line 1144
    :cond_e
    iget v2, p0, Ldef/aet;->bki:I

    iget v3, p1, Ldef/aet;->bki:I

    if-eq v2, v3, :cond_f

    return v1

    .line 1147
    :cond_f
    iget v2, p0, Ldef/aet;->bjR:I

    iget v3, p1, Ldef/aet;->bjR:I

    if-eq v2, v3, :cond_10

    return v1

    .line 1150
    :cond_10
    iget v2, p0, Ldef/aet;->bjQ:I

    iget v3, p1, Ldef/aet;->bjQ:I

    if-eq v2, v3, :cond_11

    return v1

    .line 1153
    :cond_11
    iget v2, p0, Ldef/aet;->bjU:I

    iget v3, p1, Ldef/aet;->bjU:I

    if-eq v2, v3, :cond_12

    return v1

    .line 1156
    :cond_12
    iget v2, p0, Ldef/aet;->bjY:I

    iget v3, p1, Ldef/aet;->bjY:I

    if-eq v2, v3, :cond_13

    return v1

    .line 1159
    :cond_13
    iget-boolean v2, p0, Ldef/aet;->bkj:Z

    iget-boolean v3, p1, Ldef/aet;->bkj:Z

    if-eq v2, v3, :cond_14

    return v1

    .line 1162
    :cond_14
    iget v2, p0, Ldef/aet;->bkv:I

    iget v3, p1, Ldef/aet;->bkv:I

    if-eq v2, v3, :cond_15

    return v1

    .line 1165
    :cond_15
    iget v2, p0, Ldef/aet;->bkw:I

    iget v3, p1, Ldef/aet;->bkw:I

    if-eq v2, v3, :cond_16

    return v1

    .line 1168
    :cond_16
    iget v2, p0, Ldef/aet;->bkx:I

    iget v3, p1, Ldef/aet;->bkx:I

    if-eq v2, v3, :cond_17

    return v1

    .line 1171
    :cond_17
    iget v2, p0, Ldef/aet;->bku:I

    iget v3, p1, Ldef/aet;->bku:I

    if-eq v2, v3, :cond_18

    return v1

    .line 1174
    :cond_18
    iget v2, p0, Ldef/aet;->bks:I

    iget v3, p1, Ldef/aet;->bks:I

    if-eq v2, v3, :cond_19

    return v1

    .line 1177
    :cond_19
    iget v2, p0, Ldef/aet;->bkr:I

    iget v3, p1, Ldef/aet;->bkr:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 1180
    :cond_1a
    iget v2, p0, Ldef/aet;->bkt:I

    iget v3, p1, Ldef/aet;->bkt:I

    if-eq v2, v3, :cond_1b

    return v1

    .line 1183
    :cond_1b
    iget v2, p0, Ldef/aet;->bko:I

    iget v3, p1, Ldef/aet;->bko:I

    if-eq v2, v3, :cond_1c

    return v1

    .line 1186
    :cond_1c
    iget v2, p0, Ldef/aet;->bkn:I

    iget v3, p1, Ldef/aet;->bkn:I

    if-eq v2, v3, :cond_1d

    return v1

    .line 1189
    :cond_1d
    iget v2, p0, Ldef/aet;->bkk:I

    iget v3, p1, Ldef/aet;->bkk:I

    if-eq v2, v3, :cond_1e

    return v1

    .line 1192
    :cond_1e
    iget v2, p0, Ldef/aet;->bkc:I

    iget v3, p1, Ldef/aet;->bkc:I

    if-eq v2, v3, :cond_1f

    return v1

    .line 1195
    :cond_1f
    iget v2, p0, Ldef/aet;->bke:I

    iget v3, p1, Ldef/aet;->bke:I

    if-eq v2, v3, :cond_20

    return v1

    .line 1198
    :cond_20
    iget v2, p0, Ldef/aet;->bkd:I

    iget v3, p1, Ldef/aet;->bkd:I

    if-eq v2, v3, :cond_21

    return v1

    .line 1201
    :cond_21
    iget v2, p0, Ldef/aet;->bkm:I

    iget v3, p1, Ldef/aet;->bkm:I

    if-eq v2, v3, :cond_22

    return v1

    .line 1204
    :cond_22
    iget v2, p0, Ldef/aet;->bkl:I

    iget v3, p1, Ldef/aet;->bkl:I

    if-eq v2, v3, :cond_23

    return v1

    .line 1207
    :cond_23
    iget-boolean v2, p0, Ldef/aet;->bky:Z

    iget-boolean v3, p1, Ldef/aet;->bky:Z

    if-eq v2, v3, :cond_24

    return v1

    .line 1210
    :cond_24
    iget-boolean v2, p0, Ldef/aet;->bjP:Z

    iget-boolean v3, p1, Ldef/aet;->bjP:Z

    if-eq v2, v3, :cond_25

    return v1

    .line 1213
    :cond_25
    iget v2, p0, Ldef/aet;->bjT:I

    iget v3, p1, Ldef/aet;->bjT:I

    if-eq v2, v3, :cond_26

    return v1

    .line 1216
    :cond_26
    iget v2, p0, Ldef/aet;->bjL:I

    iget v3, p1, Ldef/aet;->bjL:I

    if-eq v2, v3, :cond_27

    return v1

    .line 1219
    :cond_27
    iget v2, p0, Ldef/aet;->bjK:I

    iget v3, p1, Ldef/aet;->bjK:I

    if-eq v2, v3, :cond_28

    return v1

    .line 1222
    :cond_28
    iget-boolean v2, p0, Ldef/aet;->bjO:Z

    iget-boolean v3, p1, Ldef/aet;->bjO:Z

    if-eq v2, v3, :cond_29

    return v1

    .line 1225
    :cond_29
    iget v2, p0, Ldef/aet;->bjX:I

    iget v3, p1, Ldef/aet;->bjX:I

    if-eq v2, v3, :cond_2a

    return v1

    .line 1228
    :cond_2a
    iget v2, p0, Ldef/aet;->bkq:I

    iget v3, p1, Ldef/aet;->bkq:I

    if-eq v2, v3, :cond_2b

    return v1

    .line 1231
    :cond_2b
    iget-object v2, p0, Ldef/aet;->bjG:[B

    iget-object p1, p1, Ldef/aet;->bjG:[B

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-nez p1, :cond_2c

    return v1

    :cond_2c
    return v0

    :cond_2d
    :goto_0
    return v1
.end method

.method public gG(I)V
    .locals 0

    .line 818
    iput p1, p0, Ldef/aet;->bjJ:I

    return-void
.end method

.method public gH(I)V
    .locals 0

    .line 822
    iput p1, p0, Ldef/aet;->bjK:I

    return-void
.end method

.method public gI(I)V
    .locals 0

    .line 826
    iput p1, p0, Ldef/aet;->bjL:I

    return-void
.end method

.method public gJ(I)V
    .locals 0

    .line 830
    iput p1, p0, Ldef/aet;->bjM:I

    return-void
.end method

.method public getChannelConfiguration()I
    .locals 1

    .line 1091
    iget v0, p0, Ldef/aet;->bjM:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 1240
    iget-object v0, p0, Ldef/aet;->bjG:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aet;->bjG:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    .line 1241
    iget v1, p0, Ldef/aet;->bjJ:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1242
    iget v1, p0, Ldef/aet;->bjK:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1243
    iget v1, p0, Ldef/aet;->bjL:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1244
    iget v1, p0, Ldef/aet;->bjM:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1245
    iget v1, p0, Ldef/aet;->bjN:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1246
    iget-boolean v1, p0, Ldef/aet;->bjO:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1247
    iget-boolean v1, p0, Ldef/aet;->bjP:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1248
    iget v1, p0, Ldef/aet;->bjQ:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1249
    iget v1, p0, Ldef/aet;->bjR:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1250
    iget v1, p0, Ldef/aet;->bjS:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1251
    iget v1, p0, Ldef/aet;->bjT:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1252
    iget v1, p0, Ldef/aet;->bjU:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1253
    iget v1, p0, Ldef/aet;->bjV:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1254
    iget v1, p0, Ldef/aet;->bjW:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1255
    iget v1, p0, Ldef/aet;->bjX:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1256
    iget v1, p0, Ldef/aet;->bjY:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1257
    iget v1, p0, Ldef/aet;->bjZ:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1258
    iget v1, p0, Ldef/aet;->bka:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1259
    iget v1, p0, Ldef/aet;->bkb:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1260
    iget v1, p0, Ldef/aet;->bkc:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1261
    iget v1, p0, Ldef/aet;->bkd:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1262
    iget v1, p0, Ldef/aet;->bke:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1263
    iget-boolean v1, p0, Ldef/aet;->bkf:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1264
    iget-boolean v1, p0, Ldef/aet;->bkg:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1265
    iget-boolean v1, p0, Ldef/aet;->bkh:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1266
    iget v1, p0, Ldef/aet;->bki:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1267
    iget-boolean v1, p0, Ldef/aet;->bkj:Z

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1268
    iget v1, p0, Ldef/aet;->bkk:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1269
    iget v1, p0, Ldef/aet;->bkl:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1270
    iget v1, p0, Ldef/aet;->bkm:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1271
    iget v1, p0, Ldef/aet;->bkn:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1272
    iget v1, p0, Ldef/aet;->bko:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1273
    iget v1, p0, Ldef/aet;->bkp:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1274
    iget v1, p0, Ldef/aet;->bkq:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1275
    iget v1, p0, Ldef/aet;->bkr:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1276
    iget v1, p0, Ldef/aet;->bks:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1277
    iget v1, p0, Ldef/aet;->bkt:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1278
    iget v1, p0, Ldef/aet;->bku:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1279
    iget v1, p0, Ldef/aet;->bkv:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1280
    iget v1, p0, Ldef/aet;->bkw:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1281
    iget v1, p0, Ldef/aet;->bkx:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 1282
    iget-boolean v1, p0, Ldef/aet;->bky:Z

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 835
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AudioSpecificConfig"

    .line 836
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{configBytes="

    .line 837
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/aet;->bjG:[B

    invoke-static {v1}, Ldef/sk;->z([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", audioObjectType="

    .line 838
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjJ:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ldef/aet;->bjI:Ljava/util/Map;

    iget v2, p0, Ldef/aet;->bjJ:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", samplingFrequencyIndex="

    .line 839
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjK:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ldef/aet;->bbP:Ljava/util/Map;

    iget v2, p0, Ldef/aet;->bjK:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", samplingFrequency="

    .line 840
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjL:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channelConfiguration="

    .line 841
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjM:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 842
    iget v1, p0, Ldef/aet;->bjN:I

    if-lez v1, :cond_0

    const-string v1, ", extensionAudioObjectType="

    .line 843
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ldef/aet;->bjI:Ljava/util/Map;

    iget v2, p0, Ldef/aet;->bjN:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sbrPresentFlag="

    .line 844
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/aet;->bjO:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", psPresentFlag="

    .line 845
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/aet;->bjP:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", extensionSamplingFrequencyIndex="

    .line 846
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjQ:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ldef/aet;->bbP:Ljava/util/Map;

    iget v2, p0, Ldef/aet;->bjQ:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extensionSamplingFrequency="

    .line 847
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjR:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extensionChannelConfiguration="

    .line 848
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_0
    const-string v1, ", syncExtensionType="

    .line 854
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 855
    iget-boolean v1, p0, Ldef/aet;->bkj:Z

    if-eqz v1, :cond_1

    const-string v1, ", frameLengthFlag="

    .line 856
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dependsOnCoreCoder="

    .line 857
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bjZ:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", coreCoderDelay="

    .line 858
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bka:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extensionFlag="

    .line 859
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkb:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", layerNr="

    .line 860
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numOfSubFrame="

    .line 861
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", layer_length="

    .line 862
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bke:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", aacSectionDataResilienceFlag="

    .line 863
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/aet;->bkf:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", aacScalefactorDataResilienceFlag="

    .line 864
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/aet;->bkg:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", aacSpectralDataResilienceFlag="

    .line 865
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ldef/aet;->bkh:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", extensionFlag3="

    .line 866
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bki:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 868
    :cond_1
    iget-boolean v1, p0, Ldef/aet;->bky:Z

    if-eqz v1, :cond_2

    const-string v1, ", isBaseLayer="

    .line 869
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkk:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", paraMode="

    .line 870
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", paraExtensionFlag="

    .line 871
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hvxcVarMode="

    .line 872
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hvxcRateMode="

    .line 873
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bko:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", erHvxcExtensionFlag="

    .line 874
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", var_ScalableFlag="

    .line 875
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkq:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnQuantMode="

    .line 876
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnMaxNumLine="

    .line 877
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bks:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnSampleRateCode="

    .line 878
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnFrameLength="

    .line 879
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bku:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnContMode="

    .line 880
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkv:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnEnhaLayer="

    .line 881
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkw:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", hilnEnhaQuantMode="

    .line 882
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/aet;->bkx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_2
    const/16 v1, 0x7d

    .line 884
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 885
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

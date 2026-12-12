.class public final enum Lcom/mimikko/common/utils/eventbus/EventTag;
.super Ljava/lang/Enum;
.source "EventTag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/common/utils/eventbus/EventTag;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DEFAULT:Lcom/mimikko/common/utils/eventbus/EventTag;

.field public static final enum ERROR:Lcom/mimikko/common/utils/eventbus/EventTag;

.field public static final enum FAILED:Lcom/mimikko/common/utils/eventbus/EventTag;

.field public static final enum SUCCESS:Lcom/mimikko/common/utils/eventbus/EventTag;

.field public static final enum UPDATE:Lcom/mimikko/common/utils/eventbus/EventTag;

.field private static final synthetic bMk:[Lcom/mimikko/common/utils/eventbus/EventTag;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 8
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mimikko/common/utils/eventbus/EventTag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->DEFAULT:Lcom/mimikko/common/utils/eventbus/EventTag;

    .line 9
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    const-string v1, "SUCCESS"

    const/4 v3, 0x1

    const/16 v4, -0x64

    invoke-direct {v0, v1, v3, v4}, Lcom/mimikko/common/utils/eventbus/EventTag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->SUCCESS:Lcom/mimikko/common/utils/eventbus/EventTag;

    .line 10
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    const-string v1, "FAILED"

    const/4 v4, 0x2

    const/16 v5, -0x12c

    invoke-direct {v0, v1, v4, v5}, Lcom/mimikko/common/utils/eventbus/EventTag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->FAILED:Lcom/mimikko/common/utils/eventbus/EventTag;

    .line 11
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    const-string v1, "UPDATE"

    const/4 v5, 0x3

    const/16 v6, -0xc8

    invoke-direct {v0, v1, v5, v6}, Lcom/mimikko/common/utils/eventbus/EventTag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->UPDATE:Lcom/mimikko/common/utils/eventbus/EventTag;

    .line 12
    new-instance v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    const-string v1, "ERROR"

    const/4 v6, 0x4

    const/16 v7, -0x194

    invoke-direct {v0, v1, v6, v7}, Lcom/mimikko/common/utils/eventbus/EventTag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->ERROR:Lcom/mimikko/common/utils/eventbus/EventTag;

    const/4 v0, 0x5

    .line 7
    new-array v0, v0, [Lcom/mimikko/common/utils/eventbus/EventTag;

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventTag;->DEFAULT:Lcom/mimikko/common/utils/eventbus/EventTag;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventTag;->SUCCESS:Lcom/mimikko/common/utils/eventbus/EventTag;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventTag;->FAILED:Lcom/mimikko/common/utils/eventbus/EventTag;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventTag;->UPDATE:Lcom/mimikko/common/utils/eventbus/EventTag;

    aput-object v1, v0, v5

    sget-object v1, Lcom/mimikko/common/utils/eventbus/EventTag;->ERROR:Lcom/mimikko/common/utils/eventbus/EventTag;

    aput-object v1, v0, v6

    sput-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->bMk:[Lcom/mimikko/common/utils/eventbus/EventTag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 14
    iput p1, p0, Lcom/mimikko/common/utils/eventbus/EventTag;->value:I

    .line 17
    iput p3, p0, Lcom/mimikko/common/utils/eventbus/EventTag;->value:I

    return-void
.end method

.method public static getTag(Lcom/mimikko/common/utils/eventbus/EventTag;)I
    .locals 1

    .line 26
    sget-object v0, Lcom/mimikko/common/utils/eventbus/EventTag$1;->bMl:[I

    invoke-virtual {p0}, Lcom/mimikko/common/utils/eventbus/EventTag;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 v0, -0x194

    goto :goto_0

    :pswitch_1
    const/16 v0, -0xc8

    goto :goto_0

    :pswitch_2
    const/4 v0, -0x1

    goto :goto_0

    :pswitch_3
    const/16 v0, -0x64

    :goto_0
    :pswitch_4
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/common/utils/eventbus/EventTag;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/common/utils/eventbus/EventTag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/common/utils/eventbus/EventTag;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/common/utils/eventbus/EventTag;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/common/utils/eventbus/EventTag;->bMk:[Lcom/mimikko/common/utils/eventbus/EventTag;

    invoke-virtual {v0}, [Lcom/mimikko/common/utils/eventbus/EventTag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/common/utils/eventbus/EventTag;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/mimikko/common/utils/eventbus/EventTag;->value:I

    return v0
.end method

.class public final enum Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
.super Ljava/lang/Enum;
.source "RingType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field public static final enum CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field public static final enum DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field public static final enum SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field public static final enum VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;


# instance fields
.field private type:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 8
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const-string v1, "SERVANT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 9
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const-string v1, "DEFAULT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 10
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const-string v1, "CUSTOM"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 11
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const-string v1, "VIBRATE"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    const/4 v0, 0x4

    .line 7
    new-array v0, v0, [Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->SERVANT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->DEFAULT:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->CUSTOM:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->VIBRATE:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 16
    iput p3, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->type:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 1

    .line 7
    const-class v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object p0
.end method

.method public static values()[Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 1

    .line 7
    sget-object v0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->$VALUES:[Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0}, [Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object v0
.end method


# virtual methods
.method public getType()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->type:I

    return v0
.end method

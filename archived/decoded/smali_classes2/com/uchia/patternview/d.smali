.class public final synthetic Lcom/uchia/patternview/d;
.super Ljava/lang/Object;


# annotations
.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    k = 0x3
.end annotation


# static fields
.field public static final synthetic dBf:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/uchia/patternview/rules/enums/PatternType;->values()[Lcom/uchia/patternview/rules/enums/PatternType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/uchia/patternview/d;->dBf:[I

    sget-object v0, Lcom/uchia/patternview/d;->dBf:[I

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Gesture:Lcom/uchia/patternview/rules/enums/PatternType;

    invoke-virtual {v1}, Lcom/uchia/patternview/rules/enums/PatternType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v0, Lcom/uchia/patternview/d;->dBf:[I

    sget-object v1, Lcom/uchia/patternview/rules/enums/PatternType;->Number:Lcom/uchia/patternview/rules/enums/PatternType;

    invoke-virtual {v1}, Lcom/uchia/patternview/rules/enums/PatternType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1

    return-void
.end method

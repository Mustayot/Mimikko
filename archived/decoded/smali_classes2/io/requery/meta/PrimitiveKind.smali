.class public final enum Lio/requery/meta/PrimitiveKind;
.super Ljava/lang/Enum;
.source "PrimitiveKind.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/meta/PrimitiveKind;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum BOOLEAN:Lio/requery/meta/PrimitiveKind;

.field public static final enum BYTE:Lio/requery/meta/PrimitiveKind;

.field public static final enum CHAR:Lio/requery/meta/PrimitiveKind;

.field public static final enum DOUBLE:Lio/requery/meta/PrimitiveKind;

.field public static final enum FLOAT:Lio/requery/meta/PrimitiveKind;

.field public static final enum INT:Lio/requery/meta/PrimitiveKind;

.field public static final enum LONG:Lio/requery/meta/PrimitiveKind;

.field public static final enum SHORT:Lio/requery/meta/PrimitiveKind;

.field private static final synthetic dFs:[Lio/requery/meta/PrimitiveKind;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 26
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "INT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->INT:Lio/requery/meta/PrimitiveKind;

    .line 27
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "LONG"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->LONG:Lio/requery/meta/PrimitiveKind;

    .line 28
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "SHORT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->SHORT:Lio/requery/meta/PrimitiveKind;

    .line 29
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "BOOLEAN"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->BOOLEAN:Lio/requery/meta/PrimitiveKind;

    .line 30
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "FLOAT"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->FLOAT:Lio/requery/meta/PrimitiveKind;

    .line 31
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "DOUBLE"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->DOUBLE:Lio/requery/meta/PrimitiveKind;

    .line 32
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "CHAR"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->CHAR:Lio/requery/meta/PrimitiveKind;

    .line 33
    new-instance v0, Lio/requery/meta/PrimitiveKind;

    const-string v1, "BYTE"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lio/requery/meta/PrimitiveKind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/PrimitiveKind;->BYTE:Lio/requery/meta/PrimitiveKind;

    const/16 v0, 0x8

    .line 24
    new-array v0, v0, [Lio/requery/meta/PrimitiveKind;

    sget-object v1, Lio/requery/meta/PrimitiveKind;->INT:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/meta/PrimitiveKind;->LONG:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/meta/PrimitiveKind;->SHORT:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/meta/PrimitiveKind;->BOOLEAN:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/meta/PrimitiveKind;->FLOAT:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v6

    sget-object v1, Lio/requery/meta/PrimitiveKind;->DOUBLE:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v7

    sget-object v1, Lio/requery/meta/PrimitiveKind;->CHAR:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v8

    sget-object v1, Lio/requery/meta/PrimitiveKind;->BYTE:Lio/requery/meta/PrimitiveKind;

    aput-object v1, v0, v9

    sput-object v0, Lio/requery/meta/PrimitiveKind;->dFs:[Lio/requery/meta/PrimitiveKind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static fromClass(Ljava/lang/Class;)Lio/requery/meta/PrimitiveKind;
    .locals 1

    .line 36
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 37
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_0

    .line 38
    sget-object p0, Lio/requery/meta/PrimitiveKind;->INT:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 39
    :cond_0
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_1

    .line 40
    sget-object p0, Lio/requery/meta/PrimitiveKind;->LONG:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 41
    :cond_1
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_2

    .line 42
    sget-object p0, Lio/requery/meta/PrimitiveKind;->SHORT:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 43
    :cond_2
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_3

    .line 44
    sget-object p0, Lio/requery/meta/PrimitiveKind;->FLOAT:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 45
    :cond_3
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_4

    .line 46
    sget-object p0, Lio/requery/meta/PrimitiveKind;->DOUBLE:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 47
    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_5

    .line 48
    sget-object p0, Lio/requery/meta/PrimitiveKind;->BOOLEAN:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 49
    :cond_5
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_6

    .line 50
    sget-object p0, Lio/requery/meta/PrimitiveKind;->CHAR:Lio/requery/meta/PrimitiveKind;

    return-object p0

    .line 51
    :cond_6
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p0, v0, :cond_7

    .line 52
    sget-object p0, Lio/requery/meta/PrimitiveKind;->BYTE:Lio/requery/meta/PrimitiveKind;

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/meta/PrimitiveKind;
    .locals 1

    .line 24
    const-class v0, Lio/requery/meta/PrimitiveKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/meta/PrimitiveKind;

    return-object p0
.end method

.method public static values()[Lio/requery/meta/PrimitiveKind;
    .locals 1

    .line 24
    sget-object v0, Lio/requery/meta/PrimitiveKind;->dFs:[Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v0}, [Lio/requery/meta/PrimitiveKind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/meta/PrimitiveKind;

    return-object v0
.end method

.class public final enum Lio/requery/query/Operator;
.super Ljava/lang/Enum;
.source "Operator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/Operator;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AND:Lio/requery/query/Operator;

.field public static final enum BETWEEN:Lio/requery/query/Operator;

.field public static final enum EQUAL:Lio/requery/query/Operator;

.field public static final enum GREATER_THAN:Lio/requery/query/Operator;

.field public static final enum GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

.field public static final enum IN:Lio/requery/query/Operator;

.field public static final enum IS_NULL:Lio/requery/query/Operator;

.field public static final enum LESS_THAN:Lio/requery/query/Operator;

.field public static final enum LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

.field public static final enum LIKE:Lio/requery/query/Operator;

.field public static final enum NOT:Lio/requery/query/Operator;

.field public static final enum NOT_EQUAL:Lio/requery/query/Operator;

.field public static final enum NOT_IN:Lio/requery/query/Operator;

.field public static final enum NOT_LIKE:Lio/requery/query/Operator;

.field public static final enum NOT_NULL:Lio/requery/query/Operator;

.field public static final enum OR:Lio/requery/query/Operator;

.field private static final synthetic dGf:[Lio/requery/query/Operator;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 20
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "AND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->AND:Lio/requery/query/Operator;

    .line 21
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "OR"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->OR:Lio/requery/query/Operator;

    .line 22
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "NOT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->NOT:Lio/requery/query/Operator;

    .line 23
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "EQUAL"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->EQUAL:Lio/requery/query/Operator;

    .line 24
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "NOT_EQUAL"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->NOT_EQUAL:Lio/requery/query/Operator;

    .line 25
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "LESS_THAN"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->LESS_THAN:Lio/requery/query/Operator;

    .line 26
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "LESS_THAN_OR_EQUAL"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

    .line 27
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "GREATER_THAN"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->GREATER_THAN:Lio/requery/query/Operator;

    .line 28
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "GREATER_THAN_OR_EQUAL"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

    .line 29
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "IN"

    const/16 v11, 0x9

    invoke-direct {v0, v1, v11}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    .line 30
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "NOT_IN"

    const/16 v12, 0xa

    invoke-direct {v0, v1, v12}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    .line 31
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "LIKE"

    const/16 v13, 0xb

    invoke-direct {v0, v1, v13}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->LIKE:Lio/requery/query/Operator;

    .line 32
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "NOT_LIKE"

    const/16 v14, 0xc

    invoke-direct {v0, v1, v14}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->NOT_LIKE:Lio/requery/query/Operator;

    .line 33
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "BETWEEN"

    const/16 v15, 0xd

    invoke-direct {v0, v1, v15}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->BETWEEN:Lio/requery/query/Operator;

    .line 34
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "IS_NULL"

    const/16 v15, 0xe

    invoke-direct {v0, v1, v15}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->IS_NULL:Lio/requery/query/Operator;

    .line 35
    new-instance v0, Lio/requery/query/Operator;

    const-string v1, "NOT_NULL"

    const/16 v15, 0xf

    invoke-direct {v0, v1, v15}, Lio/requery/query/Operator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/Operator;->NOT_NULL:Lio/requery/query/Operator;

    const/16 v0, 0x10

    .line 19
    new-array v0, v0, [Lio/requery/query/Operator;

    sget-object v1, Lio/requery/query/Operator;->AND:Lio/requery/query/Operator;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/Operator;->OR:Lio/requery/query/Operator;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/query/Operator;->NOT:Lio/requery/query/Operator;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/query/Operator;->EQUAL:Lio/requery/query/Operator;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/query/Operator;->NOT_EQUAL:Lio/requery/query/Operator;

    aput-object v1, v0, v6

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN:Lio/requery/query/Operator;

    aput-object v1, v0, v7

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

    aput-object v1, v0, v8

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN:Lio/requery/query/Operator;

    aput-object v1, v0, v9

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

    aput-object v1, v0, v10

    sget-object v1, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    aput-object v1, v0, v11

    sget-object v1, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    aput-object v1, v0, v12

    sget-object v1, Lio/requery/query/Operator;->LIKE:Lio/requery/query/Operator;

    aput-object v1, v0, v13

    sget-object v1, Lio/requery/query/Operator;->NOT_LIKE:Lio/requery/query/Operator;

    aput-object v1, v0, v14

    sget-object v1, Lio/requery/query/Operator;->BETWEEN:Lio/requery/query/Operator;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/Operator;->IS_NULL:Lio/requery/query/Operator;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/Operator;->NOT_NULL:Lio/requery/query/Operator;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sput-object v0, Lio/requery/query/Operator;->dGf:[Lio/requery/query/Operator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/Operator;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/Operator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/Operator;

    return-object p0
.end method

.method public static values()[Lio/requery/query/Operator;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/Operator;->dGf:[Lio/requery/query/Operator;

    invoke-virtual {v0}, [Lio/requery/query/Operator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/Operator;

    return-object v0
.end method

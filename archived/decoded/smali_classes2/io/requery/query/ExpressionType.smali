.class public final enum Lio/requery/query/ExpressionType;
.super Ljava/lang/Enum;
.source "ExpressionType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/ExpressionType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ALIAS:Lio/requery/query/ExpressionType;

.field public static final enum ATTRIBUTE:Lio/requery/query/ExpressionType;

.field public static final enum CONSTANT:Lio/requery/query/ExpressionType;

.field public static final enum FUNCTION:Lio/requery/query/ExpressionType;

.field public static final enum NAME:Lio/requery/query/ExpressionType;

.field public static final enum ORDERING:Lio/requery/query/ExpressionType;

.field public static final enum QUERY:Lio/requery/query/ExpressionType;

.field public static final enum ROW:Lio/requery/query/ExpressionType;

.field private static final synthetic dFT:[Lio/requery/query/ExpressionType;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 20
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "CONSTANT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->CONSTANT:Lio/requery/query/ExpressionType;

    .line 21
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "NAME"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->NAME:Lio/requery/query/ExpressionType;

    .line 22
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "ALIAS"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->ALIAS:Lio/requery/query/ExpressionType;

    .line 23
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "ATTRIBUTE"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    .line 24
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "FUNCTION"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->FUNCTION:Lio/requery/query/ExpressionType;

    .line 25
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "ROW"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->ROW:Lio/requery/query/ExpressionType;

    .line 26
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "QUERY"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->QUERY:Lio/requery/query/ExpressionType;

    .line 27
    new-instance v0, Lio/requery/query/ExpressionType;

    const-string v1, "ORDERING"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lio/requery/query/ExpressionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/ExpressionType;->ORDERING:Lio/requery/query/ExpressionType;

    const/16 v0, 0x8

    .line 19
    new-array v0, v0, [Lio/requery/query/ExpressionType;

    sget-object v1, Lio/requery/query/ExpressionType;->CONSTANT:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/ExpressionType;->NAME:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/query/ExpressionType;->ALIAS:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/query/ExpressionType;->FUNCTION:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v6

    sget-object v1, Lio/requery/query/ExpressionType;->ROW:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v7

    sget-object v1, Lio/requery/query/ExpressionType;->QUERY:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v8

    sget-object v1, Lio/requery/query/ExpressionType;->ORDERING:Lio/requery/query/ExpressionType;

    aput-object v1, v0, v9

    sput-object v0, Lio/requery/query/ExpressionType;->dFT:[Lio/requery/query/ExpressionType;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/ExpressionType;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/ExpressionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/ExpressionType;

    return-object p0
.end method

.method public static values()[Lio/requery/query/ExpressionType;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/ExpressionType;->dFT:[Lio/requery/query/ExpressionType;

    invoke-virtual {v0}, [Lio/requery/query/ExpressionType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/ExpressionType;

    return-object v0
.end method

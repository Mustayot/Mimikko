.class public final enum Lio/requery/query/element/LogicalOperator;
.super Ljava/lang/Enum;
.source "LogicalOperator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/element/LogicalOperator;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AND:Lio/requery/query/element/LogicalOperator;

.field public static final enum NOT:Lio/requery/query/element/LogicalOperator;

.field public static final enum OR:Lio/requery/query/element/LogicalOperator;

.field private static final synthetic dGy:[Lio/requery/query/element/LogicalOperator;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 20
    new-instance v0, Lio/requery/query/element/LogicalOperator;

    const-string v1, "AND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/element/LogicalOperator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/LogicalOperator;->AND:Lio/requery/query/element/LogicalOperator;

    .line 21
    new-instance v0, Lio/requery/query/element/LogicalOperator;

    const-string v1, "OR"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/element/LogicalOperator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/LogicalOperator;->OR:Lio/requery/query/element/LogicalOperator;

    .line 22
    new-instance v0, Lio/requery/query/element/LogicalOperator;

    const-string v1, "NOT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/query/element/LogicalOperator;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/LogicalOperator;->NOT:Lio/requery/query/element/LogicalOperator;

    const/4 v0, 0x3

    .line 19
    new-array v0, v0, [Lio/requery/query/element/LogicalOperator;

    sget-object v1, Lio/requery/query/element/LogicalOperator;->AND:Lio/requery/query/element/LogicalOperator;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/element/LogicalOperator;->OR:Lio/requery/query/element/LogicalOperator;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/query/element/LogicalOperator;->NOT:Lio/requery/query/element/LogicalOperator;

    aput-object v1, v0, v4

    sput-object v0, Lio/requery/query/element/LogicalOperator;->dGy:[Lio/requery/query/element/LogicalOperator;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/element/LogicalOperator;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/element/LogicalOperator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/element/LogicalOperator;

    return-object p0
.end method

.method public static values()[Lio/requery/query/element/LogicalOperator;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/element/LogicalOperator;->dGy:[Lio/requery/query/element/LogicalOperator;

    invoke-virtual {v0}, [Lio/requery/query/element/LogicalOperator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/element/LogicalOperator;

    return-object v0
.end method

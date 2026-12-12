.class public final enum Lio/requery/query/element/JoinType;
.super Ljava/lang/Enum;
.source "JoinType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/element/JoinType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CROSS:Lio/requery/query/element/JoinType;

.field public static final enum INNER:Lio/requery/query/element/JoinType;

.field public static final enum LEFT:Lio/requery/query/element/JoinType;

.field public static final enum RIGHT:Lio/requery/query/element/JoinType;

.field private static final synthetic dGx:[Lio/requery/query/element/JoinType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 20
    new-instance v0, Lio/requery/query/element/JoinType;

    const-string v1, "INNER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/element/JoinType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/JoinType;->INNER:Lio/requery/query/element/JoinType;

    .line 21
    new-instance v0, Lio/requery/query/element/JoinType;

    const-string v1, "LEFT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/element/JoinType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/JoinType;->LEFT:Lio/requery/query/element/JoinType;

    .line 22
    new-instance v0, Lio/requery/query/element/JoinType;

    const-string v1, "RIGHT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/query/element/JoinType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/JoinType;->RIGHT:Lio/requery/query/element/JoinType;

    .line 23
    new-instance v0, Lio/requery/query/element/JoinType;

    const-string v1, "CROSS"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/query/element/JoinType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/JoinType;->CROSS:Lio/requery/query/element/JoinType;

    const/4 v0, 0x4

    .line 19
    new-array v0, v0, [Lio/requery/query/element/JoinType;

    sget-object v1, Lio/requery/query/element/JoinType;->INNER:Lio/requery/query/element/JoinType;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/element/JoinType;->LEFT:Lio/requery/query/element/JoinType;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/query/element/JoinType;->RIGHT:Lio/requery/query/element/JoinType;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/query/element/JoinType;->CROSS:Lio/requery/query/element/JoinType;

    aput-object v1, v0, v5

    sput-object v0, Lio/requery/query/element/JoinType;->dGx:[Lio/requery/query/element/JoinType;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/element/JoinType;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/element/JoinType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/element/JoinType;

    return-object p0
.end method

.method public static values()[Lio/requery/query/element/JoinType;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/element/JoinType;->dGx:[Lio/requery/query/element/JoinType;

    invoke-virtual {v0}, [Lio/requery/query/element/JoinType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/element/JoinType;

    return-object v0
.end method

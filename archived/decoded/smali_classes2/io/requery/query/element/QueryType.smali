.class public final enum Lio/requery/query/element/QueryType;
.super Ljava/lang/Enum;
.source "QueryType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/query/element/QueryType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DELETE:Lio/requery/query/element/QueryType;

.field public static final enum INSERT:Lio/requery/query/element/QueryType;

.field public static final enum MERGE:Lio/requery/query/element/QueryType;

.field public static final enum SELECT:Lio/requery/query/element/QueryType;

.field public static final enum TRUNCATE:Lio/requery/query/element/QueryType;

.field public static final enum UPDATE:Lio/requery/query/element/QueryType;

.field public static final enum UPSERT:Lio/requery/query/element/QueryType;

.field private static final synthetic dGU:[Lio/requery/query/element/QueryType;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 20
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "SELECT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    .line 21
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "INSERT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    .line 22
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "UPDATE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->UPDATE:Lio/requery/query/element/QueryType;

    .line 23
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "UPSERT"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->UPSERT:Lio/requery/query/element/QueryType;

    .line 24
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "DELETE"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->DELETE:Lio/requery/query/element/QueryType;

    .line 25
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "TRUNCATE"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->TRUNCATE:Lio/requery/query/element/QueryType;

    .line 26
    new-instance v0, Lio/requery/query/element/QueryType;

    const-string v1, "MERGE"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lio/requery/query/element/QueryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/query/element/QueryType;->MERGE:Lio/requery/query/element/QueryType;

    const/4 v0, 0x7

    .line 19
    new-array v0, v0, [Lio/requery/query/element/QueryType;

    sget-object v1, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/query/element/QueryType;->INSERT:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/query/element/QueryType;->UPDATE:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/query/element/QueryType;->UPSERT:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v5

    sget-object v1, Lio/requery/query/element/QueryType;->DELETE:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v6

    sget-object v1, Lio/requery/query/element/QueryType;->TRUNCATE:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v7

    sget-object v1, Lio/requery/query/element/QueryType;->MERGE:Lio/requery/query/element/QueryType;

    aput-object v1, v0, v8

    sput-object v0, Lio/requery/query/element/QueryType;->dGU:[Lio/requery/query/element/QueryType;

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

.method public static valueOf(Ljava/lang/String;)Lio/requery/query/element/QueryType;
    .locals 1

    .line 19
    const-class v0, Lio/requery/query/element/QueryType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/query/element/QueryType;

    return-object p0
.end method

.method public static values()[Lio/requery/query/element/QueryType;
    .locals 1

    .line 19
    sget-object v0, Lio/requery/query/element/QueryType;->dGU:[Lio/requery/query/element/QueryType;

    invoke-virtual {v0}, [Lio/requery/query/element/QueryType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/query/element/QueryType;

    return-object v0
.end method

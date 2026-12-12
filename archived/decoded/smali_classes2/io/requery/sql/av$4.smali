.class synthetic Lio/requery/sql/av$4;
.super Ljava/lang/Object;
.source "QueryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/av;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dJM:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 209
    invoke-static {}, Lio/requery/query/ExpressionType;->values()[Lio/requery/query/ExpressionType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/requery/sql/av$4;->dJM:[I

    :try_start_0
    sget-object v0, Lio/requery/sql/av$4;->dJM:[I

    sget-object v1, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    invoke-virtual {v1}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

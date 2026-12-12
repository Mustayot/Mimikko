.class synthetic Ldef/brt$4;
.super Ljava/lang/Object;
.source "DefaultOutput.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/brt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dJM:[I

.field static final synthetic dKr:[I

.field static final synthetic dKs:[I

.field static final synthetic dKt:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 455
    invoke-static {}, Lio/requery/query/Operator;->values()[Lio/requery/query/Operator;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ldef/brt$4;->dKt:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Ldef/brt$4;->dKt:[I

    sget-object v2, Lio/requery/query/Operator;->EQUAL:Lio/requery/query/Operator;

    invoke-virtual {v2}, Lio/requery/query/Operator;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Ldef/brt$4;->dKt:[I

    sget-object v3, Lio/requery/query/Operator;->NOT_EQUAL:Lio/requery/query/Operator;

    invoke-virtual {v3}, Lio/requery/query/Operator;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->LESS_THAN:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->GREATER_THAN:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/4 v5, 0x5

    aput v5, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/4 v5, 0x6

    aput v5, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/4 v5, 0x7

    aput v5, v3, v4
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0x8

    aput v5, v3, v4
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->LIKE:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0x9

    aput v5, v3, v4
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->NOT_LIKE:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xa

    aput v5, v3, v4
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->BETWEEN:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xb

    aput v5, v3, v4
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->IS_NULL:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xc

    aput v5, v3, v4
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->NOT_NULL:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xd

    aput v5, v3, v4
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->AND:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xe

    aput v5, v3, v4
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->OR:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0xf

    aput v5, v3, v4
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v3, Ldef/brt$4;->dKt:[I

    sget-object v4, Lio/requery/query/Operator;->NOT:Lio/requery/query/Operator;

    invoke-virtual {v4}, Lio/requery/query/Operator;->ordinal()I

    move-result v4

    const/16 v5, 0x10

    aput v5, v3, v4
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    .line 433
    :catch_f
    invoke-static {}, Lio/requery/query/element/LogicalOperator;->values()[Lio/requery/query/element/LogicalOperator;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Ldef/brt$4;->dKs:[I

    :try_start_10
    sget-object v3, Ldef/brt$4;->dKs:[I

    sget-object v4, Lio/requery/query/element/LogicalOperator;->AND:Lio/requery/query/element/LogicalOperator;

    invoke-virtual {v4}, Lio/requery/query/element/LogicalOperator;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    :try_start_11
    sget-object v3, Ldef/brt$4;->dKs:[I

    sget-object v4, Lio/requery/query/element/LogicalOperator;->OR:Lio/requery/query/element/LogicalOperator;

    invoke-virtual {v4}, Lio/requery/query/element/LogicalOperator;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    .line 286
    :catch_11
    invoke-static {}, Lio/requery/query/element/JoinType;->values()[Lio/requery/query/element/JoinType;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Ldef/brt$4;->dKr:[I

    :try_start_12
    sget-object v3, Ldef/brt$4;->dKr:[I

    sget-object v4, Lio/requery/query/element/JoinType;->INNER:Lio/requery/query/element/JoinType;

    invoke-virtual {v4}, Lio/requery/query/element/JoinType;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    :try_start_13
    sget-object v3, Ldef/brt$4;->dKr:[I

    sget-object v4, Lio/requery/query/element/JoinType;->LEFT:Lio/requery/query/element/JoinType;

    invoke-virtual {v4}, Lio/requery/query/element/JoinType;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    :try_start_14
    sget-object v3, Ldef/brt$4;->dKr:[I

    sget-object v4, Lio/requery/query/element/JoinType;->RIGHT:Lio/requery/query/element/JoinType;

    invoke-virtual {v4}, Lio/requery/query/element/JoinType;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    .line 201
    :catch_14
    invoke-static {}, Lio/requery/query/ExpressionType;->values()[Lio/requery/query/ExpressionType;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Ldef/brt$4;->dJM:[I

    :try_start_15
    sget-object v2, Ldef/brt$4;->dJM:[I

    sget-object v3, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    invoke-virtual {v3}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    :catch_15
    :try_start_16
    sget-object v0, Ldef/brt$4;->dJM:[I

    sget-object v2, Lio/requery/query/ExpressionType;->FUNCTION:Lio/requery/query/ExpressionType;

    invoke-virtual {v2}, Lio/requery/query/ExpressionType;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    return-void
.end method

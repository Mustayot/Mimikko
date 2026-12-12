.class synthetic Lio/requery/sql/EntityWriter$3;
.super Ljava/lang/Object;
.source "EntityWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/EntityWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dFq:[I

.field static final synthetic dIJ:[I

.field static final synthetic dIZ:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 946
    invoke-static {}, Lio/requery/sql/EntityWriter$Cascade;->values()[Lio/requery/sql/EntityWriter$Cascade;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/requery/sql/EntityWriter$3;->dIZ:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lio/requery/sql/EntityWriter$3;->dIZ:[I

    sget-object v2, Lio/requery/sql/EntityWriter$Cascade;->INSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {v2}, Lio/requery/sql/EntityWriter$Cascade;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Lio/requery/sql/EntityWriter$3;->dIZ:[I

    sget-object v3, Lio/requery/sql/EntityWriter$Cascade;->UPDATE:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {v3}, Lio/requery/sql/EntityWriter$Cascade;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lio/requery/sql/EntityWriter$3;->dIZ:[I

    sget-object v4, Lio/requery/sql/EntityWriter$Cascade;->UPSERT:Lio/requery/sql/EntityWriter$Cascade;

    invoke-virtual {v4}, Lio/requery/sql/EntityWriter$Cascade;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 674
    :catch_2
    invoke-static {}, Lio/requery/meta/Cardinality;->values()[Lio/requery/meta/Cardinality;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lio/requery/sql/EntityWriter$3;->dFq:[I

    :try_start_3
    sget-object v3, Lio/requery/sql/EntityWriter$3;->dFq:[I

    sget-object v4, Lio/requery/meta/Cardinality;->ONE_TO_ONE:Lio/requery/meta/Cardinality;

    invoke-virtual {v4}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Lio/requery/sql/EntityWriter$3;->dFq:[I

    sget-object v4, Lio/requery/meta/Cardinality;->ONE_TO_MANY:Lio/requery/meta/Cardinality;

    invoke-virtual {v4}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lio/requery/sql/EntityWriter$3;->dFq:[I

    sget-object v4, Lio/requery/meta/Cardinality;->MANY_TO_MANY:Lio/requery/meta/Cardinality;

    invoke-virtual {v4}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const/4 v3, 0x4

    :try_start_6
    sget-object v4, Lio/requery/sql/EntityWriter$3;->dFq:[I

    sget-object v5, Lio/requery/meta/Cardinality;->MANY_TO_ONE:Lio/requery/meta/Cardinality;

    invoke-virtual {v5}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    .line 328
    :catch_6
    invoke-static {}, Lio/requery/meta/PrimitiveKind;->values()[Lio/requery/meta/PrimitiveKind;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    :try_start_7
    sget-object v4, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v5, Lio/requery/meta/PrimitiveKind;->INT:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v5}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v5

    aput v0, v4, v5
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v4, Lio/requery/meta/PrimitiveKind;->LONG:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v4}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v1, Lio/requery/meta/PrimitiveKind;->BYTE:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v1, Lio/requery/meta/PrimitiveKind;->SHORT:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v1, Lio/requery/meta/PrimitiveKind;->BOOLEAN:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v1, Lio/requery/meta/PrimitiveKind;->FLOAT:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v0, Lio/requery/sql/EntityWriter$3;->dIJ:[I

    sget-object v1, Lio/requery/meta/PrimitiveKind;->DOUBLE:Lio/requery/meta/PrimitiveKind;

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    return-void
.end method

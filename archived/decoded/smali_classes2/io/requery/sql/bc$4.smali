.class synthetic Lio/requery/sql/bc$4;
.super Ljava/lang/Object;
.source "SchemaModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/bc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic dJX:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 525
    invoke-static {}, Lio/requery/ReferentialAction;->values()[Lio/requery/ReferentialAction;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/requery/sql/bc$4;->dJX:[I

    :try_start_0
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    sget-object v1, Lio/requery/ReferentialAction;->CASCADE:Lio/requery/ReferentialAction;

    invoke-virtual {v1}, Lio/requery/ReferentialAction;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    sget-object v1, Lio/requery/ReferentialAction;->NO_ACTION:Lio/requery/ReferentialAction;

    invoke-virtual {v1}, Lio/requery/ReferentialAction;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    sget-object v1, Lio/requery/ReferentialAction;->RESTRICT:Lio/requery/ReferentialAction;

    invoke-virtual {v1}, Lio/requery/ReferentialAction;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    sget-object v1, Lio/requery/ReferentialAction;->SET_DEFAULT:Lio/requery/ReferentialAction;

    invoke-virtual {v1}, Lio/requery/ReferentialAction;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lio/requery/sql/bc$4;->dJX:[I

    sget-object v1, Lio/requery/ReferentialAction;->SET_NULL:Lio/requery/ReferentialAction;

    invoke-virtual {v1}, Lio/requery/ReferentialAction;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return-void
.end method

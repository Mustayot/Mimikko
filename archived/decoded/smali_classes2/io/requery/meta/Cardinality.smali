.class public final enum Lio/requery/meta/Cardinality;
.super Ljava/lang/Enum;
.source "Cardinality.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/meta/Cardinality;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum MANY_TO_MANY:Lio/requery/meta/Cardinality;

.field public static final enum MANY_TO_ONE:Lio/requery/meta/Cardinality;

.field public static final enum ONE_TO_MANY:Lio/requery/meta/Cardinality;

.field public static final enum ONE_TO_ONE:Lio/requery/meta/Cardinality;

.field private static final synthetic dFp:[Lio/requery/meta/Cardinality;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 27
    new-instance v0, Lio/requery/meta/Cardinality;

    const-string v1, "ONE_TO_ONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/meta/Cardinality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/Cardinality;->ONE_TO_ONE:Lio/requery/meta/Cardinality;

    .line 28
    new-instance v0, Lio/requery/meta/Cardinality;

    const-string v1, "ONE_TO_MANY"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/meta/Cardinality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/Cardinality;->ONE_TO_MANY:Lio/requery/meta/Cardinality;

    .line 29
    new-instance v0, Lio/requery/meta/Cardinality;

    const-string v1, "MANY_TO_ONE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/meta/Cardinality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/Cardinality;->MANY_TO_ONE:Lio/requery/meta/Cardinality;

    .line 30
    new-instance v0, Lio/requery/meta/Cardinality;

    const-string v1, "MANY_TO_MANY"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/meta/Cardinality;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/meta/Cardinality;->MANY_TO_MANY:Lio/requery/meta/Cardinality;

    const/4 v0, 0x4

    .line 26
    new-array v0, v0, [Lio/requery/meta/Cardinality;

    sget-object v1, Lio/requery/meta/Cardinality;->ONE_TO_ONE:Lio/requery/meta/Cardinality;

    aput-object v1, v0, v2

    sget-object v1, Lio/requery/meta/Cardinality;->ONE_TO_MANY:Lio/requery/meta/Cardinality;

    aput-object v1, v0, v3

    sget-object v1, Lio/requery/meta/Cardinality;->MANY_TO_ONE:Lio/requery/meta/Cardinality;

    aput-object v1, v0, v4

    sget-object v1, Lio/requery/meta/Cardinality;->MANY_TO_MANY:Lio/requery/meta/Cardinality;

    aput-object v1, v0, v5

    sput-object v0, Lio/requery/meta/Cardinality;->dFp:[Lio/requery/meta/Cardinality;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/meta/Cardinality;
    .locals 1

    .line 26
    const-class v0, Lio/requery/meta/Cardinality;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/meta/Cardinality;

    return-object p0
.end method

.method public static values()[Lio/requery/meta/Cardinality;
    .locals 1

    .line 26
    sget-object v0, Lio/requery/meta/Cardinality;->dFp:[Lio/requery/meta/Cardinality;

    invoke-virtual {v0}, [Lio/requery/meta/Cardinality;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/meta/Cardinality;

    return-object v0
.end method


# virtual methods
.method public annotationClass()Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/annotation/Annotation;",
            ">;"
        }
    .end annotation

    .line 33
    sget-object v0, Lio/requery/meta/Cardinality$1;->dFq:[I

    invoke-virtual {p0}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 43
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 41
    :pswitch_0
    const-class v0, Lio/requery/o;

    return-object v0

    .line 39
    :pswitch_1
    const-class v0, Lio/requery/p;

    return-object v0

    .line 37
    :pswitch_2
    const-class v0, Lio/requery/s;

    return-object v0

    .line 35
    :pswitch_3
    const-class v0, Lio/requery/t;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

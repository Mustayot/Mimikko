.class public Ldef/hd;
.super Ljava/lang/Object;
.source "LoggerUtils.java"


# static fields
.field private static final UNKNOWN:Ljava/lang/String; = "UNKNOWN"

.field private static final acu:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Class;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Ldef/hd;->acu:Landroid/util/ArrayMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static O(Landroid/view/View;)Ldef/hl$f;
    .locals 1

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Lcom/android/launcher3/aa;

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/launcher3/aa;

    invoke-static {p0}, Ldef/hd;->k(Lcom/android/launcher3/aa;)Ldef/hl$f;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    .line 123
    invoke-static {p0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static P(Landroid/view/View;)Ldef/hl$f;
    .locals 2

    .line 151
    instance-of v0, p0, Lcom/android/launcher3/ButtonDropTarget;

    if-nez v0, :cond_0

    const/4 p0, 0x3

    .line 152
    invoke-static {p0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    .line 154
    invoke-static {v0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v0

    .line 155
    instance-of v1, p0, Lcom/android/launcher3/InfoDropTarget;

    if-eqz v1, :cond_1

    const/4 p0, 0x7

    .line 156
    iput p0, v0, Ldef/hl$f;->controlType:I

    goto :goto_0

    .line 157
    :cond_1
    instance-of v1, p0, Lcom/android/launcher3/UninstallDropTarget;

    if-eqz v1, :cond_2

    const/4 p0, 0x6

    .line 158
    iput p0, v0, Ldef/hl$f;->controlType:I

    goto :goto_0

    .line 159
    :cond_2
    instance-of p0, p0, Lcom/android/launcher3/DeleteDropTarget;

    if-eqz p0, :cond_3

    const/4 p0, 0x5

    .line 160
    iput p0, v0, Ldef/hl$f;->controlType:I

    :cond_3
    :goto_0
    return-object v0
.end method

.method public static varargs a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;
    .locals 1

    .line 200
    new-instance v0, Ldef/hl$e;

    invoke-direct {v0}, Ldef/hl$e;-><init>()V

    .line 201
    iput-object p1, v0, Ldef/hl$e;->alx:[Ldef/hl$f;

    .line 202
    iput-object p0, v0, Ldef/hl$e;->alw:Ldef/hl$a;

    return-object v0
.end method

.method public static a(ILdef/hk$b;)Ldef/hl$f;
    .locals 1

    .line 166
    new-instance v0, Ldef/hl$f;

    invoke-direct {v0}, Ldef/hl$f;-><init>()V

    .line 167
    iput p0, v0, Ldef/hl$f;->type:I

    .line 168
    iput-object p1, v0, Ldef/hl$f;->alM:Ldef/hk$b;

    return-object v0
.end method

.method public static a(ILjava/lang/Class;)Ljava/lang/String;
    .locals 8

    .line 48
    sget-object v0, Ldef/hd;->acu:Landroid/util/ArrayMap;

    monitor-enter v0

    .line 49
    :try_start_0
    sget-object v1, Ldef/hd;->acu:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    if-nez v1, :cond_2

    .line 51
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 52
    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 53
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v6, v7, :cond_0

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    .line 55
    :try_start_1
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v6, 0x0

    .line 56
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 62
    :cond_1
    :try_start_2
    sget-object v2, Ldef/hd;->acu:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    :cond_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 65
    invoke-virtual {v1, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    const-string p0, "UNKNOWN"

    :goto_1
    return-object p0

    :catchall_0
    move-exception p0

    .line 64
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static a(Ldef/hl$a;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    .line 71
    iget v1, p0, Ldef/hl$a;->type:I

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    if-eq v1, v0, :cond_0

    const-string p0, "UNKNOWN"

    return-object p0

    .line 78
    :cond_0
    iget p0, p0, Ldef/hl$a;->akH:I

    const-class v0, Ldef/hl$a$a;

    invoke-static {p0, v0}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 73
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$a;->akF:I

    const-class v2, Ldef/hl$a$c;

    invoke-static {v0, v2}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    iget v1, p0, Ldef/hl$a;->akF:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " direction="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hl$a;->akG:I

    const-class v0, Ldef/hl$a$b;

    invoke-static {p0, v0}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public static a(Ldef/hl$f;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 87
    :cond_0
    iget v0, p0, Ldef/hl$f;->type:I

    packed-switch v0, :pswitch_data_0

    const-string p0, "UNKNOWN TARGET TYPE"

    return-object p0

    .line 93
    :pswitch_0
    iget v0, p0, Ldef/hl$f;->containerType:I

    const-class v1, Ldef/hl$b;

    invoke-static {v0, v1}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 94
    iget v1, p0, Ldef/hl$f;->containerType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " id="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hl$f;->alG:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 96
    :cond_1
    iget v1, p0, Ldef/hl$f;->containerType:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " grid("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->afm:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hl$f;->afn:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    return-object v0

    .line 91
    :pswitch_1
    iget p0, p0, Ldef/hl$f;->controlType:I

    const-class v0, Ldef/hl$c;

    invoke-static {p0, v0}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :pswitch_2
    invoke-static {p0}, Ldef/hd;->b(Ldef/hl$f;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Ldef/hl$f;)Ljava/lang/String;
    .locals 2

    .line 106
    iget v0, p0, Ldef/hl$f;->ze:I

    const-class v1, Ldef/hl$d;

    invoke-static {v0, v1}, Ldef/hd;->a(ILjava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 107
    iget v1, p0, Ldef/hl$f;->alI:I

    if-eqz v1, :cond_0

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", packageHash="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alI:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", predictiveRank="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alL:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 110
    :cond_0
    iget v1, p0, Ldef/hl$f;->alJ:I

    if-eqz v1, :cond_1

    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", componentHash="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alJ:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", predictiveRank="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alL:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    :cond_1
    iget v1, p0, Ldef/hl$f;->alK:I

    if-eqz v1, :cond_2

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", intentHash="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alK:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", predictiveRank="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->alL:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", grid("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->afm:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->afn:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), span("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->spanX:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/hl$f;->spanY:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "), pageIdx="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Ldef/hl$f;->alG:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bo(I)Ldef/hl$f;
    .locals 1

    .line 173
    new-instance v0, Ldef/hl$f;

    invoke-direct {v0}, Ldef/hl$f;-><init>()V

    .line 174
    iput p0, v0, Ldef/hl$f;->type:I

    return-object v0
.end method

.method public static bp(I)Ldef/hl$f;
    .locals 1

    const/4 v0, 0x3

    .line 178
    invoke-static {v0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v0

    .line 179
    iput p0, v0, Ldef/hl$f;->containerType:I

    return-object v0
.end method

.method public static bq(I)Ldef/hl$a;
    .locals 1

    .line 184
    new-instance v0, Ldef/hl$a;

    invoke-direct {v0}, Ldef/hl$a;-><init>()V

    .line 185
    iput p0, v0, Ldef/hl$a;->type:I

    return-object v0
.end method

.method public static br(I)Ldef/hl$a;
    .locals 1

    const/4 v0, 0x2

    .line 189
    invoke-static {v0}, Ldef/hd;->bq(I)Ldef/hl$a;

    move-result-object v0

    .line 190
    iput p0, v0, Ldef/hl$a;->akH:I

    return-object v0
.end method

.method public static bs(I)Ldef/hl$a;
    .locals 1

    const/4 v0, 0x0

    .line 194
    invoke-static {v0}, Ldef/hd;->bq(I)Ldef/hl$a;

    move-result-object v0

    .line 195
    iput p0, v0, Ldef/hl$a;->akF:I

    return-object v0
.end method

.method public static k(Lcom/android/launcher3/aa;)Ldef/hl$f;
    .locals 4

    const/4 v0, 0x1

    .line 127
    invoke-static {v0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v1

    .line 129
    iget p0, p0, Lcom/android/launcher3/aa;->ze:I

    const/4 v2, 0x4

    if-eq p0, v2, :cond_1

    const/4 v3, 0x6

    if-eq p0, v3, :cond_0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 138
    :pswitch_0
    iput v2, v1, Ldef/hl$f;->ze:I

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x2

    .line 135
    iput p0, v1, Ldef/hl$f;->ze:I

    goto :goto_0

    .line 131
    :pswitch_2
    iput v0, v1, Ldef/hl$f;->ze:I

    const/16 p0, -0x64

    .line 132
    iput p0, v1, Ldef/hl$f;->alL:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x5

    .line 144
    iput p0, v1, Ldef/hl$f;->ze:I

    goto :goto_0

    :cond_1
    const/4 p0, 0x3

    .line 141
    iput p0, v1, Ldef/hl$f;->ze:I

    :goto_0
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

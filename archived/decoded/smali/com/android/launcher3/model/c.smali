.class public Lcom/android/launcher3/model/c;
.super Ljava/lang/Object;
.source "BgDataModel.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BgDataModel"


# instance fields
.field public final acS:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/aa;",
            ">;"
        }
    .end annotation
.end field

.field public final acT:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/aa;",
            ">;"
        }
    .end annotation
.end field

.field public final acU:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/af;",
            ">;"
        }
    .end annotation
.end field

.field public final acV:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;",
            ">;"
        }
    .end annotation
.end field

.field public final acW:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/q;",
            ">;"
        }
    .end annotation
.end field

.field public final acX:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final acY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/launcher3/shortcuts/f;",
            "Landroid/util/MutableInt;",
            ">;"
        }
    .end annotation
.end field

.field public acZ:Z

.field public final ada:Lcom/android/launcher3/util/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/r<",
            "Lcom/android/launcher3/util/b;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final adb:Lcom/android/launcher3/model/q;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    .line 88
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    .line 108
    new-instance v0, Lcom/android/launcher3/util/r;

    invoke-direct {v0}, Lcom/android/launcher3/util/r;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    .line 113
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/d;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/d;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/model/c;->adb:Lcom/android/launcher3/model/q;

    return-void
.end method

.method private declared-synchronized b(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p4

    monitor-enter p0

    .line 180
    :try_start_0
    new-instance v2, Ldef/hb;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Ldef/hb;-><init>(II)V

    .line 181
    new-instance v3, Lcom/android/launcher3/util/n;

    invoke-direct {v3}, Lcom/android/launcher3/util/n;-><init>()V

    const/4 v5, 0x0

    .line 182
    :goto_0
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    if-ge v5, v6, :cond_0

    .line 183
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    new-instance v6, Ldef/hb;

    invoke-direct {v6, v7, v5}, Ldef/hb;-><init>(II)V

    invoke-virtual {v3, v8, v9, v6}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 188
    :goto_1
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v6}, Lcom/android/launcher3/util/n;->size()I

    move-result v6

    const-wide/16 v8, -0x64

    const-wide/16 v10, -0x65

    if-ge v5, v6, :cond_4

    .line 189
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v6, v5}, Lcom/android/launcher3/util/n;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/q;

    .line 190
    new-instance v12, Ldef/hb;

    const/4 v13, 0x3

    iget-object v14, v1, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v14}, Lcom/android/launcher3/util/n;->size()I

    move-result v14

    invoke-direct {v12, v13, v14}, Ldef/hb;-><init>(II)V

    .line 191
    invoke-virtual {v12, v6}, Ldef/hb;->j(Lcom/android/launcher3/aa;)Ldef/hf$b;

    .line 192
    iget-object v13, v6, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/launcher3/bb;

    .line 193
    new-instance v15, Ldef/hb;

    invoke-direct {v15, v14}, Ldef/hb;-><init>(Lcom/android/launcher3/aa;)V

    .line 194
    invoke-virtual {v15, v14}, Ldef/hb;->j(Lcom/android/launcher3/aa;)Ldef/hf$b;

    .line 195
    invoke-virtual {v12, v15}, Ldef/hb;->a(Ldef/hb;)V

    goto :goto_2

    .line 197
    :cond_1
    iget-wide v13, v6, Lcom/android/launcher3/q;->tH:J

    cmp-long v15, v13, v10

    if-nez v15, :cond_2

    .line 198
    invoke-virtual {v2, v12}, Ldef/hb;->a(Ldef/hb;)V

    goto :goto_3

    .line 199
    :cond_2
    iget-wide v10, v6, Lcom/android/launcher3/q;->tH:J

    cmp-long v13, v10, v8

    if-nez v13, :cond_3

    .line 200
    iget-wide v8, v6, Lcom/android/launcher3/q;->tG:J

    invoke-virtual {v3, v8, v9}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/hb;

    invoke-virtual {v6, v12}, Ldef/hb;->a(Ldef/hb;)V

    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    const/4 v5, 0x0

    .line 204
    :goto_4
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 205
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/aa;

    .line 206
    instance-of v12, v6, Lcom/android/launcher3/q;

    if-eqz v12, :cond_5

    goto :goto_5

    .line 209
    :cond_5
    new-instance v12, Ldef/hb;

    invoke-direct {v12, v6}, Ldef/hb;-><init>(Lcom/android/launcher3/aa;)V

    .line 210
    invoke-virtual {v12, v6}, Ldef/hb;->j(Lcom/android/launcher3/aa;)Ldef/hf$b;

    .line 211
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tH:J

    cmp-long v15, v13, v10

    if-nez v15, :cond_6

    .line 212
    invoke-virtual {v2, v12}, Ldef/hb;->a(Ldef/hb;)V

    goto :goto_5

    .line 213
    :cond_6
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tH:J

    cmp-long v15, v13, v8

    if-nez v15, :cond_7

    .line 214
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v3, v13, v14}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/hb;

    invoke-virtual {v6, v12}, Ldef/hb;->a(Ldef/hb;)V

    :cond_7
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_8
    const/4 v5, 0x0

    .line 217
    :goto_6
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_b

    .line 218
    iget-object v6, v1, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/launcher3/aa;

    .line 219
    new-instance v12, Ldef/hb;

    invoke-direct {v12, v6}, Ldef/hb;-><init>(Lcom/android/launcher3/aa;)V

    .line 220
    invoke-virtual {v12, v6}, Ldef/hb;->j(Lcom/android/launcher3/aa;)Ldef/hf$b;

    .line 221
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tH:J

    cmp-long v15, v13, v10

    if-nez v15, :cond_9

    .line 222
    invoke-virtual {v2, v12}, Ldef/hb;->a(Ldef/hb;)V

    goto :goto_7

    .line 223
    :cond_9
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tH:J

    cmp-long v15, v13, v8

    if-nez v15, :cond_a

    .line 224
    iget-wide v13, v6, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v3, v13, v14}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/hb;

    invoke-virtual {v6, v12}, Ldef/hb;->a(Ldef/hb;)V

    :cond_a
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 230
    :cond_b
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 231
    invoke-virtual {v2}, Ldef/hb;->rb()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x0

    .line 232
    :goto_8
    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->size()I

    move-result v6

    if-ge v2, v6, :cond_c

    .line 233
    invoke-virtual {v3, v2}, Lcom/android/launcher3/util/n;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/hb;

    invoke-virtual {v6}, Ldef/hb;->rb()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 236
    :cond_c
    array-length v2, v0

    if-le v2, v7, :cond_e

    aget-object v0, v0, v7

    const-string v2, "--debug"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 237
    :goto_9
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_d

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/hf$b;

    invoke-static {v3}, Ldef/hb;->a(Ldef/hf$b;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p3

    invoke-virtual {v3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 240
    :cond_d
    monitor-exit p0

    return-void

    .line 242
    :cond_e
    :try_start_1
    new-instance v0, Ldef/hf$d;

    invoke-direct {v0}, Ldef/hf$d;-><init>()V

    .line 243
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ldef/hf$b;

    iput-object v2, v0, Ldef/hf$d;->afy:[Ldef/hf$b;

    .line 244
    :goto_a
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v4, v2, :cond_f

    .line 245
    iget-object v2, v0, Ldef/hf$d;->afy:[Ldef/hf$b;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/hf$b;

    aput-object v3, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 247
    :cond_f
    new-instance v2, Ljava/io/FileOutputStream;

    move-object/from16 v3, p2

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 250
    :try_start_2
    invoke-static {v0}, Ldef/aah;->f(Ldef/aah;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    const-string v2, "BgDataModel"

    .line 251
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ldef/aah;->f(Ldef/aah;)[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "Bytes"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_b

    :catch_0
    move-exception v0

    :try_start_3
    const-string v2, "BgDataModel"

    const-string v3, "Exception writing dumpsys --proto"

    .line 253
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 256
    :goto_b
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 179
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public declared-synchronized a(Landroid/content/Context;Lcom/android/launcher3/aa;Z)V
    .locals 4

    monitor-enter p0

    .line 312
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    iget-wide v1, p2, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v0, v1, v2, p2}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 313
    iget v0, p2, Lcom/android/launcher3/aa;->ze:I

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_3

    .line 360
    :sswitch_0
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    .line 320
    :sswitch_1
    invoke-static {p2}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v0

    .line 321
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/MutableInt;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 323
    new-instance v1, Landroid/util/MutableInt;

    invoke-direct {v1, v2}, Landroid/util/MutableInt;-><init>(I)V

    .line 324
    iget-object v3, p0, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 326
    :cond_0
    iget v3, v1, Landroid/util/MutableInt;->value:I

    add-int/2addr v3, v2

    iput v3, v1, Landroid/util/MutableInt;->value:I

    :goto_0
    if-eqz p3, :cond_1

    .line 330
    iget v1, v1, Landroid/util/MutableInt;->value:I

    if-ne v1, v2, :cond_1

    .line 331
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/android/launcher3/shortcuts/a;->b(Lcom/android/launcher3/shortcuts/f;)V

    goto :goto_1

    .line 356
    :sswitch_2
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    check-cast p2, Lcom/android/launcher3/af;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 315
    :sswitch_3
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    iget-wide v0, p2, Lcom/android/launcher3/aa;->id:J

    move-object p3, p2

    check-cast p3, Lcom/android/launcher3/q;

    invoke-virtual {p1, v0, v1, p3}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 316
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 337
    :cond_1
    :goto_1
    :sswitch_4
    iget-wide v0, p2, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v2, -0x64

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4

    iget-wide v0, p2, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v2, -0x65

    cmp-long p1, v0, v2

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p3, :cond_3

    .line 342
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    iget-wide v0, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result p1

    if-nez p1, :cond_5

    .line 344
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "adding item: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " to a folder that  doesn\'t exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BgDataModel"

    .line 346
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 349
    :cond_3
    iget-wide v0, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {p0, v0, v1}, Lcom/android/launcher3/model/c;->z(J)Lcom/android/launcher3/q;

    move-result-object p1

    check-cast p2, Lcom/android/launcher3/bb;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    goto :goto_3

    .line 339
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    :cond_5
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 311
    monitor-exit p0

    throw p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_4
        0x1 -> :sswitch_4
        0x2 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_2
        0x6 -> :sswitch_1
        0x2016 -> :sswitch_0
        0x2017 -> :sswitch_0
    .end sparse-switch
.end method

.method public declared-synchronized a(Landroid/content/Context;Ljava/lang/Iterable;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/launcher3/aa;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 263
    :try_start_0
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/aa;

    .line 264
    iget v1, v0, Lcom/android/launcher3/aa;->ze:I

    sparse-switch v1, :sswitch_data_0

    goto :goto_2

    .line 301
    :sswitch_0
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 282
    :sswitch_1
    invoke-static {v0}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object v1

    .line 283
    iget-object v2, p0, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/MutableInt;

    if-eqz v2, :cond_0

    .line 284
    iget v3, v2, Landroid/util/MutableInt;->value:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v2, Landroid/util/MutableInt;->value:I

    if-nez v3, :cond_1

    .line 285
    :cond_0
    invoke-static {p1}, Lcom/android/launcher3/InstallShortcutReceiver;->N(Landroid/content/Context;)Ljava/util/HashSet;

    move-result-object v2

    .line 286
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 287
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/launcher3/shortcuts/a;->a(Lcom/android/launcher3/shortcuts/f;)V

    goto :goto_1

    .line 297
    :sswitch_2
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 266
    :sswitch_3
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    iget-wide v2, v0, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v1, v2, v3}, Lcom/android/launcher3/util/n;->remove(J)V

    .line 278
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 293
    :cond_1
    :goto_1
    :sswitch_4
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 307
    :goto_2
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    iget-wide v2, v0, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v1, v2, v3}, Lcom/android/launcher3/util/n;->remove(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 309
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 262
    monitor-exit p0

    throw p1

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_4
        0x1 -> :sswitch_4
        0x2 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_2
        0x6 -> :sswitch_1
        0x2016 -> :sswitch_0
        0x2017 -> :sswitch_0
    .end sparse-switch
.end method

.method public varargs declared-synchronized a(Landroid/content/Context;[Lcom/android/launcher3/aa;)V
    .locals 0

    monitor-enter p0

    .line 259
    :try_start_0
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;Ljava/lang/Iterable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 258
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/shortcuts/e;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 388
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {v0}, Lcom/android/launcher3/util/r;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 389
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 390
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/util/b;

    .line 391
    iget-object v2, v1, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, v1, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    .line 392
    invoke-virtual {v1, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 393
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    .line 399
    :cond_1
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/launcher3/shortcuts/e;

    .line 400
    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isEnabled()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 401
    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isDeclaredInManifest()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isDynamic()Z

    move-result p3

    if-eqz p3, :cond_4

    :cond_3
    const/4 p3, 0x1

    goto :goto_2

    :cond_4
    const/4 p3, 0x0

    :goto_2
    if-eqz p3, :cond_2

    .line 403
    new-instance p3, Lcom/android/launcher3/util/b;

    .line 404
    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->getActivity()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p3, v0, v1}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 405
    iget-object v0, p0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p3, p2}, Lcom/android/launcher3/util/r;->addToList(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 408
    :cond_5
    monitor-exit p0

    return-void

    .line 386
    :goto_3
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 120
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 121
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->clear()V

    .line 122
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->clear()V

    .line 123
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 124
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acY:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 125
    iget-object v0, p0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {v0}, Lcom/android/launcher3/util/r;->clear()V

    .line 126
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 118
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 131
    :try_start_0
    array-length v0, p4

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget-object v0, p4, v1

    const-string v2, "--proto"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/launcher3/model/c;->b(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    monitor-exit p0

    return-void

    .line 135
    :cond_0
    :try_start_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Data Model:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 136
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ---- workspace screens: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 137
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 140
    :cond_1
    invoke-virtual {p3}, Ljava/io/PrintWriter;->println()V

    .line 141
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ---- workspace items "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 142
    :goto_1
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v2, 0x9

    if-ge p2, v0, :cond_2

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    invoke-virtual {v2}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 145
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ---- appwidget items "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 146
    :goto_2
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_3

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/model/c;->acU:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/af;

    invoke-virtual {v3}, Lcom/android/launcher3/af;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 150
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " --- mimikko spec widget "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 151
    :goto_3
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_4

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/model/c;->acV:Ljava/util/ArrayList;

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/b;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    .line 155
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ---- folder items "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 156
    :goto_4
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->size()I

    move-result v0

    if-ge p2, v0, :cond_5

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, p2}, Lcom/android/launcher3/util/n;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/q;

    invoke-virtual {v3}, Lcom/android/launcher3/q;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    .line 159
    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ---- items id map "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 160
    :goto_5
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v0}, Lcom/android/launcher3/util/n;->size()I

    move-result v0

    if-ge p2, v0, :cond_6

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3, p2}, Lcom/android/launcher3/util/n;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    invoke-virtual {v3}, Lcom/android/launcher3/aa;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 164
    :cond_6
    array-length p2, p4

    if-lez p2, :cond_8

    aget-object p2, p4, v1

    const-string p4, "--all"

    invoke-static {p2, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 165
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "shortcuts"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 166
    iget-object p2, p0, Lcom/android/launcher3/model/c;->ada:Lcom/android/launcher3/util/r;

    invoke-virtual {p2}, Lcom/android/launcher3/util/r;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_6
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/ArrayList;

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 168
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_7
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_7

    .line 171
    :cond_7
    invoke-virtual {p3}, Ljava/io/PrintWriter;->println()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    .line 174
    :cond_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 130
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized z(J)Lcom/android/launcher3/q;
    .locals 2

    monitor-enter p0

    .line 373
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/q;

    if-nez v0, :cond_0

    .line 376
    new-instance v0, Lcom/android/launcher3/q;

    invoke-direct {v0}, Lcom/android/launcher3/q;-><init>()V

    .line 377
    iget-object v1, p0, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 379
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 372
    monitor-exit p0

    throw p1
.end method

.class public Lcom/mimikko/user/provider/UserProvider;
.super Landroid/content/ContentProvider;
.source "UserProvider.java"


# static fields
.field public static final EZ:Ljava/lang/String; = "value"

.field private static final TAG:Ljava/lang/String; = "UserProvider"

.field private static final bHA:Ljava/lang/String; = "method_logout"

.field private static final bHB:Ljava/lang/String; = "get_token"

.field private static final bHC:Ljava/lang/String; = "get_skin_info"

.field private static final bHD:Ljava/lang/String; = "is_login"

.field private static final bHw:Ljava/lang/String; = "get_request_vip_status_time"

.field private static final bHx:Ljava/lang/String; = "set_request_vip_status_time"

.field private static final bHy:Ljava/lang/String; = "get_vip_status"

.field private static final bHz:Ljava/lang/String; = "set_vip_status"

.field private static final cZq:Ljava/lang/String; = "get_user_avatar"

.field private static final cZr:Ljava/lang/String; = "get_title_list"

.field private static final dvd:I = 0xc8

.field private static final dve:I = 0x4c

.field private static final dvf:I


# instance fields
.field private cjr:Ljava/util/TimeZone;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "#f7657c"

    .line 65
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/mimikko/user/provider/UserProvider;->dvf:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    const-string v0, "Asia/Shanghai"

    .line 68
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/provider/UserProvider;->cjr:Ljava/util/TimeZone;

    return-void
.end method

.method private bj(Ljava/lang/Object;)Landroid/database/Cursor;
    .locals 3

    .line 85
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "value"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 86
    invoke-virtual {v0}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v1

    const-string v2, "value"

    .line 87
    invoke-virtual {v1, v2, p1}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    return-object v0
.end method

.method private cR(J)Ljava/lang/String;
    .locals 2

    .line 133
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 134
    iget-object v1, p0, Lcom/mimikko/user/provider/UserProvider;->cjr:Ljava/util/TimeZone;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 135
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 7
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 141
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p2, "get_record_sign_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xf

    goto/16 :goto_1

    :sswitch_1
    const-string p2, "get_title_list"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string p2, "get_token"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto/16 :goto_1

    :sswitch_3
    const-string p2, "method_update_task_event"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x11

    goto/16 :goto_1

    :sswitch_4
    const-string p2, "save_skin_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto/16 :goto_1

    :sswitch_5
    const-string p2, "get_user_name"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto/16 :goto_1

    :sswitch_6
    const-string p2, "set_request_vip_status_time"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    goto/16 :goto_1

    :sswitch_7
    const-string p2, "record_sign_time"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xe

    goto/16 :goto_1

    :sswitch_8
    const-string p2, "get_user_avatar"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto/16 :goto_1

    :sswitch_9
    const-string p2, "is_login"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_a
    const-string p2, "method_remove_task_event"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x12

    goto :goto_1

    :sswitch_b
    const-string p2, "get_vip_status"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xb

    goto :goto_1

    :sswitch_c
    const-string p2, "get_user_id"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_d
    const-string p2, "method_update_task_event_step"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x10

    goto :goto_1

    :sswitch_e
    const-string p2, "method_find_task_event"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    goto :goto_1

    :sswitch_f
    const-string p2, "get_skin_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    goto :goto_1

    :sswitch_10
    const-string p2, "set_vip_status"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xc

    goto :goto_1

    :sswitch_11
    const-string p2, "method_logout"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :sswitch_12
    const-string p2, "get_request_vip_status_time"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    if-eqz p3, :cond_1

    const-string p1, "value"

    .line 311
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string p2, "index"

    .line 312
    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    .line 313
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 314
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    .line 315
    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    const-string v0, "value"

    .line 317
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z

    move-result p1

    .line 316
    invoke-virtual {p3, v0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p3

    :cond_1
    :pswitch_1
    if-eqz p3, :cond_3

    .line 323
    const-class p1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "value"

    .line 324
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 325
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    if-eqz p1, :cond_2

    const-string p3, "value"

    .line 328
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    .line 327
    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_2
    return-object p2

    :cond_3
    :pswitch_2
    if-eqz p3, :cond_15

    .line 335
    const-class p1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "value"

    .line 336
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 337
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    if-eqz p1, :cond_4

    const-string p3, "value"

    .line 340
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    move-result p1

    .line 339
    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_4
    return-object p2

    .line 282
    :pswitch_3
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->getUserId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_8

    if-nez p3, :cond_5

    goto/16 :goto_3

    .line 287
    :cond_5
    const-class v1, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "value"

    .line 288
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    if-nez p3, :cond_6

    const-string p1, "UserProvider"

    const-string p3, "call: METHOD_GET_RECORD_SIGN_INFO SignRecordInfo is null"

    .line 290
    invoke-static {p1, p3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 293
    :cond_6
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v1

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avz()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    .line 294
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v3

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avz()J

    move-result-wide p2

    invoke-static {v3, v4, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    .line 295
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bma;->axp()Ldef/bra;

    move-result-object v3

    const-class v4, Lcom/mimikko/user/beans/models/SignRecordEntity;

    new-array v0, v0, [Lio/requery/meta/n;

    .line 296
    invoke-virtual {v3, v4, v0}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v3, Lcom/mimikko/user/beans/models/SignRecordEntity;->USER_ID:Lio/requery/meta/n;

    .line 297
    invoke-interface {v3, p1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {v0, p1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    .line 298
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/meta/n;->bX(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/f;

    invoke-interface {p1, v0}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object v0, Lcom/mimikko/user/beans/models/SignRecordEntity;->SERVER_TIME:Lio/requery/meta/n;

    .line 299
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v0, p2}, Lio/requery/meta/n;->bW(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    .line 300
    invoke-interface {p1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/brc;

    invoke-virtual {p1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object p1

    .line 301
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 302
    new-instance p3, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 303
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/models/SignRecordEntity;

    .line 304
    new-instance v1, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/SignRecordEntity;->getServerTime()J

    move-result-wide v2

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/SignRecordEntity;->getLocalTime()J

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;-><init>(JJ)V

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    const-string p1, "value"

    .line 306
    invoke-virtual {p2, p1, p3}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object p2

    :cond_8
    :goto_3
    const-string v0, "UserProvider"

    .line 284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call: METHOD_GET_RECORD_SIGN_INFO, userId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", extras="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    .line 259
    :pswitch_4
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->getUserId()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c

    if-nez p3, :cond_9

    goto :goto_4

    .line 264
    :cond_9
    const-class v2, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v2, "value"

    .line 265
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    if-nez p3, :cond_a

    return-object p2

    :cond_a
    const-string p2, "UserProvider"

    .line 269
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "record time, serverTime="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/mimikko/user/provider/UserProvider;->cR(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", localTime="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avz()J

    move-result-wide v3

    invoke-direct {p0, v3, v4}, Lcom/mimikko/user/provider/UserProvider;->cR(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 269
    invoke-static {p2, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    new-instance p2, Lcom/mimikko/user/beans/models/SignRecordEntity;

    invoke-direct {p2}, Lcom/mimikko/user/beans/models/SignRecordEntity;-><init>()V

    .line 272
    invoke-virtual {p2, p1}, Lcom/mimikko/user/beans/models/SignRecordEntity;->setUserId(Ljava/lang/String;)V

    .line 273
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/mimikko/user/beans/models/SignRecordEntity;->setServerTime(J)V

    .line 274
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avz()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/mimikko/user/beans/models/SignRecordEntity;->setLocalTime(J)V

    .line 275
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bra;->cr(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/models/SignRecordEntity;

    .line 276
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p3, "value"

    if-eqz p1, :cond_b

    const/4 v0, 0x1

    .line 277
    :cond_b
    invoke-virtual {p2, p3, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p2

    :cond_c
    :goto_4
    const-string v0, "UserProvider"

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call: METHOD_RECORD_SIGN_TIME, userId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", extras="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :pswitch_5
    if-eqz p3, :cond_d

    const-string p1, "value"

    .line 249
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 250
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 251
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p3

    invoke-static {p1}, Lcom/mimikko/mimikkoui/task/TaskType;->fromId(I)Lcom/mimikko/mimikkoui/task/TaskType;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/task/b;->c(Lcom/mimikko/mimikkoui/task/TaskType;)Lcom/mimikko/mimikkoui/task/TaskEvent;

    move-result-object p1

    const-string p3, "value"

    .line 252
    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object p2

    :cond_d
    return-object p2

    :pswitch_6
    if-eqz p3, :cond_e

    const-string p1, "value"

    .line 242
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 243
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3, p1}, Ldef/bma;->fC(Z)Z

    :cond_e
    return-object p2

    .line 236
    :pswitch_7
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 237
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->isVip()Z

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p1

    :pswitch_8
    if-eqz p3, :cond_f

    const-string p1, "value"

    .line 227
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 228
    invoke-virtual {p0}, Lcom/mimikko/user/provider/UserProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 229
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "user_key_request_vip_last_date"

    .line 230
    invoke-interface {p1, p3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 231
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_f
    return-object p2

    .line 219
    :pswitch_9
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 220
    invoke-virtual {p0}, Lcom/mimikko/user/provider/UserProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string p3, "user_key_request_vip_last_date"

    const-wide/16 v0, 0x0

    .line 221
    invoke-interface {p2, p3, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p2

    const-string v0, "value"

    .line 222
    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    return-object p1

    :pswitch_a
    if-nez p3, :cond_10

    return-object p2

    .line 201
    :cond_10
    const-class p1, Lcom/mimikko/common/bean/SkinInfo;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string p1, "value"

    .line 202
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/SkinInfo;

    if-nez p1, :cond_11

    return-object p2

    :cond_11
    const-string p2, "UserProvider"

    .line 206
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "call: METHOD_SAVE_SKIN_INFO, "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual {p1}, Lcom/mimikko/common/bean/SkinInfo;->getSkinType()I

    move-result p2

    invoke-static {p2}, Lcom/mimikko/user/enums/ThemeType;->fromType(I)Lcom/mimikko/user/enums/ThemeType;

    move-result-object p2

    if-nez p2, :cond_12

    const-string p3, "UserProvider"

    const-string v0, "call: METHOD_SAVE_SKIN_INFO, themeType is null"

    .line 209
    invoke-static {p3, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    :cond_12
    new-instance p3, Lcom/mimikko/user/theme/ThemeInfo;

    iget v2, p2, Lcom/mimikko/user/enums/ThemeType;->id:I

    invoke-virtual {p1}, Lcom/mimikko/common/bean/SkinInfo;->getSkinFuzzy()I

    move-result v3

    invoke-virtual {p1}, Lcom/mimikko/common/bean/SkinInfo;->getSkinAlpha()I

    move-result v4

    .line 212
    invoke-virtual {p1}, Lcom/mimikko/common/bean/SkinInfo;->getSkinImgUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/mimikko/common/bean/SkinInfo;->getSkinThemeColor()I

    move-result v6

    move-object v1, p3

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/theme/ThemeInfo;-><init>(IIILjava/lang/String;I)V

    .line 213
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1, p3}, Ldef/bma;->a(Lcom/mimikko/user/theme/ThemeInfo;)Z

    move-result p1

    .line 214
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p3, "value"

    .line 215
    invoke-virtual {p2, p3, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p2

    .line 185
    :pswitch_b
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bma;->aCZ()Lcom/mimikko/user/theme/ThemeInfo;

    move-result-object p1

    .line 186
    new-instance p2, Lcom/mimikko/common/bean/SkinInfo;

    invoke-direct {p2}, Lcom/mimikko/common/bean/SkinInfo;-><init>()V

    .line 187
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result p3

    invoke-static {p3}, Lcom/mimikko/user/enums/ThemeType;->fromId(I)Lcom/mimikko/user/enums/ThemeType;

    move-result-object p3

    .line 188
    iget p3, p3, Lcom/mimikko/user/enums/ThemeType;->themeType:I

    invoke-virtual {p2, p3}, Lcom/mimikko/common/bean/SkinInfo;->setSkinType(I)V

    .line 189
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/mimikko/common/bean/SkinInfo;->setSkinAlpha(I)V

    .line 190
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/mimikko/common/bean/SkinInfo;->setSkinFuzzy(I)V

    .line 191
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/mimikko/common/bean/SkinInfo;->setSkinImgUrl(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/mimikko/common/bean/SkinInfo;->setSkinThemeColor(I)V

    .line 193
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p3, "value"

    .line 194
    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object p1

    .line 173
    :pswitch_c
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 174
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p2

    if-eqz p2, :cond_14

    .line 175
    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_14

    .line 176
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 177
    invoke-virtual {p2}, Lcom/mimikko/user/beans/UserInformation;->getTitleList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/bean/e;

    .line 178
    invoke-virtual {v0}, Lcom/mimikko/common/bean/e;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_13
    const-string p2, "value"

    .line 180
    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_14
    return-object p1

    .line 168
    :pswitch_d
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 169
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->getUserId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 163
    :pswitch_e
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 164
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->getUserName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 158
    :pswitch_f
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 159
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->avA()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 153
    :pswitch_10
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 154
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->getToken()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :pswitch_11
    const-string p1, "UserProvider"

    const-string p3, "UserProvider call METHOD_LOGOUT"

    .line 148
    invoke-static {p1, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const p3, 0x30002

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-object p2

    .line 143
    :pswitch_12
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "value"

    .line 144
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bma;->Xq()Z

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p1

    :cond_15
    :goto_6
    return-object p2

    :sswitch_data_0
    .sparse-switch
        -0x7fc2fdc1 -> :sswitch_12
        -0x75ff4d58 -> :sswitch_11
        -0x69a27daf -> :sswitch_10
        -0x67e50b79 -> :sswitch_f
        -0x4dfee5b8 -> :sswitch_e
        -0x3e5cba0d -> :sswitch_d
        -0x43591da -> :sswitch_c
        -0x7f123 -> :sswitch_b
        0x705a1d -> :sswitch_a
        0x70a5814 -> :sswitch_9
        0xa7fa4e4 -> :sswitch_8
        0x27ae31a1 -> :sswitch_7
        0x3009cb4b -> :sswitch_6
        0x32e9c4d6 -> :sswitch_5
        0x410fe1ee -> :sswitch_4
        0x43d4acb8 -> :sswitch_3
        0x446553d0 -> :sswitch_2
        0x4d93f2ae -> :sswitch_1
        0x7f22ed4b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ContentValues;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .locals 2

    .line 72
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/provider/UserProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bma;->init(Landroid/content/Context;)V

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/user/provider/UserProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bjw;->init(Landroid/content/Context;)V

    .line 74
    invoke-virtual {p0}, Lcom/mimikko/user/provider/UserProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/user/theme/a;->hk(Landroid/content/Context;)V

    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0
    .param p1    # Landroid/net/Uri;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ContentValues;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 p1, 0x0

    return p1
.end method

.class public Lcom/mimikko/mimikkoui/servant_library/utils/d;
.super Ljava/lang/Object;
.source "TimeCodeFinder.java"


# static fields
.field public static final DATE_FORMAT:Ljava/lang/String; = "yyyy\u5e74MM\u6708dd\u65e5"

.field public static final TAG:Ljava/lang/String; = "TimeCodeFinder"

.field public static final TAG_LOAD:I = 0x3e8

.field public static final cOI:I = 0x17

.field public static final cOJ:I = 0x0

.field public static final cOK:I = 0x6

.field public static final cOL:I = 0x0

.field private static cOM:I = 0x3b

.field private static cON:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation
.end field

.field private static cOO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation
.end field

.field private static cOP:Ljava/lang/String;

.field private static final cOQ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final cOR:Ljava/util/Calendar;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cON:Ljava/util/List;

    const/4 v0, 0x0

    .line 43
    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    .line 44
    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOP:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOQ:Ljava/util/List;

    .line 46
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static C(Landroid/content/Context;I)Ljava/util/List;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 89
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    .line 90
    new-instance p1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;

    const-class v0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;

    invoke-direct {p1, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;-><init>(Ljava/lang/Class;)V

    .line 91
    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->d(Landroid/content/res/XmlResourceParser;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;
    .locals 2

    .line 229
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 230
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 232
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 233
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p1

    .line 234
    invoke-virtual {p1, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 237
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static asD()V
    .locals 3

    .line 49
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    return-void
.end method

.method public static asE()V
    .locals 2

    .line 53
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method

.method public static asF()Z
    .locals 5

    .line 160
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asD()V

    .line 161
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    const/16 v1, 0xb

    .line 162
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0xc

    .line 163
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/16 v2, 0x17

    const/4 v3, 0x6

    const/4 v4, 0x0

    if-ge v3, v1, :cond_0

    if-ge v1, v2, :cond_0

    return v4

    :cond_0
    if-ne v1, v3, :cond_1

    if-ltz v0, :cond_1

    return v4

    :cond_1
    if-ne v1, v2, :cond_2

    if-gez v0, :cond_2

    return v4

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public static fE(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 57
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fF(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 58
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asD()V

    .line 59
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    const/16 v1, 0xb

    .line 60
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0xc

    .line 61
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 62
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;

    .line 63
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v3

    .line 64
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getBeginHour()I

    move-result v4

    .line 65
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getBeginMinute()I

    move-result v5

    .line 66
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getEndHour()I

    move-result v6

    .line 67
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getEndMinute()I

    move-result v2

    if-ge v4, v1, :cond_1

    if-ge v1, v6, :cond_1

    return-object v3

    :cond_1
    if-ne v1, v4, :cond_2

    if-ge v5, v0, :cond_2

    return-object v3

    :cond_2
    if-ne v1, v6, :cond_0

    if-ge v0, v2, :cond_0

    return-object v3

    :cond_3
    const-string p0, ""

    return-object p0
.end method

.method public static fF(Landroid/content/Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation

    .line 80
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cON:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cON:Ljava/util/List;

    sget v1, Ldef/ben$a;->times:I

    invoke-static {p0, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->C(Landroid/content/Context;I)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 83
    :cond_0
    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cON:Ljava/util/List;

    return-object p0
.end method

.method public static fG(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 96
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fH(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 97
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asD()V

    .line 98
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    const/16 v1, 0xb

    .line 99
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    const/16 v2, 0xc

    .line 100
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 101
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOQ:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 102
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOQ:Ljava/util/List;

    .line 103
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;

    .line 104
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getBeginHour()I

    move-result v5

    .line 105
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getBeginMinute()I

    move-result v6

    .line 106
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getEndHour()I

    move-result v7

    .line 107
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getEndMinute()I

    move-result v8

    if-ge v5, v1, :cond_1

    if-ge v1, v7, :cond_1

    .line 109
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-ne v1, v5, :cond_2

    if-ge v6, v0, :cond_2

    .line 111
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    if-ne v1, v7, :cond_0

    if-ge v0, v8, :cond_0

    .line 113
    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 117
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 118
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;

    .line 119
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    return-object v2
.end method

.method public static fH(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation

    .line 127
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fx(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_career"

    const-string v2, "STUDENT"

    .line 128
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "key_servant_random_notice_flag"

    const/16 v3, 0x3b

    .line 130
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 132
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOP:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOM:I

    if-eq v2, v1, :cond_6

    .line 133
    :cond_0
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    if-eqz v2, :cond_1

    .line 134
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 136
    :cond_1
    sput-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOP:Ljava/lang/String;

    .line 137
    sput v1, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOM:I

    const/4 v2, -0x1

    .line 139
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x7535cd44

    if-eq v3, v4, :cond_4

    const v4, -0x4535f1e5

    if-eq v3, v4, :cond_3

    const v4, 0x26ec63

    if-eq v3, v4, :cond_2

    goto :goto_0

    :cond_2
    const-string v3, "SOHO"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v2, 0x2

    goto :goto_0

    :cond_3
    const-string v3, "STUDENT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v2, 0x0

    goto :goto_0

    :cond_4
    const-string v3, "OFFICE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v2, 0x1

    :cond_5
    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 148
    sget v2, Ldef/ben$a;->timepiece_freelancer:I

    goto :goto_1

    .line 144
    :pswitch_0
    sget v2, Ldef/ben$a;->timepiece_work:I

    goto :goto_1

    .line 141
    :pswitch_1
    sget v2, Ldef/ben$a;->timepiece_homework:I

    .line 151
    :goto_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {p0, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->C(Landroid/content/Context;I)Ljava/util/List;

    move-result-object p0

    invoke-direct {v3, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 152
    invoke-static {v3, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->l(Ljava/util/List;I)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    const-string p0, "TimeCodeFinder"

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getTimePieces time pieces changed, career="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", flag=0b"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    invoke-static {v1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", tbPieces.size="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    :cond_6
    sget-object p0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOO:Ljava/util/List;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static fI(Landroid/content/Context;)Z
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 176
    invoke-static {p0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fx(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_birthday"

    const-string v1, "yyyy\u5e74MM\u6708dd\u65e5"

    .line 177
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 178
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "yyyy\u5e74MM\u6708dd\u65e5"

    .line 181
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->ac(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 185
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asD()V

    .line 186
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/utils/d;->cOR:Ljava/util/Calendar;

    const/4 v2, 0x2

    .line 187
    invoke-virtual {p0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x5

    .line 188
    invoke-virtual {p0, v4}, Ljava/util/Calendar;->get(I)I

    move-result p0

    .line 189
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    .line 190
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    if-ne v3, v2, :cond_2

    if-ne p0, v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static l(Ljava/util/List;I)Ljava/util/List;
    .locals 4
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;",
            ">;"
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 198
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_2

    .line 200
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "random_work"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 201
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "random_homework"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 202
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    and-int/lit8 v2, p1, 0x2

    if-eqz v2, :cond_4

    .line 205
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "schedule"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 206
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "random_ask"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 207
    :cond_3
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    and-int/lit8 v2, p1, 0x8

    if-eqz v2, :cond_6

    .line 210
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ban_update"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 211
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "random_cute"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 212
    :cond_5
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    and-int/lit8 v2, p1, 0x10

    if-eqz v2, :cond_7

    .line 215
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "birthday_friend"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 216
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    and-int/lit8 v2, p1, 0x20

    if-eqz v2, :cond_0

    .line 218
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "outdoor"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 219
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "buy"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 220
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_library/beans/TimeBean;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "eat"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 221
    :cond_8
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    return-object v0
.end method

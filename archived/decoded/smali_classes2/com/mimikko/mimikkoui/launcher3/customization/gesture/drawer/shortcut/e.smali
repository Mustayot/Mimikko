.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;
.super Ljava/lang/Object;
.source "ShortcutMenuUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ShortcutMenuUtils"

.field public static final bWq:I = 0x4

.field public static final cpe:I = 0x10

.field private static final cqA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

.field private static final cqt:Ljava/lang/String; = "key_shortcut_menu"

.field private static final cqu:Ljava/lang/String; = "key_shortcut_tip"

.field private static final cqv:Ljava/lang/String; = "today_bangumi,shouer_broadcast,wallpaper,schedule,system_settings,qq,bilibili,wangyi_music,taobao,weibo,weixin,b612,tieba,qq_music"

.field private static final cqw:Ljava/lang/String; = "today_bangumi"

.field private static final cqx:[I

.field private static final cqy:I = 0x1

.field private static final cqz:I = 0x2


# instance fields
.field private cqB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation
.end field

.field private cqC:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

.field private cqD:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7

    .line 46
    new-array v0, v0, [I

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_sunday:I

    const/4 v2, 0x0

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_monday:I

    const/4 v2, 0x1

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_tuesday:I

    const/4 v2, 0x2

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_wednesday:I

    const/4 v2, 0x3

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_thursday:I

    const/4 v2, 0x4

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_friday:I

    const/4 v2, 0x5

    aput v1, v0, v2

    sget v1, Lcom/android/launcher3/ba$h;->ic_shortcut_today_bangumi_saturday:I

    const/4 v2, 0x6

    aput v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqx:[I

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aC(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;)Z"
        }
    .end annotation

    .line 185
    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->aD(Ljava/util/List;)I

    move-result p0

    const/16 v0, 0x10

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static aD(Ljava/util/List;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;)I"
        }
    .end annotation

    .line 197
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 198
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->alj()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    .line 201
    :cond_0
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v5

    add-int/2addr v5, v2

    if-ge v5, v4, :cond_1

    .line 202
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_1

    .line 203
    :cond_1
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v5

    add-int/2addr v2, v5

    if-ne v2, v4, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 207
    :cond_2
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getSpan()I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v1, v2

    return v1
.end method

.method static alm()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;
    .locals 1

    .line 66
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqA:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;

    return-object v0
.end method

.method private en(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 73
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_shortcut_menu"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 74
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "today_bangumi,shouer_broadcast,wallpaper,schedule,system_settings,qq,bilibili,wangyi_music,taobao,weibo,weixin,b612,tieba,qq_music"

    :cond_0
    return-object p1
.end method

.method private eq(Landroid/content/Context;)V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqB:Ljava/util/List;

    if-nez v0, :cond_0

    .line 140
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->er(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 141
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqB:Ljava/util/List;

    :cond_0
    return-void
.end method

.method private er(Landroid/content/Context;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation

    const-string v0, "parseAllShortcutMenuItems"

    .line 146
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$t;->shortcut_menu_entities:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_4

    .line 149
    :try_start_1
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    .line 151
    :goto_0
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    .line 152
    :try_start_2
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-le v5, v3, :cond_4

    goto :goto_1

    :catchall_0
    move-exception v0

    const/4 v3, 0x0

    move-object/from16 v4, p0

    goto/16 :goto_5

    :cond_0
    :goto_1
    const/4 v5, 0x1

    if-eq v4, v5, :cond_4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_3

    :try_start_3
    const-string v4, "ShortcutMenuItem"

    .line 153
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 155
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v4

    sget-object v7, Lcom/android/launcher3/ba$s;->ShortcutMenuItem:[I

    move-object/from16 v8, p1

    invoke-virtual {v8, v4, v7}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 156
    sget v7, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_id:I

    invoke-virtual {v4, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 157
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_itemName:I

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 158
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_bgColor:I

    const/4 v10, -0x1

    invoke-virtual {v4, v9, v10}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v13

    .line 159
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_pkgName:I

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 160
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_clsName:I

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 161
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_path:I

    invoke-virtual {v4, v9}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 162
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_iconResId:I

    const/4 v10, 0x0

    invoke-virtual {v4, v9, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v12

    .line 163
    sget v9, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_span:I

    invoke-virtual {v4, v9, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v9

    .line 164
    sget v2, Lcom/android/launcher3/ba$s;->ShortcutMenuItem_sm_isBgWhite:I

    invoke-virtual {v4, v2, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v18

    .line 165
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move v10, v9

    move-object v9, v2

    move/from16 v19, v10

    move-object v10, v7

    move/from16 v17, v19

    invoke-direct/range {v9 .. v18}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    move/from16 v9, v19

    if-ne v9, v5, :cond_1

    goto :goto_2

    :cond_1
    const/4 v5, 0x2

    .line 168
    :goto_2
    invoke-virtual {v2, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->lG(I)V

    .line 169
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    const-string v4, "today_bangumi"

    .line 171
    invoke-static {v7, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v4, :cond_2

    move-object/from16 v4, p0

    .line 172
    :try_start_4
    iput-object v2, v4, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqD:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_4

    :cond_2
    move-object/from16 v4, p0

    goto/16 :goto_0

    :cond_3
    move-object/from16 v4, p0

    move-object/from16 v8, p1

    goto/16 :goto_0

    :cond_4
    move-object/from16 v4, p0

    if-eqz v1, :cond_5

    .line 176
    :try_start_5
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_3

    :cond_5
    const-string v1, "parseAllShortcutMenuItems"

    .line 179
    invoke-static {v1}, Ldef/bhr;->end(Ljava/lang/String;)V

    const-string v1, "ShortcutMenuUtils"

    .line 180
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " parseAllShortcutMenuItems all shortcutMenu size = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catchall_2
    move-exception v0

    move-object/from16 v4, p0

    :goto_3
    move-object v2, v0

    const/4 v3, 0x0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object/from16 v4, p0

    :goto_4
    move-object v2, v0

    .line 148
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v0

    move-object v3, v2

    :goto_5
    move-object v2, v0

    :goto_6
    if-eqz v1, :cond_7

    if-eqz v3, :cond_6

    .line 176
    :try_start_7
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_7

    :catch_2
    move-exception v0

    move-object v1, v0

    :try_start_8
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    :cond_6
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_7
    :goto_7
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_8 .. :try_end_8} :catch_3

    :catch_3
    move-exception v0

    goto :goto_8

    :catch_4
    move-exception v0

    move-object/from16 v4, p0

    .line 177
    :goto_8
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private eu(Landroid/content/Context;)I
    .locals 2

    .line 246
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_shortcut_tip"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private g(Ljava/util/List;Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;"
        }
    .end annotation

    .line 103
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 104
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public e(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation

    .line 132
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eq(Landroid/content/Context;)V

    .line 133
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqB:Ljava/util/List;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 134
    invoke-interface {p1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method public eo(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
            ">;"
        }
    .end annotation

    .line 87
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eq(Landroid/content/Context;)V

    .line 88
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->et(Landroid/content/Context;)Z

    .line 89
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->en(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->gx(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 92
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 93
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqB:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->g(Ljava/util/List;Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 95
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public ep(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqC:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;-><init>()V

    .line 115
    sget v1, Lcom/android/launcher3/ba$h;->ic_add_white_20dp:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->setIconResId(I)V

    .line 116
    sget v1, Lcom/android/launcher3/ba$f;->shortcut_menu_add_item_color:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->setBgColor(I)V

    const/4 p1, 0x3

    .line 117
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->lG(I)V

    const/4 p1, 0x1

    .line 118
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->lF(I)V

    .line 119
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqC:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    .line 121
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqC:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    return-object p1
.end method

.method public es(Landroid/content/Context;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;
    .locals 0

    .line 224
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eq(Landroid/content/Context;)V

    .line 225
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqD:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    return-object p1
.end method

.method public et(Landroid/content/Context;)Z
    .locals 3

    .line 234
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eq(Landroid/content/Context;)V

    .line 235
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    .line 236
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqx:[I

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    aget p1, v0, p1

    .line 237
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->cqD:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    if-eqz v0, :cond_0

    .line 238
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getIconResId()I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 239
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->setIconResId(I)V

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public ev(Landroid/content/Context;)Z
    .locals 1

    .line 250
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eu(Landroid/content/Context;)I

    move-result p1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ew(Landroid/content/Context;)Z
    .locals 0

    .line 254
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eu(Landroid/content/Context;)I

    move-result p1

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public ex(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    .line 265
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->y(Landroid/content/Context;I)V

    return-void
.end method

.method public ey(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x2

    .line 269
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->y(Landroid/content/Context;I)V

    return-void
.end method

.method public ez(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "settings_key_quick_menu_show_label"

    const/4 v1, 0x1

    .line 273
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public f(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 216
    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->aA(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    .line 217
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->en(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 218
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_shortcut_menu"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "ShortcutMenuUtils"

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPrefsShortcutIds: ids="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public y(Landroid/content/Context;I)V
    .locals 2

    .line 258
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e;->eu(Landroid/content/Context;)I

    move-result v0

    .line 259
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "key_shortcut_tip"

    or-int/2addr p2, v0

    .line 260
    invoke-interface {p1, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 261
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

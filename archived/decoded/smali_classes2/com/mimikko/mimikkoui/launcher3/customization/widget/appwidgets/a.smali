.class public Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;
.super Ljava/lang/Object;
.source "MimikkoSpecAppWidgetManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoSpecAppWidgetMan"

.field private static volatile cso:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;


# instance fields
.field private final csp:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/ComponentName;",
            "Ldef/ayy;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private final xp:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/content/ComponentName;",
            "Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->xp:Ljava/util/HashMap;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->csp:Ljava/util/Map;

    return-void
.end method

.method private a(Ldef/ayy;)Lcom/android/launcher3/i;
    .locals 1

    .line 94
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;Ldef/ayy;)V

    return-object v0
.end method

.method private synthetic a(Lcom/android/launcher3/y;Ljava/util/Map$Entry;)V
    .locals 3

    .line 67
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ayy;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->a(Ldef/ayy;)Lcom/android/launcher3/i;

    move-result-object v0

    .line 68
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;-><init>(Landroid/content/Context;Lcom/android/launcher3/i;)V

    .line 70
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ayy;

    iget-boolean v2, v2, Ldef/ayy;->csL:Z

    if-eqz v2, :cond_0

    iget p1, p1, Lcom/android/launcher3/y;->numColumns:I

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/android/launcher3/i;->hT()I

    move-result p1

    :goto_0
    iput p1, v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;->spanX:I

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->xp:Ljava/util/HashMap;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static alW()Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;
    .locals 2

    .line 45
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->cso:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    if-nez v0, :cond_1

    .line 46
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    monitor-enter v0

    .line 47
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->cso:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    if-nez v1, :cond_0

    .line 48
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;-><init>()V

    sput-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->cso:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    .line 50
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 52
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->cso:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;

    return-object v0
.end method

.method public static synthetic lambda$nG53dIt3ldHVPcedhxmBLcV5tV8(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;Lcom/android/launcher3/y;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->a(Lcom/android/launcher3/y;Ljava/util/Map$Entry;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/ComponentName;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->xp:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    new-instance p2, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher"

    invoke-direct {p2, p1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_0
    return-object p2
.end method

.method public c(Landroid/content/ComponentName;)Z
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->csp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayy;

    if-eqz p1, :cond_0

    .line 84
    iget-boolean p1, p1, Ldef/ayy;->csL:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public d(Landroid/content/ComponentName;)I
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->csp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ayy;

    if-eqz p1, :cond_0

    .line 89
    iget p1, p1, Ldef/ayy;->flag:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final eB(Landroid/content/Context;)Ljava/util/Map;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Landroid/content/ComponentName;",
            "Ldef/ayy;",
            ">;"
        }
    .end annotation

    const-string v0, "parseWidgetMetaData"

    .line 158
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 159
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 160
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$t;->mimikko_plugins_metas:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    .line 161
    :try_start_1
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    .line 163
    :cond_0
    :goto_0
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1

    .line 164
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-le v5, v3, :cond_2

    :cond_1
    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v6, 0x2

    if-ne v4, v6, :cond_0

    const-string v4, "MimikkoAppWidget"

    .line 165
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 167
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v4

    sget-object v6, Lcom/android/launcher3/ba$s;->MimikkoAppWidget:[I

    invoke-virtual {p1, v4, v6}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 168
    new-instance v6, Ldef/ayy;

    invoke-direct {v6}, Ldef/ayy;-><init>()V

    .line 169
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_pkg:I

    invoke-virtual {v4, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 170
    sget v8, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_cls:I

    invoke-virtual {v4, v8}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 171
    new-instance v9, Landroid/content/ComponentName;

    invoke-static {v7}, Ldef/bhe;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v8}, Ldef/bhe;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v9, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v9, v6, Ldef/ayy;->csJ:Landroid/content/ComponentName;

    .line 172
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_fullSpanX:I

    const/4 v8, 0x0

    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v7

    iput-boolean v7, v6, Ldef/ayy;->csL:Z

    .line 173
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_label:I

    invoke-virtual {v4, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Ldef/ayy;->label:Ljava/lang/String;

    .line 174
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_iconRes:I

    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v6, Ldef/ayy;->iconResId:I

    .line 175
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_previewRes:I

    invoke-virtual {v4, v7, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v6, Ldef/ayy;->csK:I

    .line 176
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_minSpanX:I

    invoke-virtual {v4, v7, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    iput v7, v6, Ldef/ayy;->zf:I

    .line 177
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_minSpanY:I

    invoke-virtual {v4, v7, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    iput v7, v6, Ldef/ayy;->zg:I

    .line 178
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_spanX:I

    invoke-virtual {v4, v7, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    iput v7, v6, Ldef/ayy;->spanX:I

    .line 179
    sget v7, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_spanY:I

    invoke-virtual {v4, v7, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v6, Ldef/ayy;->spanY:I

    .line 180
    sget v5, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_resizeMode:I

    invoke-virtual {v4, v5, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v6, Ldef/ayy;->resizeMode:I

    .line 181
    sget v5, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_widgetType:I

    invoke-virtual {v4, v5, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v6, Ldef/ayy;->csM:I

    .line 182
    sget v5, Lcom/android/launcher3/ba$s;->MimikkoAppWidget_mw_flag:I

    invoke-virtual {v4, v5, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, v6, Ldef/ayy;->flag:I

    .line 183
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V

    .line 184
    iget-object v4, v6, Ldef/ayy;->csJ:Landroid/content/ComponentName;

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 187
    :try_start_2
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_3
    const-string p1, "parseWidgetMetaData"

    .line 190
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    const-string p1, "MimikkoSpecAppWidgetMan"

    .line 191
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseWidgetMetaData: metaData="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 160
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v1, :cond_5

    if-eqz v2, :cond_4

    .line 187
    :try_start_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :catch_1
    move-exception v0

    :try_start_5
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_5
    :goto_2
    throw p1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    move-exception p1

    .line 188
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public g(Landroid/content/ComponentName;Landroid/os/UserHandle;)Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;
    .locals 0

    .line 76
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->xp:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 77
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->xp:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecLauncherAppWidgetProviderInfo;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->mContext:Landroid/content/Context;

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->mContext:Landroid/content/Context;

    .line 62
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->eB(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p1

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->csp:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 65
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;->csp:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 66
    invoke-static {p1}, Ldef/ib;->i(Ljava/util/Map;)Ldef/ib;

    move-result-object p1

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$a$nG53dIt3ldHVPcedhxmBLcV5tV8;

    invoke-direct {v1, p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$a$nG53dIt3ldHVPcedhxmBLcV5tV8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/a;Lcom/android/launcher3/y;)V

    invoke-virtual {p1, v1}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method

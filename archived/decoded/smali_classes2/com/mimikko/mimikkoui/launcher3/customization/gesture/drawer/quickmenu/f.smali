.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;
.super Ljava/lang/Object;
.source "QuickMenuUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuUtils"

.field public static final cpa:Ljava/lang/String; = "key_quick_menu"

.field private static final cpb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

.field public static final cpc:Ljava/lang/String; = "wallpaper,schedule,yunyinyue,bilibili,qq,settings"


# instance fields
.field private cpd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static akI()Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;
    .locals 1

    .line 38
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpb:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;

    return-object v0
.end method

.method private ej(Landroid/content/Context;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpd:Ljava/util/List;

    if-nez v0, :cond_0

    .line 51
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->el(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 52
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpd:Ljava/util/List;

    :cond_0
    return-void
.end method

.method private el(Landroid/content/Context;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation

    const-string v0, "produceQuickMenu"

    .line 107
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 109
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/launcher3/ba$t;->quick_menu_entries:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v2, 0x0

    .line 110
    :try_start_1
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    .line 112
    :cond_0
    :goto_0
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1

    .line 113
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-le v5, v3, :cond_2

    :cond_1
    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    const-string v4, "QuickMenuItem"

    .line 114
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 116
    invoke-static {v1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v4

    sget-object v5, Lcom/android/launcher3/ba$s;->QuickMenuItem:[I

    invoke-virtual {p1, v4, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 117
    new-instance v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    invoke-direct {v5}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;-><init>()V

    .line 118
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_id:I

    invoke-virtual {v4, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->id:Ljava/lang/String;

    .line 119
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_itemName:I

    invoke-virtual {v4, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->label:Ljava/lang/String;

    .line 120
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_pkgName:I

    invoke-virtual {v4, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->packageName:Ljava/lang/String;

    .line 121
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_clsName:I

    invoke-virtual {v4, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->className:Ljava/lang/String;

    .line 122
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_path:I

    invoke-virtual {v4, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->path:Ljava/lang/String;

    .line 123
    sget v6, Lcom/android/launcher3/ba$s;->QuickMenuItem_qm_iconResId:I

    const/4 v7, -0x1

    invoke-virtual {v4, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v5, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->iconResId:I

    .line 124
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    invoke-virtual {v4}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 128
    :try_start_2
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_2

    :cond_3
    const-string p1, "produceQuickMenu"

    .line 131
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, p1

    .line 109
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz v1, :cond_5

    if-eqz v2, :cond_4

    .line 128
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

    .line 129
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private f(Ljava/util/List;Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;"
        }
    .end annotation

    .line 93
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    .line 94
    iget-object v1, v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->id:Ljava/lang/String;

    invoke-static {v1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public c(Landroid/content/Context;Ljava/util/List;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "QuickMenuUtils"

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setQuickMenuIds: ids="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 44
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_quick_menu"

    .line 45
    invoke-static {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->aA(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 46
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public d(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation

    .line 86
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->ej(Landroid/content/Context;)V

    .line 87
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpd:Ljava/util/List;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 88
    invoke-interface {p1, p2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    return-object p1
.end method

.method public ek(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->ej(Landroid/content/Context;)V

    .line 63
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_quick_menu"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "wallpaper,schedule,yunyinyue,bilibili,qq,settings"

    .line 67
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/menubase/a;->gx(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 69
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 70
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->cpd:Ljava/util/List;

    invoke-direct {p0, v2, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f;->f(Ljava/util/List;Ljava/lang/String;)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 72
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

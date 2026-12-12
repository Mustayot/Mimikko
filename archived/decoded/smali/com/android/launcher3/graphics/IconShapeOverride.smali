.class public Lcom/android/launcher3/graphics/IconShapeOverride;
.super Ljava/lang/Object;
.source "IconShapeOverride.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x1a
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/graphics/IconShapeOverride$OverrideApplyHandler;,
        Lcom/android/launcher3/graphics/IconShapeOverride$PreferenceChangeHandler;,
        Lcom/android/launcher3/graphics/IconShapeOverride$ResourcesOverride;
    }
.end annotation


# static fields
.field public static final KEY_PREFERENCE:Ljava/lang/String; = "pref_override_icon_shape"

.field private static final PROCESS_KILL_DELAY_MS:J = 0x3e8L

.field private static final RESTART_REQUEST_CODE:I = 0x2a

.field private static final TAG:Ljava/lang/String; = "IconShapeOverride"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/android/launcher3/graphics/IconShapeOverride;->getAppliedValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static apply(Landroid/content/Context;)V
    .locals 4

    .line 85
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-static {p0}, Lcom/android/launcher3/graphics/IconShapeOverride;->getAppliedValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 89
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 92
    :cond_1
    invoke-static {p0}, Lcom/android/launcher3/graphics/IconShapeOverride;->isSupported(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    .line 98
    :cond_2
    :try_start_0
    new-instance v1, Lcom/android/launcher3/graphics/IconShapeOverride$ResourcesOverride;

    .line 99
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/android/launcher3/graphics/IconShapeOverride;->getConfigResId()I

    move-result v3

    invoke-direct {v1, v2, v3, v0}, Lcom/android/launcher3/graphics/IconShapeOverride$ResourcesOverride;-><init>(Landroid/content/res/Resources;ILjava/lang/String;)V

    .line 100
    invoke-static {}, Lcom/android/launcher3/graphics/IconShapeOverride;->getSystemResField()Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "IconShapeOverride"

    const-string v2, "Unable to override icon shape"

    .line 102
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    invoke-static {p0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pref_override_icon_shape"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    return-void
.end method

.method private static getAppliedValue(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 119
    invoke-static {p0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pref_override_icon_shape"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getConfigResId()I
    .locals 4

    .line 115
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "config_icon_mask"

    const-string v2, "string"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static getSystemResField()Ljava/lang/reflect/Field;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    const-class v0, Landroid/content/res/Resources;

    const-string v1, "mSystem"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    return-object v0
.end method

.method public static handlePreferenceUi(Landroid/preference/ListPreference;)V
    .locals 3

    .line 123
    invoke-virtual {p0}, Landroid/preference/ListPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 124
    invoke-static {v0}, Lcom/android/launcher3/graphics/IconShapeOverride;->getAppliedValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 125
    new-instance v1, Lcom/android/launcher3/graphics/IconShapeOverride$PreferenceChangeHandler;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/android/launcher3/graphics/IconShapeOverride$PreferenceChangeHandler;-><init>(Landroid/content/Context;Lcom/android/launcher3/graphics/IconShapeOverride$1;)V

    invoke-virtual {p0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method

.method public static isSupported(Landroid/content/Context;)Z
    .locals 3

    .line 62
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 66
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "development_settings_enabled"

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    return v1

    .line 72
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/android/launcher3/graphics/IconShapeOverride;->getSystemResField()Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eq p0, v2, :cond_2

    return v1

    .line 81
    :cond_2
    invoke-static {}, Lcom/android/launcher3/graphics/IconShapeOverride;->getConfigResId()I

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0

    :catch_0
    return v1
.end method

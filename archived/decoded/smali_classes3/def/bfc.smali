.class public final Ldef/bfc;
.super Ljava/lang/Object;
.source "ThemeUpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfc$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ThemeUpdateManager"

.field public static final cQQ:Ljava/lang/String; = "sp_key_icon_strategy_version"

.field public static final cQR:I = 0x1

.field private static cQS:Ldef/bfc;


# instance fields
.field private cQT:Z

.field mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/bfc$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ldef/bfc;

    invoke-direct {v0}, Ldef/bfc;-><init>()V

    sput-object v0, Ldef/bfc;->cQS:Ldef/bfc;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    return-void
.end method

.method public static atp()Ldef/bfc;
    .locals 1

    .line 40
    sget-object v0, Ldef/bfc;->cQS:Ldef/bfc;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/bfc$a;)V
    .locals 1

    .line 44
    iget-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 45
    iget-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public amR()V
    .locals 2

    .line 54
    iget-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 55
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bfc$a;

    .line 56
    invoke-interface {v1}, Ldef/bfc$a;->amB()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public atq()V
    .locals 2

    .line 61
    iget-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 62
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bfc$a;

    .line 63
    invoke-interface {v1}, Ldef/bfc$a;->amC()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public atr()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Ldef/bfc;->cQT:Z

    return v0
.end method

.method public b(Ldef/bfc$a;)V
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/bfc;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public c(Landroid/content/Context;Ldef/bfa;)Ldef/bfa;
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    if-nez p2, :cond_0

    .line 76
    new-instance p2, Ldef/bfa;

    invoke-direct {p2}, Ldef/bfa;-><init>()V

    .line 78
    :cond_0
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "sp_key_theme_type"

    const/4 v1, 0x0

    .line 79
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p2, Ldef/bfa;->themeType:I

    const-string v0, "sp_key_theme_name"

    const-string v2, ""

    .line 80
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Ldef/bfa;->name:Ljava/lang/String;

    const-string v0, "sp_key_theme_package_name"

    const-string v2, ""

    .line 81
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Ldef/bfa;->packageName:Ljava/lang/String;

    const-string v0, "sp_key_theme_file_path"

    const-string v2, ""

    .line 82
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Ldef/bfa;->filePath:Ljava/lang/String;

    const-string v0, "sp_key_theme_version_code"

    .line 83
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p2, Ldef/bfa;->versionCode:I

    return-object p2
.end method

.method public d(Landroid/content/Context;Ldef/bfa;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bfa;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 93
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 94
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_theme_type"

    iget v1, p2, Ldef/bfa;->themeType:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_theme_name"

    iget-object v1, p2, Ldef/bfa;->name:Ljava/lang/String;

    .line 95
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_theme_package_name"

    iget-object v1, p2, Ldef/bfa;->packageName:Ljava/lang/String;

    .line 96
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_theme_file_path"

    iget-object v1, p2, Ldef/bfa;->filePath:Ljava/lang/String;

    .line 97
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_theme_version_code"

    iget p2, p2, Ldef/bfa;->versionCode:I

    .line 98
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public eE(Z)V
    .locals 0

    .line 111
    iput-boolean p1, p0, Ldef/bfc;->cQT:Z

    return-void
.end method

.method public fO(Landroid/content/Context;)Z
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 102
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "sp_key_icon_strategy_version"

    const/4 v1, 0x0

    .line 103
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-eq v2, v0, :cond_0

    .line 104
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_icon_strategy_version"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    :cond_0
    return v1
.end method

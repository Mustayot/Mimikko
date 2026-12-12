.class public Ldef/bfm;
.super Ljava/lang/Object;
.source "ThemeImpl.java"

# interfaces
.implements Ldef/beu;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bfm$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ThemeImpl"


# instance fields
.field cRG:Ldef/bew;

.field cRH:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cRI:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    const/4 v0, -0x1

    .line 36
    iput v0, p0, Ldef/bfm;->cRI:I

    return-void
.end method

.method private F(Landroid/content/Context;I)V
    .locals 1

    .line 68
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 69
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_calendar_day_of_month"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/content/ComponentName;IILdef/bfm$a;)Landroid/graphics/Bitmap;
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Ldef/bfm$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 95
    iget-object v0, p0, Ldef/bfm;->cRG:Ldef/bew;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 101
    :cond_0
    invoke-static {}, Ldef/bfd;->getDayOfMonth()I

    move-result v0

    .line 102
    iget-object v2, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {v2, p2, v0}, Ldef/bew;->a(Landroid/content/ComponentName;I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1

    if-eqz p2, :cond_1

    .line 104
    iput v0, p0, Ldef/bfm;->cRI:I

    .line 105
    invoke-direct {p0, p1, v0}, Ldef/bfm;->F(Landroid/content/Context;I)V

    .line 106
    iget-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 107
    iget-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 108
    iget-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-direct {p0, p1, v0}, Ldef/bfm;->a(Landroid/content/Context;Ljava/util/Set;)V

    :cond_1
    const/4 p1, 0x2

    const/4 v0, 0x1

    if-nez v2, :cond_2

    if-eqz p2, :cond_2

    .line 113
    iget-object v2, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {v2, p2}, Ldef/bew;->f(Landroid/content/ComponentName;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x2

    goto :goto_0

    :cond_2
    const/4 v3, 0x1

    :goto_0
    if-nez v2, :cond_4

    const/4 v3, 0x3

    if-eqz p5, :cond_3

    .line 119
    invoke-interface {p5}, Ldef/bfm$a;->obtain()Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_3
    if-eqz v1, :cond_4

    .line 121
    iget-object p5, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {p5, v1, p2}, Ldef/bew;->a(Landroid/graphics/Bitmap;Landroid/content/ComponentName;)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x4

    :cond_4
    const-string p5, "ThemeImpl"

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getThemeIcon  target#size="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-array p1, p1, [I

    const/4 v4, 0x0

    aput p3, p1, v4

    aput p4, p1, v0

    .line 126
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", cn="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", icon#source flag="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-static {p5, p1}, Ldef/bfn;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-lez p3, :cond_6

    if-lez p4, :cond_6

    if-eqz v2, :cond_6

    .line 129
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-ne p1, p3, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    if-eq p1, p4, :cond_6

    .line 130
    :cond_5
    invoke-static {v2, p3, p4}, Ldef/bfd;->a(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 131
    invoke-static {v2}, Ldef/bfd;->F(Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_6
    move-object p1, v2

    :goto_1
    return-object p1
.end method

.method private synthetic a(Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-nez p1, :cond_1

    if-eqz p2, :cond_1

    .line 143
    invoke-direct {p0, p3, p2}, Ldef/bfm;->b(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 145
    invoke-direct {p0, p3, p2}, Ldef/bfm;->c(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    .line 148
    invoke-static {v0}, Ldef/bfd;->v(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private static synthetic a(Ldef/bet;I)Landroid/graphics/Bitmap;
    .locals 0
    .param p0    # Ldef/bet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 164
    invoke-interface {p0, p1}, Ldef/bet;->getBadgedIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 165
    invoke-static {p0}, Ldef/bfd;->v(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    const-string v0, "activity"

    .line 220
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 221
    invoke-virtual {p1}, Landroid/app/ActivityManager;->getLauncherLargeIconDensity()I

    move-result p1

    .line 223
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xf

    if-lt v0, v1, :cond_0

    .line 224
    invoke-virtual {p2, p3, p1}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_0

    .line 226
    :cond_0
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "ThemeImpl"

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFullResIcon iconId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bfn;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private a(Landroid/content/Context;Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 78
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 79
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "sp_key_calendar_pkgs"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private b(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 5

    .line 238
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 244
    :try_start_0
    invoke-virtual {v0, p2, v2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 245
    :try_start_1
    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p2, v1

    :goto_0
    const-string v2, "ThemeImpl"

    .line 247
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getFullResIcon "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bfn;->e(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 251
    invoke-virtual {p2}, Landroid/content/pm/ActivityInfo;->getIconResource()I

    move-result p2

    if-eqz p2, :cond_1

    .line 253
    invoke-direct {p0, p1, v0, p2}, Ldef/bfm;->a(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v1
.end method

.method private c(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 260
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 262
    :try_start_0
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    .line 263
    invoke-virtual {p2, p1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string p2, "ThemeImpl"

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFullResIconByApplicationInfo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bfn;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private fS(Landroid/content/Context;)I
    .locals 2

    .line 73
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "sp_key_calendar_day_of_month"

    const/4 v1, -0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private fT(Landroid/content/Context;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 83
    invoke-static {p1}, Ldef/bfd;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "sp_key_calendar_pkgs"

    const/4 v1, 0x0

    .line 84
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$8oFfloFQYT4zwt9gZtz7AkvIhEA(Ldef/bet;I)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Ldef/bfm;->a(Ldef/bet;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ZzaKw1iJVA5mQacYilUTLN4DzwM(Ldef/bfm;Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/bfm;->a(Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public D(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 183
    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {p1, p2}, Ldef/bew;->nG(I)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public E(Landroid/content/Context;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    return-void
.end method

.method public a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 140
    new-instance v5, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;

    invoke-direct {v5, p0, p3, p2, p1}, Ldef/-$$Lambda$bfm$ZzaKw1iJVA5mQacYilUTLN4DzwM;-><init>(Ldef/bfm;Landroid/graphics/Bitmap;Landroid/content/ComponentName;Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v5}, Ldef/bfm;->a(Landroid/content/Context;Landroid/content/ComponentName;IILdef/bfm$a;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/ComponentName;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 157
    invoke-static {p3}, Ldef/bfd;->v(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/bfm;->a(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ldef/bet;III)Landroid/graphics/Bitmap;
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 162
    invoke-interface {p2}, Ldef/bet;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    .line 163
    new-instance v5, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;

    invoke-direct {v5, p2, p3}, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;-><init>(Ldef/bet;I)V

    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v5}, Ldef/bfm;->a(Landroid/content/Context;Landroid/content/ComponentName;IILdef/bfm$a;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/content/Context;Ldef/bfa;)Z
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bfa;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "ThemeImpl"

    const-string v1, "notifyThemeChanged: "

    .line 40
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    iget v0, p2, Ldef/bfa;->themeType:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 48
    new-instance v0, Ldef/bfk;

    invoke-direct {v0}, Ldef/bfk;-><init>()V

    goto :goto_0

    .line 45
    :cond_0
    new-instance v0, Ldef/bfj;

    invoke-direct {v0}, Ldef/bfj;-><init>()V

    .line 50
    :goto_0
    invoke-interface {v0, p1, p2}, Ldef/bew;->a(Landroid/content/Context;Ldef/bfa;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string p1, "ThemeImpl"

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyThemeChanged error,  ThemeInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    .line 54
    :cond_1
    iget-object p2, p0, Ldef/bfm;->cRG:Ldef/bew;

    if-eqz p2, :cond_2

    .line 55
    iget-object p2, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {p2}, Ldef/bew;->onDestroy()V

    .line 57
    :cond_2
    iput-object v0, p0, Ldef/bfm;->cRG:Ldef/bew;

    .line 58
    invoke-direct {p0, p1}, Ldef/bfm;->fS(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Ldef/bfm;->cRI:I

    .line 59
    iget-object p2, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->clear()V

    .line 60
    invoke-direct {p0, p1}, Ldef/bfm;->fT(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 62
    iget-object p2, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public fL(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 172
    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    .line 173
    invoke-static {}, Ldef/bfd;->getDayOfMonth()I

    move-result v0

    invoke-interface {p1, v0}, Ldef/bew;->nH(I)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public fM(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 178
    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {p1}, Ldef/bew;->atn()Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public fN(Landroid/content/Context;)Ljava/util/Set;
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 193
    iget-object v0, p0, Ldef/bfm;->cRG:Ldef/bew;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Ldef/bfm;->cRG:Ldef/bew;

    invoke-interface {v0}, Ldef/bew;->atl()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    .line 194
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    invoke-static {}, Ldef/bfd;->getDayOfMonth()I

    move-result v0

    .line 198
    iget v2, p0, Ldef/bfm;->cRI:I

    if-ne v2, v0, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x0

    .line 202
    iget-object v2, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 203
    invoke-static {p1, v3}, Ldef/bfd;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 204
    iget-object v1, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_4

    .line 209
    iget-object v1, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-direct {p0, p1, v1}, Ldef/bfm;->a(Landroid/content/Context;Ljava/util/Set;)V

    .line 211
    :cond_4
    iput v0, p0, Ldef/bfm;->cRI:I

    .line 212
    invoke-direct {p0, p1, v0}, Ldef/bfm;->F(Landroid/content/Context;I)V

    .line 213
    new-instance p1, Ljava/util/HashSet;

    iget-object v0, p0, Ldef/bfm;->cRH:Ljava/util/Set;

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object p1

    :cond_5
    :goto_1
    return-object v1
.end method

.class public abstract Lcom/android/launcher3/compat/f;
.super Ljava/lang/Object;
.source "LauncherActivityInfoCompat.java"

# interfaces
.implements Ldef/bet;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Lcom/android/launcher3/compat/f;
    .locals 1

    .line 34
    new-instance v0, Lcom/android/launcher3/compat/g;

    invoke-direct {v0, p1, p0}, Lcom/android/launcher3/compat/g;-><init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;)V

    return-object v0
.end method


# virtual methods
.method public abstract getApplicationInfo()Landroid/content/pm/ApplicationInfo;
.end method

.method public abstract getBadgedIcon(I)Landroid/graphics/drawable/Drawable;
.end method

.method public abstract getComponentName()Landroid/content/ComponentName;
.end method

.method public abstract getFirstInstallTime()J
.end method

.method public abstract getIcon(I)Landroid/graphics/drawable/Drawable;
.end method

.method public abstract getLabel()Ljava/lang/CharSequence;
.end method

.method public abstract oL()Lcom/android/launcher3/compat/r;
.end method

.method public abstract oM()Landroid/content/pm/LauncherActivityInfo;
.end method

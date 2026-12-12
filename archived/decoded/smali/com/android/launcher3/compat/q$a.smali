.class Lcom/android/launcher3/compat/q$a;
.super Lcom/android/launcher3/compat/q;
.source "ShortcutConfigActivityInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private final SN:Landroid/content/pm/ActivityInfo;

.field private final Sp:Landroid/content/pm/PackageManager;


# direct methods
.method public constructor <init>(Landroid/content/pm/ActivityInfo;Landroid/content/pm/PackageManager;)V
    .locals 3

    .line 111
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v2, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/compat/q;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 112
    iput-object p1, p0, Lcom/android/launcher3/compat/q$a;->SN:Landroid/content/pm/ActivityInfo;

    .line 113
    iput-object p2, p0, Lcom/android/launcher3/compat/q$a;->Sp:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/android/launcher3/compat/q$a;->SN:Landroid/content/pm/ActivityInfo;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/t;->a(Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public getLabel()Ljava/lang/CharSequence;
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/android/launcher3/compat/q$a;->SN:Landroid/content/pm/ActivityInfo;

    iget-object v1, p0, Lcom/android/launcher3/compat/q$a;->Sp:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, v1}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

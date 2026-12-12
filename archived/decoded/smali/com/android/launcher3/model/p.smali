.class public Lcom/android/launcher3/model/p;
.super Lcom/android/launcher3/util/b;
.source "WidgetItem.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/b;",
        "Ljava/lang/Comparable<",
        "Lcom/android/launcher3/model/p;",
        ">;"
    }
.end annotation


# static fields
.field private static afe:Landroid/os/UserHandle;

.field private static aff:Ljava/text/Collator;


# instance fields
.field public final afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

.field public final afh:Lcom/android/launcher3/compat/q;

.field public final label:Ljava/lang/String;

.field public final spanX:I

.field public final spanY:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;)V
    .locals 2

    .line 36
    iget-object v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 38
    invoke-virtual {p1, p2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    .line 39
    iput-object p1, p0, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    const/4 p2, 0x0

    .line 40
    iput-object p2, p0, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    .line 42
    iget p2, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    iget v0, p3, Lcom/android/launcher3/y;->numColumns:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/model/p;->spanX:I

    .line 43
    iget p1, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    iget p2, p3, Lcom/android/launcher3/y;->numRows:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/p;->spanY:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/LauncherAppWidgetProviderInfo;Landroid/content/pm/PackageManager;Lcom/android/launcher3/y;Landroid/os/UserHandle;)V
    .locals 1

    .line 50
    iget-object v0, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {p0, v0, p4}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 51
    invoke-virtual {p1, p2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->getLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    .line 52
    iput-object p1, p0, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    const/4 p2, 0x0

    .line 53
    iput-object p2, p0, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    .line 55
    iget p2, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    iget p4, p3, Lcom/android/launcher3/y;->numColumns:I

    invoke-static {p2, p4}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/model/p;->spanX:I

    .line 56
    iget p1, p1, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    iget p2, p3, Lcom/android/launcher3/y;->numRows:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/p;->spanY:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/compat/q;)V
    .locals 2

    .line 60
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 61
    invoke-virtual {p1}, Lcom/android/launcher3/compat/q;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    .line 63
    iput-object p1, p0, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    const/4 p1, 0x1

    .line 64
    iput p1, p0, Lcom/android/launcher3/model/p;->spanY:I

    iput p1, p0, Lcom/android/launcher3/model/p;->spanX:I

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/model/p;)I
    .locals 4

    .line 69
    sget-object v0, Lcom/android/launcher3/model/p;->afe:Landroid/os/UserHandle;

    if-nez v0, :cond_0

    .line 71
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/model/p;->afe:Landroid/os/UserHandle;

    .line 72
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/model/p;->aff:Ljava/text/Collator;

    .line 77
    :cond_0
    sget-object v0, Lcom/android/launcher3/model/p;->afe:Landroid/os/UserHandle;

    iget-object v1, p0, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 78
    sget-object v2, Lcom/android/launcher3/model/p;->afe:Landroid/os/UserHandle;

    iget-object v3, p1, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    invoke-virtual {v2, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v1

    xor-int/2addr v2, v0

    if-eqz v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_0
    return v1

    .line 83
    :cond_2
    sget-object v0, Lcom/android/launcher3/model/p;->aff:Ljava/text/Collator;

    iget-object v1, p0, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/launcher3/model/p;->label:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    return v0

    .line 90
    :cond_3
    iget v0, p0, Lcom/android/launcher3/model/p;->spanX:I

    iget v1, p0, Lcom/android/launcher3/model/p;->spanY:I

    mul-int v0, v0, v1

    .line 91
    iget v1, p1, Lcom/android/launcher3/model/p;->spanX:I

    iget v2, p1, Lcom/android/launcher3/model/p;->spanY:I

    mul-int v1, v1, v2

    if-ne v0, v1, :cond_4

    .line 92
    iget v0, p0, Lcom/android/launcher3/model/p;->spanY:I

    iget p1, p1, Lcom/android/launcher3/model/p;->spanY:I

    .line 93
    invoke-static {v0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    goto :goto_1

    .line 94
    :cond_4
    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    :goto_1
    return p1
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 22
    check-cast p1, Lcom/android/launcher3/model/p;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/p;->a(Lcom/android/launcher3/model/p;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    .line 99
    invoke-super {p0, p1}, Lcom/android/launcher3/util/b;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

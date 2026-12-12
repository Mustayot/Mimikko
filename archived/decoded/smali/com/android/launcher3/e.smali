.class public Lcom/android/launcher3/e;
.super Lcom/android/launcher3/ab;
.source "AppInfo.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;
.implements Ldef/azq;


# static fields
.field public static final po:I = 0x0

.field public static final pp:I = 0x1

.field public static final pq:I = 0x2


# instance fields
.field public componentName:Landroid/content/ComponentName;

.field public intent:Landroid/content/Intent;

.field private pr:Z

.field private ps:Ljava/lang/String;

.field public pt:I

.field public pu:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, Lcom/android/launcher3/ab;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/launcher3/e;->pr:Z

    .line 64
    iput v0, p0, Lcom/android/launcher3/e;->pt:I

    .line 72
    iput v0, p0, Lcom/android/launcher3/e;->ze:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;)V
    .locals 0

    .line 84
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/android/launcher3/compat/s;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result p1

    invoke-direct {p0, p2, p3, p1}, Lcom/android/launcher3/e;-><init>(Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;Z)V
    .locals 2

    .line 87
    invoke-direct {p0}, Lcom/android/launcher3/ab;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/launcher3/e;->pr:Z

    .line 64
    iput v0, p0, Lcom/android/launcher3/e;->pt:I

    .line 88
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    const-wide/16 v0, -0x1

    .line 89
    iput-wide v0, p0, Lcom/android/launcher3/e;->tH:J

    .line 90
    iput-object p2, p0, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    .line 91
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    invoke-static {p2}, Lcom/android/launcher3/util/t;->c(Landroid/content/pm/ApplicationInfo;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 92
    iget p2, p0, Lcom/android/launcher3/e;->pt:I

    or-int/lit8 p2, p2, 0x4

    iput p2, p0, Lcom/android/launcher3/e;->pt:I

    :cond_0
    if-eqz p3, :cond_1

    .line 95
    iget p2, p0, Lcom/android/launcher3/e;->pt:I

    or-int/lit8 p2, p2, 0x8

    iput p2, p0, Lcom/android/launcher3/e;->pt:I

    .line 98
    :cond_1
    invoke-static {p1}, Lcom/android/launcher3/e;->a(Lcom/android/launcher3/compat/f;)Landroid/content/Intent;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    .line 100
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 p2, 0x1

    and-int/2addr p1, p2

    if-nez p1, :cond_2

    const/4 p2, 0x2

    :cond_2
    iput p2, p0, Lcom/android/launcher3/e;->pu:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/e;)V
    .locals 2

    .line 106
    invoke-direct {p0, p1}, Lcom/android/launcher3/ab;-><init>(Lcom/android/launcher3/ab;)V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/launcher3/e;->pr:Z

    .line 64
    iput v0, p0, Lcom/android/launcher3/e;->pt:I

    .line 107
    iget-object v0, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    iput-object v0, p0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    .line 108
    iget-object v0, p1, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    .line 109
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    .line 110
    iget v0, p1, Lcom/android/launcher3/e;->pt:I

    iput v0, p0, Lcom/android/launcher3/e;->pt:I

    .line 111
    iget p1, p1, Lcom/android/launcher3/e;->pu:I

    iput p1, p0, Lcom/android/launcher3/e;->pu:I

    return-void
.end method

.method public static a(Lcom/android/launcher3/compat/f;)Landroid/content/Intent;
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/android/launcher3/compat/f;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-static {p0}, Lcom/android/launcher3/e;->b(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/ComponentName;)Landroid/content/Intent;
    .locals 2

    .line 133
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 134
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 135
    invoke-virtual {v0, p0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const/high16 v0, 0x10200000

    .line 136
    invoke-virtual {p0, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public N(Z)V
    .locals 0

    .line 151
    iput-boolean p1, p0, Lcom/android/launcher3/e;->pr:Z

    return-void
.end method

.method public aw(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    .line 204
    invoke-static {p1, v0}, Ldef/zb;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 205
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/android/launcher3/e;->ps:Ljava/lang/String;

    return-void
.end method

.method protected gH()Ljava/lang/String;
    .locals 2

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lcom/android/launcher3/ab;->gH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " componentName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gI()Lcom/android/launcher3/bb;
    .locals 1

    .line 121
    new-instance v0, Lcom/android/launcher3/bb;

    invoke-direct {v0, p0}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/e;)V

    return-object v0
.end method

.method public gJ()Lcom/android/launcher3/util/b;
    .locals 3

    .line 125
    new-instance v0, Lcom/android/launcher3/util/b;

    iget-object v1, p0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-object v0
.end method

.method public gK()Z
    .locals 1

    .line 141
    iget v0, p0, Lcom/android/launcher3/e;->pt:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public gL()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/android/launcher3/e;->pr:Z

    return v0
.end method

.method public gM()V
    .locals 1

    .line 181
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    return-void
.end method

.method public gN()V
    .locals 0

    return-void
.end method

.method public gO()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/android/launcher3/e;->ps:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/e;->ps:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getComponentName()Landroid/content/ComponentName;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    return-object v0
.end method

.method public getIconBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getId()J
    .locals 2

    .line 166
    iget-wide v0, p0, Lcom/android/launcher3/e;->id:J

    return-wide v0
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    return-object v0
.end method

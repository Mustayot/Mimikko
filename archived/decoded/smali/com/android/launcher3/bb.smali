.class public Lcom/android/launcher3/bb;
.super Lcom/android/launcher3/ab;
.source "ShortcutInfo.java"


# static fields
.field public static final Cg:I = 0x8

.field public static final DEFAULT:I = 0x0

.field public static final IB:I = 0x10

.field public static final IC:I = 0x20

.field public static final Iq:I = 0x1

.field public static final Ir:I = 0x2

.field public static final Is:I = 0x4

.field public static final It:I = 0x10

.field public static final Iu:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final Iw:I = 0x1

.field public static final Ix:I = 0x2

.field public static final Iy:I = 0x4

.field public static final Iz:I = 0x8


# instance fields
.field IE:Ljava/lang/CharSequence;

.field private IG:I

.field public Iv:Landroid/content/Intent$ShortcutIconResource;

.field public intent:Landroid/content/Intent;

.field public pt:I

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 135
    invoke-direct {p0}, Lcom/android/launcher3/ab;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Lcom/android/launcher3/bb;->pt:I

    const/4 v0, 0x1

    .line 136
    iput v0, p0, Lcom/android/launcher3/bb;->ze:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/bb;)V
    .locals 2

    .line 140
    invoke-direct {p0, p1}, Lcom/android/launcher3/ab;-><init>(Lcom/android/launcher3/ab;)V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Lcom/android/launcher3/bb;->pt:I

    .line 141
    iget-object v0, p1, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    iput-object v0, p0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 142
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 143
    iget-object v0, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iput-object v0, p0, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    .line 144
    iget v0, p1, Lcom/android/launcher3/bb;->status:I

    iput v0, p0, Lcom/android/launcher3/bb;->status:I

    .line 145
    iget v0, p1, Lcom/android/launcher3/bb;->IG:I

    iput v0, p0, Lcom/android/launcher3/bb;->IG:I

    .line 146
    iget p1, p1, Lcom/android/launcher3/bb;->pt:I

    iput p1, p0, Lcom/android/launcher3/bb;->pt:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/e;)V
    .locals 2

    .line 151
    invoke-direct {p0, p1}, Lcom/android/launcher3/ab;-><init>(Lcom/android/launcher3/ab;)V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Lcom/android/launcher3/bb;->pt:I

    .line 152
    iget-object v0, p1, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 153
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p1, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    iput-object v0, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 154
    iget p1, p1, Lcom/android/launcher3/e;->pt:I

    iput p1, p0, Lcom/android/launcher3/bb;->pt:I

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    .locals 1
    .annotation build Landroid/annotation/TargetApi;
        value = 0x18
    .end annotation

    .line 161
    invoke-direct {p0}, Lcom/android/launcher3/ab;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Lcom/android/launcher3/bb;->pt:I

    .line 162
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    const/4 v0, 0x6

    .line 163
    iput v0, p0, Lcom/android/launcher3/bb;->ze:I

    .line 164
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/bb;->b(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/util/d;)V
    .locals 3

    .line 169
    invoke-super {p0, p1}, Lcom/android/launcher3/ab;->a(Lcom/android/launcher3/util/d;)V

    const-string v0, "title"

    .line 170
    iget-object v1, p0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->b(Ljava/lang/String;Ljava/lang/CharSequence;)Lcom/android/launcher3/util/d;

    move-result-object v0

    const-string v1, "intent"

    .line 171
    invoke-virtual {p0}, Lcom/android/launcher3/bb;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Landroid/content/Intent;)Lcom/android/launcher3/util/d;

    move-result-object v0

    const-string v1, "restored"

    iget v2, p0, Lcom/android/launcher3/bb;->status:I

    .line 172
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    .line 174
    iget-boolean v0, p0, Lcom/android/launcher3/bb;->zj:Z

    if-nez v0, :cond_0

    .line 175
    iget-object v0, p0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->b(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Lcom/android/launcher3/util/d;

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v0, :cond_1

    const-string v0, "iconPackage"

    .line 178
    iget-object v1, p0, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "iconResource"

    iget-object v1, p0, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iget-object v1, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    .line 179
    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->y(Ljava/lang/String;Ljava/lang/String;)Lcom/android/launcher3/util/d;

    :cond_1
    return-void
.end method

.method public av(I)Z
    .locals 1

    .line 190
    iget v0, p0, Lcom/android/launcher3/bb;->status:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public aw(I)V
    .locals 0

    .line 207
    iput p1, p0, Lcom/android/launcher3/bb;->IG:I

    .line 208
    iget p1, p0, Lcom/android/launcher3/bb;->status:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/android/launcher3/bb;->status:I

    return-void
.end method

.method public b(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    .locals 2

    .line 213
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->sq()Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 215
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-static {p2, v0, v1}, Lcom/android/launcher3/bf;->a(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 217
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getLongLabel()Ljava/lang/CharSequence;

    move-result-object v0

    .line 218
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 219
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v0

    .line 221
    :cond_0
    invoke-static {p2}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p2

    iget-object v1, p0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 222
    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/bb;->xC:Ljava/lang/CharSequence;

    .line 223
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 224
    iget p2, p0, Lcom/android/launcher3/bb;->pt:I

    and-int/lit8 p2, p2, -0x11

    iput p2, p0, Lcom/android/launcher3/bb;->pt:I

    goto :goto_0

    .line 226
    :cond_1
    iget p2, p0, Lcom/android/launcher3/bb;->pt:I

    or-int/lit8 p2, p2, 0x10

    iput p2, p0, Lcom/android/launcher3/bb;->pt:I

    .line 228
    :goto_0
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getDisabledMessage()Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/bb;->IE:Ljava/lang/CharSequence;

    return-void
.end method

.method public gK()Z
    .locals 1

    .line 239
    iget v0, p0, Lcom/android/launcher3/bb;->pt:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    return-object v0
.end method

.method public h(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    return-void
.end method

.method public iQ()Landroid/content/ComponentName;
    .locals 3

    .line 244
    invoke-super {p0}, Lcom/android/launcher3/ab;->iQ()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_2

    .line 245
    iget v1, p0, Lcom/android/launcher3/bb;->ze:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/16 v1, 0x10

    .line 246
    invoke-virtual {p0, v1}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 250
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 251
    :cond_1
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "."

    invoke-direct {v1, v0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_2
    return-object v0
.end method

.method public final mr()Z
    .locals 1

    const/4 v0, 0x3

    .line 195
    invoke-virtual {p0, v0}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v0

    return v0
.end method

.method public ms()Z
    .locals 1

    .line 199
    invoke-virtual {p0}, Lcom/android/launcher3/bb;->mr()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/android/launcher3/bb;->av(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mt()I
    .locals 1

    .line 203
    iget v0, p0, Lcom/android/launcher3/bb;->IG:I

    return v0
.end method

.method public mu()Ljava/lang/String;
    .locals 2

    .line 233
    iget v0, p0, Lcom/android/launcher3/bb;->ze:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 234
    invoke-virtual {p0}, Lcom/android/launcher3/bb;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shortcut_id"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

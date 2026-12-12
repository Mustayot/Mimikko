.class public Ldef/he;
.super Ljava/lang/Object;
.source "UserEventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/he$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UserEvent"

.field private static final acv:I = 0x5

.field private static final acw:Z = false

.field private static final acx:Ljava/lang/String; = "uuid"


# instance fields
.field private acA:J

.field private acB:Z

.field private acC:Z

.field private acD:Ljava/lang/String;

.field private acy:J

.field private acz:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Q(Landroid/view/View;)Ldef/he$a;
    .locals 3
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 105
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v1, 0x5

    :goto_0
    if-eqz p0, :cond_1

    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_1

    .line 113
    instance-of v1, p0, Ldef/he$a;

    if-eqz v1, :cond_0

    .line 114
    check-cast p0, Ldef/he$a;

    return-object p0

    .line 116
    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move v1, v2

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    return-object v0
.end method

.method public static a(Landroid/content/Context;ZZ)Ldef/he;
    .locals 3

    .line 69
    invoke-static {p0}, Lcom/android/launcher3/bf;->af(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "uuid"

    const/4 v2, 0x0

    .line 70
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 72
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 73
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "uuid"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    :cond_0
    const-class v0, Ldef/he;

    .line 76
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget v2, Lcom/android/launcher3/ba$q;->user_event_dispatcher_class:I

    .line 75
    invoke-static {v0, p0, v2}, Lcom/android/launcher3/bf;->a(Ljava/lang/Class;Landroid/content/Context;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldef/he;

    .line 77
    iput-boolean p1, p0, Ldef/he;->acC:Z

    .line 78
    iput-boolean p2, p0, Ldef/he;->acB:Z

    .line 79
    iput-object v1, p0, Ldef/he;->acD:Ljava/lang/String;

    return-object p0
.end method

.method private static a([Ldef/hl$f;)Ljava/lang/String;
    .locals 3

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "child:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ldef/hd;->a(Ldef/hl$f;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 335
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 336
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\tparent:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, p0, v1

    invoke-static {v0}, Ldef/hd;->a(Ldef/hl$f;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public P(II)V
    .locals 1

    const/4 v0, 0x0

    .line 180
    invoke-virtual {p0, p1, p2, v0}, Ldef/he;->f(III)V

    return-void
.end method

.method public Q(II)V
    .locals 1

    const/4 v0, 0x0

    .line 207
    invoke-virtual {p0, p1, p2, v0}, Ldef/he;->a(IILandroid/view/View;)V

    return-void
.end method

.method public R(Landroid/view/View;)V
    .locals 7

    .line 248
    invoke-static {p1}, Ldef/he;->Q(Landroid/view/View;)Ldef/he$a;

    move-result-object v0

    if-eqz p1, :cond_2

    .line 249
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/android/launcher3/aa;

    if-nez v1, :cond_0

    goto :goto_0

    .line 252
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/aa;

    const/4 v2, 0x1

    .line 253
    invoke-static {v2}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ldef/hl$f;

    .line 254
    invoke-static {v1}, Ldef/hd;->k(Lcom/android/launcher3/aa;)Ldef/hl$f;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/4 v5, 0x3

    invoke-static {v5}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v5

    aput-object v5, v4, v2

    .line 253
    invoke-static {v3, v4}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object v3

    if-eqz v0, :cond_1

    .line 256
    iget-object v4, v3, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v4, v4, v6

    iget-object v5, v3, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v2, v5, v2

    invoke-interface {v0, p1, v1, v4, v2}, Ldef/he$a;->a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V

    :cond_1
    const/4 p1, 0x0

    .line 258
    invoke-virtual {p0, v3, p1}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    .line 260
    invoke-virtual {p0}, Ldef/he;->rg()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public a(IILandroid/view/View;)V
    .locals 4
    .param p3    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-nez p3, :cond_0

    .line 212
    invoke-static {p1}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object p1

    new-array v0, v0, [Ldef/hl$f;

    invoke-static {v1}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-static {p1, v0}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    goto :goto_0

    .line 213
    :cond_0
    invoke-static {p1}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object p1

    new-array v3, v1, [Ldef/hl$f;

    invoke-static {v1}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v1

    aput-object v1, v3, v2

    const/4 v1, 0x3

    .line 214
    invoke-static {v1}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v1

    aput-object v1, v3, v0

    .line 213
    invoke-static {p1, v3}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 215
    :goto_0
    iget-object v0, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v0, v0, v2

    iput p2, v0, Ldef/hl$f;->controlType:I

    .line 216
    invoke-virtual {p0, p1, p3}, Ldef/he;->a(Ldef/hl$e;Landroid/view/View;)Z

    const/4 p2, 0x0

    .line 217
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/app/PendingIntent;)V
    .locals 5

    const/4 v0, 0x0

    .line 171
    invoke-static {v0}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ldef/hl$f;

    .line 172
    invoke-static {p1}, Ldef/hd;->O(Landroid/view/View;)Ldef/hl$f;

    move-result-object v3

    aput-object v3, v2, v0

    const/4 v3, 0x3

    invoke-static {v3}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 171
    invoke-static {v1, v2}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object v1

    .line 173
    invoke-virtual {p0, v1, p1}, Ldef/he;->a(Ldef/hl$e;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 174
    iget-object p1, v1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p1, p1, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ldef/he;->acD:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    iput p2, p1, Ldef/hl$f;->alI:I

    :cond_0
    const/4 p1, 0x0

    .line 176
    invoke-virtual {p0, v1, p1}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public a(Landroid/view/View;Landroid/content/Intent;)V
    .locals 5

    const/4 v0, 0x0

    .line 152
    invoke-static {v0}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ldef/hl$f;

    .line 153
    invoke-static {p1}, Ldef/hd;->O(Landroid/view/View;)Ldef/hl$f;

    move-result-object v3

    aput-object v3, v2, v0

    const/4 v3, 0x3

    invoke-static {v3}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 152
    invoke-static {v1, v2}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object v1

    .line 155
    invoke-virtual {p0, v1, p1}, Ldef/he;->a(Ldef/hl$e;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 156
    iget-object p1, v1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p1, p1, v0

    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$f;Landroid/content/Intent;)V

    .line 158
    :cond_0
    invoke-virtual {p0, v1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Landroid/view/View;)V
    .locals 8

    const/4 v0, 0x2

    .line 273
    invoke-static {v0}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v1

    new-array v2, v0, [Ldef/hl$f;

    iget-object v3, p1, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    .line 274
    invoke-static {v3}, Ldef/hd;->k(Lcom/android/launcher3/aa;)Ldef/hl$f;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x3

    invoke-static {v3}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 273
    invoke-static {v1, v2}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object v1

    .line 275
    new-array v0, v0, [Ldef/hl$f;

    iget-object v2, p1, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    .line 276
    invoke-static {v2}, Ldef/hd;->k(Lcom/android/launcher3/aa;)Ldef/hl$f;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p2}, Ldef/hd;->P(Landroid/view/View;)Ldef/hl$f;

    move-result-object v2

    aput-object v2, v0, v5

    iput-object v0, v1, Ldef/hl$e;->aly:[Ldef/hl$f;

    .line 279
    iget-object v0, p1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    iget-object v2, p1, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    iget-object v3, v1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v3, v3, v4

    iget-object v6, v1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v6, v6, v5

    const/4 v7, 0x0

    invoke-interface {v0, v7, v2, v3, v6}, Lcom/android/launcher3/l;->a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V

    .line 282
    instance-of v0, p2, Ldef/he$a;

    if-eqz v0, :cond_0

    .line 283
    check-cast p2, Ldef/he$a;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    iget-object v0, v1, Ldef/hl$e;->aly:[Ldef/hl$f;

    aget-object v0, v0, v4

    iget-object v2, v1, Ldef/hl$e;->aly:[Ldef/hl$f;

    aget-object v2, v2, v5

    invoke-interface {p2, v7, p1, v0, v2}, Ldef/he$a;->a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V

    .line 287
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, Ldef/he;->acA:J

    sub-long/2addr p1, v2

    iput-wide p1, v1, Ldef/hl$e;->alz:J

    .line 288
    invoke-virtual {p0, v1, v7}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public a(Ldef/hl$e;Landroid/content/Intent;)V
    .locals 6

    .line 308
    iget-boolean p2, p0, Ldef/he;->acC:Z

    iput-boolean p2, p1, Ldef/hl$e;->alD:Z

    .line 309
    iget-boolean p2, p0, Ldef/he;->acB:Z

    iput-boolean p2, p1, Ldef/hl$e;->alC:Z

    .line 310
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/he;->acy:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Ldef/hl$e;->alA:J

    .line 311
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldef/he;->acz:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Ldef/hl$e;->alB:J

    .line 313
    sget-boolean p2, Ldef/he;->acw:Z

    if-nez p2, :cond_0

    return-void

    .line 316
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "action:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Ldef/hl$e;->alw:Ldef/hl$a;

    invoke-static {v0}, Ldef/hd;->a(Ldef/hl$a;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 317
    iget-object v0, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    if-eqz v0, :cond_1

    iget-object v0, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v0, v0

    if-lez v0, :cond_1

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n Source "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    invoke-static {p2}, Ldef/he;->a([Ldef/hl$f;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 320
    :cond_1
    iget-object v0, p1, Ldef/hl$e;->aly:[Ldef/hl$f;

    if-eqz v0, :cond_2

    iget-object v0, p1, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v0, v0

    if-lez v0, :cond_2

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n Destination "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p1, Ldef/hl$e;->aly:[Ldef/hl$f;

    invoke-static {p2}, Ldef/he;->a([Ldef/hl$f;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 323
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "\n Elapsed container %d ms session %d ms action %d ms"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-wide v4, p1, Ldef/hl$e;->alA:J

    .line 325
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-wide v4, p1, Ldef/hl$e;->alB:J

    .line 326
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-wide v4, p1, Ldef/hl$e;->alz:J

    .line 327
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v2, v3

    .line 323
    invoke-static {p2, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n isInLandscapeMode "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p1, Ldef/hl$e;->alD:Z

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n isInMultiWindowMode "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p1, Ldef/hl$e;->alC:Z

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UserEvent"

    .line 330
    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected a(Ldef/hl$f;Landroid/content/Intent;)V
    .locals 2

    .line 162
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iput v0, p1, Ldef/hl$f;->alK:I

    .line 163
    invoke-virtual {p2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/he;->acD:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iput v0, p1, Ldef/hl$f;->alI:I

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/he;->acD:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    iput p2, p1, Ldef/hl$f;->alJ:I

    :cond_0
    return-void
.end method

.method protected a(Ldef/hl$e;Landroid/view/View;)Z
    .locals 4
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 142
    invoke-static {p2}, Ldef/he;->Q(Landroid/view/View;)Ldef/he$a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 143
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/android/launcher3/aa;

    if-eqz v2, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/aa;

    .line 147
    iget-object v3, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v1, v3, v1

    iget-object p1, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    const/4 v3, 0x1

    aget-object p1, p1, v3

    invoke-interface {v0, p2, v2, v1, p1}, Ldef/he$a;->a(Landroid/view/View;Lcom/android/launcher3/aa;Ldef/hl$f;Ldef/hl$f;)V

    return v3

    :cond_1
    :goto_0
    return v1
.end method

.method public b(ILandroid/view/View;I)V
    .locals 5

    .line 194
    invoke-static {p1}, Ldef/hd;->br(I)Ldef/hl$a;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ldef/hl$f;

    .line 195
    invoke-static {p2}, Ldef/hd;->O(Landroid/view/View;)Ldef/hl$f;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x3

    invoke-static {v1}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v0, v4

    .line 194
    invoke-static {p1, v0}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 197
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 200
    iget-object p2, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p2, p2, v2

    iput v1, p2, Ldef/hl$f;->type:I

    .line 201
    iget-object p2, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p2, p2, v2

    iput p3, p2, Ldef/hl$f;->containerType:I

    :cond_0
    const/4 p2, 0x0

    .line 203
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public c(IIII)V
    .locals 2

    .line 232
    invoke-static {p1}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ldef/hl$f;

    .line 233
    invoke-static {p3}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object p3

    const/4 v1, 0x0

    aput-object p3, v0, v1

    .line 232
    invoke-static {p1, v0}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 234
    iget-object p3, p1, Ldef/hl$e;->alw:Ldef/hl$a;

    iput p2, p3, Ldef/hl$a;->akG:I

    .line 235
    iget-object p2, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p2, p2, v1

    iput p4, p2, Ldef/hl$f;->alG:I

    const/4 p2, 0x0

    .line 236
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public c(Ldef/hl$f;)V
    .locals 4

    const/4 v0, 0x0

    .line 221
    invoke-static {v0}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ldef/hl$f;

    aput-object p1, v3, v0

    invoke-static {v1, v3}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 223
    iget-object v0, p1, Ldef/hl$e;->alw:Ldef/hl$a;

    iput-boolean v2, v0, Ldef/hl$a;->akI:Z

    const/4 v0, 0x0

    .line 224
    invoke-virtual {p0, p1, v0}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public f(III)V
    .locals 2

    .line 185
    invoke-static {p1}, Ldef/hd;->br(I)Ldef/hl$a;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ldef/hl$f;

    invoke-static {p2}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 184
    invoke-static {p1, v0}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 186
    iget-object p2, p1, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object p2, p2, v1

    iput p3, p2, Ldef/hl$f;->alG:I

    const/4 p2, 0x0

    .line 187
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public g(III)V
    .locals 1

    const/4 v0, 0x0

    .line 228
    invoke-virtual {p0, p1, p2, p3, v0}, Ldef/he;->c(IIII)V

    return-void
.end method

.method public h(III)V
    .locals 2

    const/4 v0, 0x1

    .line 240
    invoke-static {v0}, Ldef/hd;->bo(I)Ldef/hl$f;

    move-result-object v1

    .line 241
    iput p3, v1, Ldef/hl$f;->ze:I

    .line 242
    invoke-static {p1}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object p1

    new-array p3, v0, [Ldef/hl$f;

    const/4 v0, 0x0

    aput-object v1, p3, v0

    invoke-static {p1, p3}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object p1

    .line 243
    iget-object p3, p1, Ldef/hl$e;->alw:Ldef/hl$a;

    iput p2, p3, Ldef/hl$a;->akG:I

    const/4 p2, 0x0

    .line 244
    invoke-virtual {p0, p1, p2}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public rf()V
    .locals 5

    const/4 v0, 0x2

    .line 266
    invoke-static {v0}, Ldef/hd;->bs(I)Ldef/hl$a;

    move-result-object v1

    new-array v0, v0, [Ldef/hl$f;

    const/4 v2, 0x1

    .line 267
    invoke-static {v2}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    const/4 v3, 0x6

    .line 268
    invoke-static {v3}, Ldef/hd;->bp(I)Ldef/hl$f;

    move-result-object v3

    aput-object v3, v0, v2

    .line 266
    invoke-static {v1, v0}, Ldef/hd;->a(Ldef/hl$a;[Ldef/hl$f;)Ldef/hl$e;

    move-result-object v0

    const/4 v1, 0x0

    .line 269
    invoke-virtual {p0, v0, v1}, Ldef/he;->a(Ldef/hl$e;Landroid/content/Intent;)V

    return-void
.end method

.method public final rg()V
    .locals 2

    .line 295
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/he;->acy:J

    return-void
.end method

.method public final rh()V
    .locals 2

    .line 299
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/he;->acz:J

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/he;->acy:J

    return-void
.end method

.method public final ri()V
    .locals 2

    .line 304
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/he;->acA:J

    return-void
.end method

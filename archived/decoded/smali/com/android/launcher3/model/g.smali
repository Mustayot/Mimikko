.class public Lcom/android/launcher3/model/g;
.super Landroid/database/CursorWrapper;
.source "LoaderCursor.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LoaderCursor"


# instance fields
.field public final adN:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Landroid/os/UserHandle;",
            ">;"
        }
    .end annotation
.end field

.field protected final adO:Lcom/android/launcher3/y;

.field protected final adP:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field protected final adQ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field protected final adR:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Lcom/android/launcher3/util/h;",
            ">;"
        }
    .end annotation
.end field

.field protected final adS:I

.field protected final adT:I

.field protected final adU:I

.field public final adV:I

.field protected final adW:I

.field protected final adX:I

.field protected final adY:I

.field private final adZ:I

.field protected final aea:I

.field protected final aeb:I

.field protected final aec:I

.field protected final aed:I

.field public aee:J

.field public aef:I

.field public id:J

.field protected final mContext:Landroid/content/Context;

.field protected final pk:Lcom/android/launcher3/t;

.field protected final screenIndex:I

.field public tH:J

.field protected final xn:Lcom/android/launcher3/compat/s;

.field public yl:Landroid/os/UserHandle;

.field public ze:I


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Lcom/android/launcher3/ad;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    .line 64
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/model/g;->adN:Landroid/util/LongSparseArray;

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/model/g;->adP:Ljava/util/ArrayList;

    .line 72
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/model/g;->adQ:Ljava/util/ArrayList;

    .line 73
    new-instance p1, Lcom/android/launcher3/util/n;

    invoke-direct {p1}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    .line 100
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    .line 101
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/g;->pk:Lcom/android/launcher3/t;

    .line 102
    invoke-virtual {p2}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    .line 103
    iget-object p1, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/g;->xn:Lcom/android/launcher3/compat/s;

    const-string p1, "icon"

    .line 106
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adU:I

    const-string p1, "iconPackage"

    .line 107
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adS:I

    const-string p1, "iconResource"

    .line 108
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adT:I

    const-string p1, "title"

    .line 109
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adV:I

    const-string p1, "_id"

    .line 111
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adW:I

    const-string p1, "container"

    .line 112
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adX:I

    const-string p1, "itemType"

    .line 113
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adY:I

    const-string p1, "screen"

    .line 114
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->screenIndex:I

    const-string p1, "cellX"

    .line 115
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->adZ:I

    const-string p1, "cellY"

    .line 116
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->aea:I

    const-string p1, "profileId"

    .line 117
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->aeb:I

    const-string p1, "restored"

    .line 118
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->aec:I

    const-string p1, "intent"

    .line 119
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/model/g;->aed:I

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Intent;ZZ)Lcom/android/launcher3/bb;
    .locals 4

    .line 247
    iget-object v0, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "LoaderCursor"

    const-string p2, "Null user found in getShortcutInfo"

    .line 248
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 252
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "LoaderCursor"

    const-string p2, "Missing component found in getShortcutInfo"

    .line 254
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 258
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "android.intent.category.LAUNCHER"

    .line 259
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 260
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 261
    iget-object v2, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/launcher3/compat/i;->an(Landroid/content/Context;)Lcom/android/launcher3/compat/i;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 262
    invoke-virtual {v2, v0, v3}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object v2

    if-nez v2, :cond_2

    if-nez p2, :cond_2

    const-string p2, "LoaderCursor"

    .line 264
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Missing activity found in getShortcutInfo: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 268
    :cond_2
    new-instance p2, Lcom/android/launcher3/bb;

    invoke-direct {p2}, Lcom/android/launcher3/bb;-><init>()V

    const/4 v1, 0x0

    .line 269
    iput v1, p2, Lcom/android/launcher3/bb;->ze:I

    .line 270
    iget-object v1, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v1, p2, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 271
    iput-object v0, p2, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 273
    iget-object v0, p0, Lcom/android/launcher3/model/g;->pk:Lcom/android/launcher3/t;

    invoke-virtual {v0, p2, v2, p3}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 274
    iget-object p3, p0, Lcom/android/launcher3/model/g;->pk:Lcom/android/launcher3/t;

    iget-object v0, p2, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    invoke-virtual {p3, v0, v1}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 275
    invoke-virtual {p0, p2}, Lcom/android/launcher3/model/g;->j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_3

    goto :goto_0

    .line 276
    :cond_3
    iget-object p3, p2, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    :goto_0
    iput-object p3, p2, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    :cond_4
    if-eqz v2, :cond_5

    .line 279
    invoke-virtual {v2}, Lcom/android/launcher3/compat/f;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p3

    invoke-static {p3}, Lcom/android/launcher3/util/t;->c(Landroid/content/pm/ApplicationInfo;)Z

    move-result p3

    if-eqz p3, :cond_5

    const/4 p3, 0x4

    .line 280
    iput p3, p2, Lcom/android/launcher3/bb;->pt:I

    .line 284
    :cond_5
    iget-object p3, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_6

    .line 285
    invoke-virtual {p0}, Lcom/android/launcher3/model/g;->getTitle()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 289
    :cond_6
    iget-object p3, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    if-nez p3, :cond_7

    .line 290
    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 293
    :cond_7
    iget-object p1, p0, Lcom/android/launcher3/model/g;->xn:Lcom/android/launcher3/compat/s;

    iget-object p3, p2, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    iget-object v0, p2, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {p1, p3, v0}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p2, Lcom/android/launcher3/bb;->xC:Ljava/lang/CharSequence;

    return-object p2
.end method

.method public a(Lcom/android/launcher3/aa;Lcom/android/launcher3/model/c;)V
    .locals 2

    .line 383
    iget-object v0, p2, Lcom/android/launcher3/model/c;->acX:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, v0}, Lcom/android/launcher3/model/g;->a(Lcom/android/launcher3/aa;Ljava/util/ArrayList;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 384
    iget-object v0, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;Lcom/android/launcher3/aa;Z)V

    goto :goto_0

    :cond_0
    const-string p1, "Item position overlap"

    .line 386
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->aM(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected a(Lcom/android/launcher3/aa;Ljava/util/ArrayList;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/aa;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 394
    iget-wide v2, v1, Lcom/android/launcher3/aa;->tG:J

    .line 395
    iget-wide v4, v1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v6, -0x65

    const/4 v8, 0x0

    const/4 v9, 0x1

    cmp-long v10, v4, v6

    if-nez v10, :cond_4

    .line 397
    iget-object v2, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget-wide v3, v1, Lcom/android/launcher3/aa;->tG:J

    long-to-int v3, v3

    .line 398
    invoke-virtual {v2, v3}, Lcom/android/launcher3/y;->Z(I)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "LoaderCursor"

    .line 399
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error loading shortcut into hotseat "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " into position ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") occupied by all apps"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 405
    :cond_0
    iget-object v2, v0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    .line 406
    invoke-virtual {v2, v6, v7}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/util/h;

    .line 408
    iget-wide v3, v1, Lcom/android/launcher3/aa;->tG:J

    iget-object v5, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget v5, v5, Lcom/android/launcher3/y;->numHotseatIcons:I

    int-to-long v10, v5

    cmp-long v5, v3, v10

    if-ltz v5, :cond_1

    const-string v2, "LoaderCursor"

    .line 409
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error loading shortcut "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " into hotseat position "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", position out of bounds: (0 to "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget v1, v1, Lcom/android/launcher3/y;->numHotseatIcons:I

    sub-int/2addr v1, v9

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    :cond_1
    if-eqz v2, :cond_3

    .line 417
    iget-object v3, v2, Lcom/android/launcher3/util/h;->amu:[[Z

    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    long-to-int v4, v4

    aget-object v3, v3, v4

    aget-boolean v3, v3, v8

    if-eqz v3, :cond_2

    const-string v2, "LoaderCursor"

    .line 418
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error loading shortcut into hotseat "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " into position ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") already occupied"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    .line 423
    :cond_2
    iget-object v2, v2, Lcom/android/launcher3/util/h;->amu:[[Z

    iget-wide v3, v1, Lcom/android/launcher3/aa;->tG:J

    long-to-int v1, v3

    aget-object v1, v2, v1

    aput-boolean v9, v1, v8

    return v9

    .line 427
    :cond_3
    new-instance v2, Lcom/android/launcher3/util/h;

    iget-object v3, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget v3, v3, Lcom/android/launcher3/y;->numHotseatIcons:I

    invoke-direct {v2, v3, v9}, Lcom/android/launcher3/util/h;-><init>(II)V

    .line 428
    iget-object v3, v2, Lcom/android/launcher3/util/h;->amu:[[Z

    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    long-to-int v1, v4

    aget-object v1, v3, v1

    aput-boolean v9, v1, v8

    .line 429
    iget-object v1, v0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    invoke-virtual {v1, v6, v7, v2}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    return v9

    .line 432
    :cond_4
    iget-wide v4, v1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v6, -0x64

    cmp-long v10, v4, v6

    if-nez v10, :cond_c

    .line 433
    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v5, p2

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    return v8

    .line 442
    :cond_5
    iget-object v4, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget v4, v4, Lcom/android/launcher3/y;->numColumns:I

    .line 443
    iget-object v5, v0, Lcom/android/launcher3/model/g;->adO:Lcom/android/launcher3/y;

    iget v5, v5, Lcom/android/launcher3/y;->numRows:I

    .line 444
    iget-wide v10, v1, Lcom/android/launcher3/aa;->tH:J

    cmp-long v12, v10, v6

    if-nez v12, :cond_6

    iget v6, v1, Lcom/android/launcher3/aa;->tN:I

    if-ltz v6, :cond_b

    :cond_6
    iget v6, v1, Lcom/android/launcher3/aa;->tO:I

    if-ltz v6, :cond_b

    iget v6, v1, Lcom/android/launcher3/aa;->tN:I

    iget v7, v1, Lcom/android/launcher3/aa;->spanX:I

    add-int/2addr v6, v7

    if-gt v6, v4, :cond_b

    iget v6, v1, Lcom/android/launcher3/aa;->tO:I

    iget v7, v1, Lcom/android/launcher3/aa;->spanY:I

    add-int/2addr v6, v7

    if-le v6, v5, :cond_7

    goto/16 :goto_0

    .line 454
    :cond_7
    iget-object v6, v0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    iget-wide v10, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v6, v10, v11}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v6

    if-nez v6, :cond_9

    .line 455
    new-instance v6, Lcom/android/launcher3/util/h;

    add-int/lit8 v13, v4, 0x1

    add-int/2addr v5, v9

    invoke-direct {v6, v13, v5}, Lcom/android/launcher3/util/h;-><init>(II)V

    .line 456
    iget-wide v4, v1, Lcom/android/launcher3/aa;->tG:J

    const-wide/16 v10, 0x0

    cmp-long v7, v4, v10

    if-nez v7, :cond_8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    move-object v10, v6

    .line 459
    invoke-virtual/range {v10 .. v15}, Lcom/android/launcher3/util/h;->a(IIIIZ)V

    .line 461
    :cond_8
    iget-object v4, v0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    iget-wide v10, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v4, v10, v11, v6}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 463
    :cond_9
    iget-object v4, v0, Lcom/android/launcher3/model/g;->adR:Lcom/android/launcher3/util/n;

    iget-wide v5, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v4, v5, v6}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/util/h;

    .line 466
    iget v5, v1, Lcom/android/launcher3/aa;->tN:I

    iget v6, v1, Lcom/android/launcher3/aa;->tO:I

    iget v7, v1, Lcom/android/launcher3/aa;->spanX:I

    iget v10, v1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v4, v5, v6, v7, v10}, Lcom/android/launcher3/util/h;->b(IIII)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 467
    invoke-virtual {v4, v1, v9}, Lcom/android/launcher3/util/h;->b(Lcom/android/launcher3/aa;Z)V

    return v9

    :cond_a
    const-string v4, "LoaderCursor"

    .line 470
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error loading shortcut "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " into cell ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/launcher3/aa;->spanX:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") already occupied"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    :cond_b
    :goto_0
    const-string v6, "LoaderCursor"

    .line 447
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error loading shortcut "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " into cell ("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, v1, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") out of screen bounds ( "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    :cond_c
    return v9
.end method

.method public aM(Ljava/lang/String;)V
    .locals 2

    const-string v0, "LoaderCursor"

    .line 310
    invoke-static {v0, p1}, Ldef/hc;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object p1, p0, Lcom/android/launcher3/model/g;->adP:Ljava/util/ArrayList;

    iget-wide v0, p0, Lcom/android/launcher3/model/g;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public ac(I)Z
    .locals 1

    .line 340
    iget v0, p0, Lcom/android/launcher3/model/g;->aef:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public f(Landroid/content/Intent;)Lcom/android/launcher3/bb;
    .locals 3

    .line 213
    new-instance v0, Lcom/android/launcher3/bb;

    invoke-direct {v0}, Lcom/android/launcher3/bb;-><init>()V

    .line 214
    iget-object v1, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v1, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 215
    iput-object p1, v0, Lcom/android/launcher3/bb;->intent:Landroid/content/Intent;

    .line 217
    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 219
    iget-object p1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    if-nez p1, :cond_0

    .line 220
    iget-object p1, p0, Lcom/android/launcher3/model/g;->pk:Lcom/android/launcher3/t;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    :cond_0
    const/4 p1, 0x1

    .line 223
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 224
    invoke-virtual {p0}, Lcom/android/launcher3/model/g;->getTitle()Ljava/lang/String;

    move-result-object p1

    .line 225
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 226
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    .line 228
    invoke-virtual {p0, p1}, Lcom/android/launcher3/model/g;->ac(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 229
    iget-object p1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 230
    invoke-virtual {p0}, Lcom/android/launcher3/model/g;->getTitle()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 236
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/model/g;->xn:Lcom/android/launcher3/compat/s;

    iget-object v1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    iget-object v2, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/compat/s;->a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, v0, Lcom/android/launcher3/bb;->xC:Ljava/lang/CharSequence;

    .line 237
    iget p1, p0, Lcom/android/launcher3/model/g;->ze:I

    iput p1, v0, Lcom/android/launcher3/bb;->ze:I

    .line 238
    iget p1, p0, Lcom/android/launcher3/model/g;->aef:I

    iput p1, v0, Lcom/android/launcher3/bb;->status:I

    return-object v0

    .line 233
    :cond_3
    new-instance p1, Ljava/security/InvalidParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid restoreType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/model/g;->aef:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected getTitle()Ljava/lang/String;
    .locals 2

    .line 203
    iget v0, p0, Lcom/android/launcher3/model/g;->adV:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;
    .locals 5

    .line 172
    iget v0, p0, Lcom/android/launcher3/model/g;->ze:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 173
    iget v0, p0, Lcom/android/launcher3/model/g;->adS:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 174
    iget v2, p0, Lcom/android/launcher3/model/g;->adT:I

    invoke-virtual {p0, v2}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 176
    :cond_0
    new-instance v3, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v3}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iput-object v3, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    .line 177
    iget-object v3, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iput-object v0, v3, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    .line 178
    iget-object v0, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iput-object v2, v0, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    .line 179
    iget-object v0, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    iget-object v2, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/content/Intent$ShortcutIconResource;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_2

    .line 184
    iget v0, p0, Lcom/android/launcher3/model/g;->adU:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getBlob(I)[B

    move-result-object v0

    const/4 v2, 0x0

    .line 186
    :try_start_0
    array-length v3, v0

    .line 187
    invoke-static {v0, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v2, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    .line 186
    invoke-static {v0, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v2, "LoaderCursor"

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to load icon for info "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    const-string v1, "LoaderCursor"

    .line 194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to load icon for info "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v0
.end method

.method public l(Lcom/android/launcher3/aa;)V
    .locals 2

    .line 371
    iget-wide v0, p0, Lcom/android/launcher3/model/g;->id:J

    iput-wide v0, p1, Lcom/android/launcher3/aa;->id:J

    .line 372
    iget-wide v0, p0, Lcom/android/launcher3/model/g;->tH:J

    iput-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    .line 373
    iget v0, p0, Lcom/android/launcher3/model/g;->screenIndex:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p1, Lcom/android/launcher3/aa;->tG:J

    .line 374
    iget v0, p0, Lcom/android/launcher3/model/g;->adZ:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v0

    iput v0, p1, Lcom/android/launcher3/aa;->tN:I

    .line 375
    iget v0, p0, Lcom/android/launcher3/model/g;->aea:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v0

    iput v0, p1, Lcom/android/launcher3/aa;->tO:I

    return-void
.end method

.method public moveToNext()Z
    .locals 4

    .line 125
    invoke-super {p0}, Landroid/database/CursorWrapper;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 128
    iget v1, p0, Lcom/android/launcher3/model/g;->adY:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/model/g;->ze:I

    .line 129
    iget v1, p0, Lcom/android/launcher3/model/g;->adX:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/android/launcher3/model/g;->tH:J

    .line 130
    iget v1, p0, Lcom/android/launcher3/model/g;->adW:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/g;->getLong(I)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/launcher3/model/g;->id:J

    .line 131
    iget v1, p0, Lcom/android/launcher3/model/g;->aeb:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/android/launcher3/model/g;->aee:J

    .line 132
    iget-object v1, p0, Lcom/android/launcher3/model/g;->adN:Landroid/util/LongSparseArray;

    iget-wide v2, p0, Lcom/android/launcher3/model/g;->aee:J

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    iput-object v1, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    .line 133
    iget v1, p0, Lcom/android/launcher3/model/g;->aec:I

    invoke-virtual {p0, v1}, Lcom/android/launcher3/model/g;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/model/g;->aef:I

    :cond_0
    return v0
.end method

.method public rp()Landroid/content/Intent;
    .locals 3

    .line 139
    iget v0, p0, Lcom/android/launcher3/model/g;->aed:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 141
    :try_start_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 142
    invoke-static {v0, v2}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    const-string v0, "LoaderCursor"

    const-string v2, "Error parsing Intent"

    .line 144
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public rq()Lcom/android/launcher3/bb;
    .locals 3

    .line 150
    new-instance v0, Lcom/android/launcher3/bb;

    invoke-direct {v0}, Lcom/android/launcher3/bb;-><init>()V

    .line 152
    iget-object v1, p0, Lcom/android/launcher3/model/g;->yl:Landroid/os/UserHandle;

    iput-object v1, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    .line 153
    iget v1, p0, Lcom/android/launcher3/model/g;->ze:I

    iput v1, v0, Lcom/android/launcher3/bb;->ze:I

    .line 154
    invoke-virtual {p0}, Lcom/android/launcher3/model/g;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->title:Ljava/lang/CharSequence;

    .line 155
    invoke-virtual {p0, v0}, Lcom/android/launcher3/model/g;->j(Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 158
    iget-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    .line 159
    iget-object v1, p0, Lcom/android/launcher3/model/g;->pk:Lcom/android/launcher3/t;

    iget-object v2, v0, Lcom/android/launcher3/bb;->yl:Landroid/os/UserHandle;

    invoke-virtual {v1, v2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    :cond_0
    return-object v0
.end method

.method public rr()Lcom/android/launcher3/util/d;
    .locals 7

    .line 302
    new-instance v0, Lcom/android/launcher3/util/d;

    iget-object v1, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/launcher3/util/d$a;

    const-string v3, "_id= ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    iget-wide v5, p0, Lcom/android/launcher3/model/g;->id:J

    .line 303
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-direct {v2, v3, v4}, Lcom/android/launcher3/util/d$a;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/util/d;-><init>(Landroid/content/Context;Lcom/android/launcher3/util/d$a;)V

    return-object v0
.end method

.method public rs()Z
    .locals 4

    .line 319
    iget-object v0, p0, Lcom/android/launcher3/model/g;->adP:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "_id"

    iget-object v3, p0, Lcom/android/launcher3/model/g;->adP:Ljava/util/ArrayList;

    .line 322
    invoke-static {v2, v3}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 321
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rt()V
    .locals 3

    .line 333
    iget v0, p0, Lcom/android/launcher3/model/g;->aef:I

    if-eqz v0, :cond_0

    .line 334
    iget-object v0, p0, Lcom/android/launcher3/model/g;->adQ:Ljava/util/ArrayList;

    iget-wide v1, p0, Lcom/android/launcher3/model/g;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 335
    iput v0, p0, Lcom/android/launcher3/model/g;->aef:I

    :cond_0
    return-void
.end method

.method public ru()V
    .locals 5

    .line 344
    iget-object v0, p0, Lcom/android/launcher3/model/g;->adQ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 346
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "restored"

    const/4 v2, 0x0

    .line 347
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 348
    iget-object v1, p0, Lcom/android/launcher3/model/g;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "_id"

    iget-object v4, p0, Lcom/android/launcher3/model/g;->adQ:Ljava/util/ArrayList;

    .line 349
    invoke-static {v3, v4}, Lcom/android/launcher3/bf;->a(Ljava/lang/String;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 348
    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public rv()Z
    .locals 5

    .line 358
    iget-wide v0, p0, Lcom/android/launcher3/model/g;->tH:J

    const-wide/16 v2, -0x64

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-wide v0, p0, Lcom/android/launcher3/model/g;->tH:J

    const-wide/16 v2, -0x65

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

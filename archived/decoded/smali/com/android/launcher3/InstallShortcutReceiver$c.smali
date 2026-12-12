.class Lcom/android/launcher3/InstallShortcutReceiver$c;
.super Ljava/lang/Object;
.source "InstallShortcutReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/InstallShortcutReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field final mContext:Landroid/content/Context;

.field final yl:Landroid/os/UserHandle;

.field final yn:Lcom/android/launcher3/compat/f;

.field final yo:Lcom/android/launcher3/shortcuts/e;

.field final yp:Landroid/appwidget/AppWidgetProviderInfo;

.field final yq:Landroid/content/Intent;

.field final yr:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Landroid/appwidget/AppWidgetProviderInfo;ILandroid/content/Context;)V
    .locals 1

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 375
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    .line 376
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    .line 377
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    .line 379
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    .line 380
    iput-object p3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    .line 381
    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p3

    iput-object p3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 383
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p3, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p3

    const-string v0, "appWidgetId"

    .line 384
    invoke-virtual {p3, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    .line 385
    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->label:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/Context;)V
    .locals 1

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 325
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    .line 326
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    .line 327
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    .line 329
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    .line 330
    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 331
    iput-object p3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    const-string p2, "android.intent.extra.shortcut.INTENT"

    .line 333
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/content/Intent;

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const-string p2, "android.intent.extra.shortcut.NAME"

    .line 334
    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/compat/f;Landroid/content/Context;)V
    .locals 1

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 342
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    const/4 v0, 0x0

    .line 343
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    .line 344
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    .line 346
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    .line 347
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->oL()Lcom/android/launcher3/compat/r;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 348
    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    .line 350
    invoke-static {p1}, Lcom/android/launcher3/e;->a(Lcom/android/launcher3/compat/f;)Landroid/content/Intent;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    .line 351
    invoke-virtual {p1}, Lcom/android/launcher3/compat/f;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V
    .locals 1

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 358
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    .line 359
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    .line 360
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    .line 362
    iput-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    .line 363
    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    .line 364
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 366
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->sq()Landroid/content/Intent;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    .line 367
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public iI()Ljava/lang/String;
    .locals 6

    .line 390
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 393
    new-instance v0, Lorg/json/JSONStringer;

    invoke-direct {v0}, Lorg/json/JSONStringer;-><init>()V

    .line 394
    invoke-virtual {v0}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    move-result-object v0

    const-string v3, "intent.launch"

    .line 395
    invoke-virtual {v0, v3}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v3, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v2, "isAppShortcut"

    .line 396
    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Z)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "userHandle"

    .line 397
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 398
    invoke-virtual {v1, v2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    .line 397
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONStringer;->value(J)Lorg/json/JSONStringer;

    move-result-object v0

    .line 399
    invoke-virtual {v0}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 400
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    if-eqz v0, :cond_1

    .line 403
    new-instance v0, Lorg/json/JSONStringer;

    invoke-direct {v0}, Lorg/json/JSONStringer;-><init>()V

    .line 404
    invoke-virtual {v0}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    move-result-object v0

    const-string v3, "intent.launch"

    .line 405
    invoke-virtual {v0, v3}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v3, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v2, "isDeepShortcut"

    .line 406
    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Z)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "userHandle"

    .line 407
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 408
    invoke-virtual {v1, v2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    .line 407
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONStringer;->value(J)Lorg/json/JSONStringer;

    move-result-object v0

    .line 409
    invoke-virtual {v0}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 410
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v0, :cond_2

    .line 413
    new-instance v0, Lorg/json/JSONStringer;

    invoke-direct {v0}, Lorg/json/JSONStringer;-><init>()V

    .line 414
    invoke-virtual {v0}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    move-result-object v0

    const-string v3, "intent.launch"

    .line 415
    invoke-virtual {v0, v3}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v3, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v2, "isAppWidget"

    .line 416
    invoke-virtual {v0, v2}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Z)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "userHandle"

    .line 417
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    .line 418
    invoke-virtual {v1, v2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    .line 417
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONStringer;->value(J)Lorg/json/JSONStringer;

    move-result-object v0

    .line 419
    invoke-virtual {v0}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 422
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    .line 423
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 424
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    .line 425
    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    .line 426
    invoke-virtual {v0}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 427
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 433
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->label:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Lcom/android/launcher3/InstallShortcutReceiver;->a(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 434
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    const-string v3, "android.intent.extra.shortcut.ICON"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 435
    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    const-string v4, "android.intent.extra.shortcut.ICON_RESOURCE"

    .line 436
    invoke-virtual {v3, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/content/Intent$ShortcutIconResource;

    .line 439
    new-instance v4, Lorg/json/JSONStringer;

    invoke-direct {v4}, Lorg/json/JSONStringer;-><init>()V

    .line 440
    invoke-virtual {v4}, Lorg/json/JSONStringer;->object()Lorg/json/JSONStringer;

    move-result-object v4

    const-string v5, "intent.launch"

    .line 441
    invoke-virtual {v4, v5}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v4

    iget-object v5, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    invoke-virtual {v5, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v4

    const-string v5, "name"

    .line 442
    invoke-virtual {v4, v5}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v4

    invoke-virtual {v4, v0}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    if-eqz v1, :cond_5

    .line 444
    invoke-static {v1}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    const-string v4, "icon"

    .line 445
    invoke-virtual {v0, v4}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    array-length v4, v1

    .line 446
    invoke-static {v1, v2, v4, v2}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object v1

    .line 445
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    :cond_5
    if-eqz v3, :cond_6

    const-string v1, "iconResource"

    .line 450
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v1, v3, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    const-string v1, "iconResourcePackage"

    .line 451
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->key(Ljava/lang/String;)Lorg/json/JSONStringer;

    move-result-object v0

    iget-object v1, v3, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    .line 452
    invoke-virtual {v0, v1}, Lorg/json/JSONStringer;->value(Ljava/lang/Object;)Lorg/json/JSONStringer;

    move-result-object v0

    .line 454
    :cond_6
    invoke-virtual {v0}, Lorg/json/JSONStringer;->endObject()Lorg/json/JSONStringer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONStringer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "InstallShortcutReceiver"

    .line 456
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception when adding shortcut: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public iJ()Landroid/util/Pair;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Lcom/android/launcher3/aa;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 462
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 463
    new-instance v0, Lcom/android/launcher3/e;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    iget-object v4, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    invoke-direct {v0, v2, v3, v4}, Lcom/android/launcher3/e;-><init>(Landroid/content/Context;Lcom/android/launcher3/compat/f;Landroid/os/UserHandle;)V

    .line 464
    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v2

    const-string v3, ""

    .line 466
    iput-object v3, v0, Lcom/android/launcher3/e;->title:Ljava/lang/CharSequence;

    .line 467
    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v3

    iget-object v4, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yl:Landroid/os/UserHandle;

    invoke-virtual {v3, v4}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    .line 468
    invoke-virtual {v0}, Lcom/android/launcher3/e;->gI()Lcom/android/launcher3/bb;

    move-result-object v0

    .line 469
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object v4

    if-ne v3, v4, :cond_0

    .line 470
    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v2

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    invoke-virtual {v2, v0, v3, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    goto :goto_0

    .line 472
    :cond_0
    invoke-virtual {v2}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v1

    new-instance v3, Lcom/android/launcher3/InstallShortcutReceiver$c$1;

    invoke-direct {v3, p0, v2, v0}, Lcom/android/launcher3/InstallShortcutReceiver$c$1;-><init>(Lcom/android/launcher3/InstallShortcutReceiver$c;Lcom/android/launcher3/ad;Lcom/android/launcher3/bb;)V

    invoke-virtual {v1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->b(Lcom/android/launcher3/util/w;)V

    .line 481
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 482
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    if-eqz v0, :cond_2

    .line 483
    new-instance v0, Lcom/android/launcher3/bb;

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)V

    .line 484
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/bb;->zi:Landroid/graphics/Bitmap;

    .line 485
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yo:Lcom/android/launcher3/shortcuts/e;

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 486
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    if-eqz v0, :cond_3

    .line 487
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    .line 488
    invoke-static {v0, v2}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    move-result-object v0

    .line 489
    new-instance v2, Lcom/android/launcher3/af;

    iget-object v3, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yr:Landroid/content/Intent;

    const-string v4, "appWidgetId"

    .line 490
    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iget-object v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {v2, v1, v3}, Lcom/android/launcher3/af;-><init>(ILandroid/content/ComponentName;)V

    .line 492
    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v1

    .line 493
    iget v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zf:I

    iput v3, v2, Lcom/android/launcher3/af;->zf:I

    .line 494
    iget v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->zg:I

    iput v3, v2, Lcom/android/launcher3/af;->zg:I

    .line 495
    iget v3, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    iget v4, v1, Lcom/android/launcher3/y;->numColumns:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, v2, Lcom/android/launcher3/af;->spanX:I

    .line 496
    iget v0, v0, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    iget v1, v1, Lcom/android/launcher3/y;->numRows:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v2, Lcom/android/launcher3/af;->spanY:I

    .line 497
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yp:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-static {v2, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 499
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yq:Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/launcher3/InstallShortcutReceiver;->b(Landroid/content/Intent;Lcom/android/launcher3/ad;)Lcom/android/launcher3/bb;

    move-result-object v0

    const/4 v1, 0x0

    .line 500
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method public iK()Z
    .locals 1

    .line 505
    iget-object v0, p0, Lcom/android/launcher3/InstallShortcutReceiver$c;->yn:Lcom/android/launcher3/compat/f;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/c;
.super Lcom/android/launcher3/model/b;
.source "MimikkoAllAppIconUpdateTask.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MimikkoAllAppIconUpdate"


# instance fields
.field private cqQ:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/android/launcher3/model/b;-><init>()V

    return-void
.end method

.method private static synthetic a(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V
    .locals 0

    .line 76
    invoke-interface {p1, p0}, Lcom/android/launcher3/LauncherModel$b;->f(Ljava/util/ArrayList;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    .line 98
    :try_start_0
    iget-wide v1, p1, Lcom/android/launcher3/bb;->id:J

    invoke-static {v1, v2}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object v4

    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 100
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    :try_start_1
    const-string v1, "icon"

    .line 102
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 103
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 104
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 105
    array-length v3, v1

    .line 106
    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 105
    invoke-static {v1, p0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v0, p0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catchall_0
    move-exception p0

    move-object p1, v0

    goto :goto_2

    :catch_1
    move-exception p0

    move-object p1, v0

    :goto_0
    :try_start_2
    const-string v1, "getCustomShortcutIcon"

    .line 110
    invoke-static {v1, p0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 112
    :cond_0
    :goto_1
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    return-object v0

    :catchall_1
    move-exception p0

    :goto_2
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/io/Closeable;)V

    .line 113
    throw p0
.end method

.method private static synthetic b(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V
    .locals 0

    .line 72
    invoke-interface {p1, p0}, Lcom/android/launcher3/LauncherModel$b;->e(Ljava/util/ArrayList;)V

    return-void
.end method

.method public static c(Landroid/content/Context;Lcom/android/launcher3/bb;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/android/launcher3/bb;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 124
    iget-object v0, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p1, Lcom/android/launcher3/bb;->Iv:Landroid/content/Intent$ShortcutIconResource;

    invoke-static {v0, p0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/content/Intent$ShortcutIconResource;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 126
    invoke-virtual {p1, p0}, Lcom/android/launcher3/bb;->h(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 128
    :cond_0
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->b(Landroid/content/Context;Lcom/android/launcher3/bb;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 132
    :cond_1
    invoke-static {v0, p0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 134
    invoke-virtual {p1, p0}, Lcom/android/launcher3/bb;->h(Landroid/graphics/Bitmap;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static synthetic lambda$QPFSeCGqsiN7T8ra0brAh5Ravf4(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->b(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V

    return-void
.end method

.method public static synthetic lambda$zQ2-VULZKA0cwzDGuyVZYlTsXa4(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->a(Ljava/util/ArrayList;Lcom/android/launcher3/LauncherModel$b;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 8

    .line 43
    monitor-enter p2

    .line 44
    :try_start_0
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v0

    const-string v1, "MimikkoAllAppIconUpdate#execute#allapp"

    .line 45
    invoke-static {v1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 46
    iget-object p3, p3, Lcom/android/launcher3/b;->pg:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/ArrayList;

    .line 47
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    .line 48
    iget-object v3, v2, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    iget-object v4, v2, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, v3, v4}, Lcom/android/launcher3/t;->a(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v2, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    const-string v1, "MimikkoAllAppIconUpdate#execute#allapp"

    .line 50
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "apps.size="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bhr;->af(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "MimikkoAllAppIconUpdate#execute#allshortcut"

    .line 51
    invoke-static {v1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 53
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 54
    iget-object v3, p2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v3}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/aa;

    .line 55
    instance-of v5, v4, Lcom/android/launcher3/af;

    if-eqz v5, :cond_1

    .line 56
    move-object v5, v4

    check-cast v5, Lcom/android/launcher3/af;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 57
    :cond_1
    instance-of v5, v4, Lcom/android/launcher3/bb;

    if-nez v5, :cond_2

    goto :goto_1

    .line 60
    :cond_2
    move-object v5, v4

    check-cast v5, Lcom/android/launcher3/bb;

    .line 61
    iget v6, v5, Lcom/android/launcher3/bb;->ze:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_3

    .line 62
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->c(Landroid/content/Context;Lcom/android/launcher3/bb;)V

    goto :goto_2

    .line 63
    :cond_3
    iget v6, v4, Lcom/android/launcher3/aa;->ze:I

    if-nez v6, :cond_4

    const/4 v4, 0x0

    .line 64
    invoke-virtual {v0, v5, v4}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    goto :goto_2

    .line 65
    :cond_4
    iget v4, v4, Lcom/android/launcher3/aa;->ze:I

    const/4 v6, 0x6

    if-ne v4, v6, :cond_5

    .line 66
    invoke-virtual {p1}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v5}, Lcom/android/launcher3/LauncherModel;->a(Landroid/content/Context;Lcom/android/launcher3/bb;)Z

    .line 68
    :cond_5
    :goto_2
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    const-string p1, "MimikkoAllAppIconUpdate#execute#allshortcut"

    .line 70
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 71
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->b(Ljava/util/ArrayList;Landroid/os/UserHandle;)V

    .line 72
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$c$QPFSeCGqsiN7T8ra0brAh5Ravf4;

    invoke-direct {p1, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$c$QPFSeCGqsiN7T8ra0brAh5Ravf4;-><init>(Ljava/util/ArrayList;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 75
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    .line 76
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$c$zQ2-VULZKA0cwzDGuyVZYlTsXa4;

    invoke-direct {p1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$c$zQ2-VULZKA0cwzDGuyVZYlTsXa4;-><init>(Ljava/util/ArrayList;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->a(Lcom/android/launcher3/LauncherModel$a;)V

    .line 78
    :cond_7
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->cqQ:Ljava/lang/Runnable;

    if-eqz p1, :cond_8

    .line 82
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->cqQ:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_8
    return-void

    :catchall_0
    move-exception p1

    .line 78
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public z(Ljava/lang/Runnable;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->cqQ:Ljava/lang/Runnable;

    return-void
.end method

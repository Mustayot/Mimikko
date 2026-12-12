.class public Lcom/android/launcher3/notification/b;
.super Ljava/lang/Object;
.source "NotificationInfo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final afP:Lcom/android/launcher3/util/u;

.field public final afQ:Ljava/lang/String;

.field public final afR:Landroid/app/PendingIntent;

.field public final afS:Z

.field public final afT:Z

.field private afU:I

.field private afV:Z

.field private mBadgeIcon:I

.field private mIconDrawable:Landroid/graphics/drawable/Drawable;

.field public final text:Ljava/lang/CharSequence;

.field public final title:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/service/notification/StatusBarNotification;)V
    .locals 5

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {p2}, Lcom/android/launcher3/util/u;->d(Landroid/service/notification/StatusBarNotification;)Lcom/android/launcher3/util/u;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/notification/b;->afP:Lcom/android/launcher3/util/u;

    .line 65
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    .line 66
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v0

    .line 67
    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.title"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/notification/b;->title:Ljava/lang/CharSequence;

    .line 68
    iget-object v1, v0, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    const-string v2, "android.text"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/notification/b;->text:Ljava/lang/CharSequence;

    .line 70
    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v1, :cond_0

    .line 71
    invoke-virtual {v0}, Landroid/app/Notification;->getBadgeIconType()I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/notification/b;->mBadgeIcon:I

    .line 75
    :cond_0
    iget v1, p0, Lcom/android/launcher3/notification/b;->mBadgeIcon:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/app/Notification;->getLargeIcon()Landroid/graphics/drawable/Icon;

    move-result-object v1

    :goto_0
    const/4 v3, 0x0

    if-nez v1, :cond_3

    .line 78
    invoke-virtual {v0}, Landroid/app/Notification;->getSmallIcon()Landroid/graphics/drawable/Icon;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 83
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 86
    :cond_2
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v1

    iget v1, v1, Landroid/app/Notification;->color:I

    iput v1, p0, Lcom/android/launcher3/notification/b;->afU:I

    .line 87
    iput-boolean v3, p0, Lcom/android/launcher3/notification/b;->afV:Z

    goto :goto_1

    .line 90
    :cond_3
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 91
    iput-boolean v2, p0, Lcom/android/launcher3/notification/b;->afV:Z

    .line 93
    :goto_1
    iget-object v1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_4

    .line 94
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 95
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object p1

    .line 96
    invoke-virtual {p2}, Landroid/service/notification/StatusBarNotification;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-direct {v1, v4, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 97
    iput v3, p0, Lcom/android/launcher3/notification/b;->mBadgeIcon:I

    .line 99
    :cond_4
    iget-object p1, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    iput-object p1, p0, Lcom/android/launcher3/notification/b;->afR:Landroid/app/PendingIntent;

    .line 100
    iget p1, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_5

    const/4 p1, 0x1

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lcom/android/launcher3/notification/b;->afS:Z

    .line 101
    iget p1, v0, Landroid/app/Notification;->flags:I

    and-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_6

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    iput-boolean v2, p0, Lcom/android/launcher3/notification/b;->afT:Z

    return-void
.end method


# virtual methods
.method public g(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 126
    iget-boolean v0, p0, Lcom/android/launcher3/notification/b;->afV:Z

    if-eqz v0, :cond_0

    .line 128
    iget-object p1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    return-object p1

    .line 130
    :cond_0
    iget v0, p0, Lcom/android/launcher3/notification/b;->afU:I

    invoke-static {p1, v0, p2}, Lcom/android/launcher3/graphics/IconPalette;->resolveContrastColor(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/notification/b;->afU:I

    .line 131
    iget-object p1, p0, Lcom/android/launcher3/notification/b;->mIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 p2, 0x0

    .line 134
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 135
    iget p2, p0, Lcom/android/launcher3/notification/b;->afU:I

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    return-object p1
.end method

.method public oJ()Z
    .locals 1

    .line 140
    iget-boolean v0, p0, Lcom/android/launcher3/notification/b;->afV:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 106
    iget-object v0, p0, Lcom/android/launcher3/notification/b;->afR:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 111
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    .line 110
    invoke-static {p1, v3, v3, v1, v2}, Landroid/app/ActivityOptions;->makeClipRevealAnimation(Landroid/view/View;IIII)Landroid/app/ActivityOptions;

    move-result-object v1

    .line 111
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    .line 113
    :try_start_0
    iget-object v2, p0, Lcom/android/launcher3/notification/b;->afR:Landroid/app/PendingIntent;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 114
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/notification/b;->afR:Landroid/app/PendingIntent;

    invoke-virtual {v1, p1, v2}, Ldef/he;->a(Landroid/view/View;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 116
    invoke-virtual {p1}, Landroid/app/PendingIntent$CanceledException;->printStackTrace()V

    .line 118
    :goto_0
    iget-boolean p1, p0, Lcom/android/launcher3/notification/b;->afS:Z

    if-eqz p1, :cond_1

    .line 119
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jf()Lcom/android/launcher3/popup/a;

    move-result-object p1

    iget-object v1, p0, Lcom/android/launcher3/notification/b;->afQ:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/popup/a;->cancelNotification(Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x2

    .line 121
    invoke-static {v0, p1}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;I)V

    return-void
.end method

.method public rP()Z
    .locals 3

    .line 146
    iget-boolean v0, p0, Lcom/android/launcher3/notification/b;->afV:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/notification/b;->mBadgeIcon:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/notification/b;->afV:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/notification/b;->mBadgeIcon:I

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

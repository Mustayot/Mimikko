.class Lcom/android/launcher3/InstallShortcutReceiver$a;
.super Lorg/json/JSONObject;
.source "InstallShortcutReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/InstallShortcutReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field public final yk:Landroid/content/Intent;

.field public final yl:Landroid/os/UserHandle;


# direct methods
.method private constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 576
    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "intent.launch"

    .line 577
    invoke-virtual {p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$a;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$a;->yk:Landroid/content/Intent;

    const-string p1, "userHandle"

    .line 578
    invoke-virtual {p0, p1}, Lcom/android/launcher3/InstallShortcutReceiver$a;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p2}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p1

    const-string p2, "userHandle"

    .line 579
    invoke-virtual {p0, p2}, Lcom/android/launcher3/InstallShortcutReceiver$a;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/compat/s;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object p1

    goto :goto_0

    .line 580
    :cond_0
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    .line 581
    iget-object p1, p0, Lcom/android/launcher3/InstallShortcutReceiver$a;->yl:Landroid/os/UserHandle;

    if-eqz p1, :cond_1

    return-void

    .line 582
    :cond_1
    new-instance p1, Lorg/json/JSONException;

    const-string p2, "Invalid user"

    invoke-direct {p1, p2}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic constructor <init>(Ljava/lang/String;Landroid/content/Context;Lcom/android/launcher3/InstallShortcutReceiver$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 571
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/InstallShortcutReceiver$a;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.class public Lcom/mimikko/mimikkoui/eyeshield/c;
.super Ljava/lang/Object;
.source "EyeShieldManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/eyeshield/c$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EyeShieldManager"

.field private static final bVt:I


# instance fields
.field private bVu:Landroid/view/WindowManager;

.field private bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

.field private bVw:Landroid/util/SparseIntArray;

.field private bVx:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/16 v0, 0x7f6

    goto :goto_0

    :cond_0
    const/16 v0, 0x7d6

    :goto_0
    sput v0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVt:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVx:Ljava/lang/Boolean;

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_color_0:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_color_1:I

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_color_2:I

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_color_3:I

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;I)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVw:Landroid/util/SparseIntArray;

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$f;->eyes_shield_temp_color_0:I

    invoke-virtual {v0, p2, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p2

    .line 129
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setColor(I)V

    return-void
.end method

.method public static abP()Lcom/mimikko/mimikkoui/eyeshield/c;
    .locals 1

    .line 53
    sget-object v0, Lcom/mimikko/mimikkoui/eyeshield/c$a;->bVy:Lcom/mimikko/mimikkoui/eyeshield/c;

    return-object v0
.end method

.method private dE(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 161
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 162
    invoke-static {p1, v1, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 165
    new-instance v2, Landroid/support/v4/app/NotificationCompat$Builder;

    const-string v3, "mimikkoui"

    invoke-direct {v2, p1, v3}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 167
    invoke-virtual {v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setOngoing(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/eyeshield/d$h;->ic_launcher_48dp:I

    .line 168
    invoke-virtual {v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_notify_title:I

    .line 169
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_notify_content:I

    .line 170
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    .line 171
    invoke-virtual {v2, v0}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v1}, Landroid/support/v4/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "notification"

    .line 175
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    if-eqz p1, :cond_0

    const v1, 0x314ae

    .line 177
    invoke-virtual {v0}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_0
    return-void
.end method

.method private dF(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "notification"

    .line 183
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    if-eqz p1, :cond_0

    const v0, 0x314ae

    .line 185
    invoke-virtual {p1, v0}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public abQ()Z
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public c(Landroid/content/Context;F)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    if-eqz v0, :cond_0

    .line 153
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setMaskAlpha(F)V

    .line 155
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_eye_shield_brightness"

    .line 156
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 157
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public dA(Landroid/content/Context;)Landroid/view/WindowManager;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVu:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "window"

    .line 107
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVu:Landroid/view/WindowManager;

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVu:Landroid/view/WindowManager;

    return-object p1
.end method

.method public dB(Landroid/content/Context;)I
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 113
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_eye_shield_temp_mode"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public dC(Landroid/content/Context;)F
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 133
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_eye_shield_strength"

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public dD(Landroid/content/Context;)F
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 147
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "key_eye_shield_brightness"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public dG(Landroid/content/Context;)Z
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVx:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 191
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->dG(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVx:Ljava/lang/Boolean;

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVx:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public dy(Landroid/content/Context;)V
    .locals 5

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    if-nez v0, :cond_2

    .line 63
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    .line 64
    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    .line 65
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dG(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    add-int/2addr v1, v0

    .line 66
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v2

    .line 67
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v3}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 68
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v4

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 69
    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 70
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dG(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    neg-int v0, v0

    :goto_1
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 71
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVt:I

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->type:I

    const v0, 0x800033

    .line 72
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v0, -0x3

    .line 73
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->format:I

    const v0, 0x90718

    .line 74
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 81
    new-instance v0, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-direct {v0, p1}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dB(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/eyeshield/c;->a(Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;I)V

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dC(Landroid/content/Context;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setColorAlpha(F)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dD(Landroid/content/Context;)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setMaskAlpha(F)V

    .line 85
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {p1, v3}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setWindowLayoutParams(Landroid/view/WindowManager$LayoutParams;)V

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-interface {v2, p1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public dz(Landroid/content/Context;)V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/c;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object p1

    .line 95
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "EyeShieldManager"

    const-string v1, "removeFloatWindowView"

    .line 97
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 p1, 0x0

    .line 99
    iput-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    :cond_0
    return-void
.end method

.method public e(Landroid/content/Context;F)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 138
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    if-eqz v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-virtual {v0, p2}, Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;->setColorAlpha(F)V

    .line 141
    :cond_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_eye_shield_strength"

    .line 142
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public q(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 118
    invoke-static {p1}, Lcom/mimikko/mimikkoui/eyeshield/e;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "key_eye_shield_temp_mode"

    .line 119
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 120
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    iget-object p1, p0, Lcom/mimikko/mimikkoui/eyeshield/c;->bVv:Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/eyeshield/c;->a(Lcom/mimikko/mimikkoui/eyeshield/ui/EyeShieldView;I)V

    return-void
.end method

.class Lcom/android/launcher3/SettingsActivity$a;
.super Lcom/android/launcher3/util/z$a;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final Ih:Lcom/android/launcher3/views/ButtonPreference;

.field private final Ii:Landroid/content/ContentResolver;

.field private final Ij:Landroid/app/FragmentManager;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/views/ButtonPreference;Landroid/content/ContentResolver;Landroid/app/FragmentManager;)V
    .locals 0

    .line 169
    invoke-direct {p0, p2}, Lcom/android/launcher3/util/z$a;-><init>(Landroid/content/ContentResolver;)V

    .line 170
    iput-object p1, p0, Lcom/android/launcher3/SettingsActivity$a;->Ih:Lcom/android/launcher3/views/ButtonPreference;

    .line 171
    iput-object p2, p0, Lcom/android/launcher3/SettingsActivity$a;->Ii:Landroid/content/ContentResolver;

    .line 172
    iput-object p3, p0, Lcom/android/launcher3/SettingsActivity$a;->Ij:Landroid/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public ah(Z)V
    .locals 5

    if-eqz p1, :cond_0

    .line 177
    sget v0, Lcom/android/launcher3/ba$q;->icon_badging_desc_on:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/android/launcher3/ba$q;->icon_badging_desc_off:I

    :goto_0
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    .line 182
    iget-object p1, p0, Lcom/android/launcher3/SettingsActivity$a;->Ii:Landroid/content/ContentResolver;

    const-string v2, "enabled_notification_listeners"

    .line 183
    invoke-static {p1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 184
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/android/launcher3/SettingsActivity$a;->Ih:Lcom/android/launcher3/views/ButtonPreference;

    .line 185
    invoke-virtual {v3}, Lcom/android/launcher3/views/ButtonPreference;->getContext()Landroid/content/Context;

    move-result-object v3

    const-class v4, Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_1

    .line 187
    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 188
    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    const/4 v1, 0x0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    .line 190
    sget v0, Lcom/android/launcher3/ba$q;->title_missing_notification_access:I

    .line 193
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/SettingsActivity$a;->Ih:Lcom/android/launcher3/views/ButtonPreference;

    xor-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Lcom/android/launcher3/views/ButtonPreference;->aS(Z)V

    .line 194
    iget-object p1, p0, Lcom/android/launcher3/SettingsActivity$a;->Ih:Lcom/android/launcher3/views/ButtonPreference;

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    move-object v1, p0

    :goto_2
    invoke-virtual {p1, v1}, Lcom/android/launcher3/views/ButtonPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 195
    iget-object p1, p0, Lcom/android/launcher3/SettingsActivity$a;->Ih:Lcom/android/launcher3/views/ButtonPreference;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/views/ButtonPreference;->setSummary(I)V

    return-void
.end method

.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 2

    .line 201
    new-instance p1, Lcom/android/launcher3/SettingsActivity$NotificationAccessConfirmation;

    invoke-direct {p1}, Lcom/android/launcher3/SettingsActivity$NotificationAccessConfirmation;-><init>()V

    iget-object v0, p0, Lcom/android/launcher3/SettingsActivity$a;->Ij:Landroid/app/FragmentManager;

    const-string v1, "notification_access"

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/SettingsActivity$NotificationAccessConfirmation;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

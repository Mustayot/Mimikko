.class Lcom/android/launcher3/SettingsActivity$b;
.super Lcom/android/launcher3/util/z$b;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private final Im:Landroid/preference/Preference;


# direct methods
.method public constructor <init>(Landroid/preference/Preference;Landroid/content/ContentResolver;)V
    .locals 0

    .line 144
    invoke-direct {p0, p2}, Lcom/android/launcher3/util/z$b;-><init>(Landroid/content/ContentResolver;)V

    .line 145
    iput-object p1, p0, Lcom/android/launcher3/SettingsActivity$b;->Im:Landroid/preference/Preference;

    return-void
.end method


# virtual methods
.method public ah(Z)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/android/launcher3/SettingsActivity$b;->Im:Landroid/preference/Preference;

    invoke-virtual {v0, p1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 151
    iget-object v0, p0, Lcom/android/launcher3/SettingsActivity$b;->Im:Landroid/preference/Preference;

    if-eqz p1, :cond_0

    sget p1, Lcom/android/launcher3/ba$q;->allow_rotation_desc:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/android/launcher3/ba$q;->allow_rotation_blocked_desc:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/preference/Preference;->setSummary(I)V

    return-void
.end method

.class Lcom/mimikko/schedule/activity/ScheduleActivity$1;
.super Landroid/support/v4/app/FragmentPagerAdapter;
.source "ScheduleActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/activity/ScheduleActivity;->awJ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/activity/ScheduleActivity;Landroid/support/v4/app/FragmentManager;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$1;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-direct {p0, p2}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/16 v0, 0x1c

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .locals 4

    .line 189
    new-instance v0, Ldef/bkn;

    invoke-direct {v0}, Ldef/bkn;-><init>()V

    .line 190
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "index"

    .line 191
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 192
    invoke-virtual {v0, v1}, Ldef/bkn;->setArguments(Landroid/os/Bundle;)V

    .line 193
    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$1;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {v1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->a(Lcom/mimikko/schedule/activity/ScheduleActivity;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    const-string v1, "ScheduleActivity"

    .line 194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fragment "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " , position "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

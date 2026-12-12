.class Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;
.super Ljava/lang/Object;
.source "AlarmScreenActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/activity/AlarmScreenActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "AlarmScreenActivity"

    .line 52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mAutoFinish...mBundle="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-static {v2}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->a(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lcom/mimikko/schedule/activity/AlarmScreenActivity$1;->dca:Lcom/mimikko/schedule/activity/AlarmScreenActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/AlarmScreenActivity;->b(Lcom/mimikko/schedule/activity/AlarmScreenActivity;)V

    return-void
.end method

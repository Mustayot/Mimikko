.class public Lcom/android/launcher3/util/q$a;
.super Ljava/lang/Object;
.source "ManagedProfileHeuristic.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/util/q;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field final amL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;"
        }
    .end annotation
.end field

.field final amM:J

.field final amN:J

.field final amO:Ljava/lang/String;

.field final amP:Landroid/content/SharedPreferences;

.field final amQ:Z

.field final amR:Lcom/android/launcher3/q;

.field amS:Z

.field final yl:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/launcher3/model/c;)V
    .locals 4

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/util/q$a;->amL:Ljava/util/ArrayList;

    .line 118
    iput-object p2, p0, Lcom/android/launcher3/util/q$a;->yl:Landroid/os/UserHandle;

    .line 120
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object v0

    .line 121
    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/launcher3/util/q$a;->amM:J

    .line 122
    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getUserCreationTime(Landroid/os/UserHandle;)J

    move-result-wide v0

    const-wide/32 v2, 0x1b77400

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/launcher3/util/q$a;->amN:J

    .line 124
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "user_folder_"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/android/launcher3/util/q$a;->amM:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/util/q$a;->amO:Ljava/lang/String;

    .line 125
    invoke-static {p1}, Lcom/android/launcher3/util/q;->aR(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/util/q$a;->amP:Landroid/content/SharedPreferences;

    .line 127
    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amP:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/android/launcher3/util/q$a;->amO:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/util/q$a;->amQ:Z

    const/4 p2, 0x0

    if-eqz p3, :cond_1

    .line 129
    iget-boolean v0, p0, Lcom/android/launcher3/util/q$a;->amQ:Z

    if-eqz v0, :cond_0

    .line 130
    iget-object p1, p0, Lcom/android/launcher3/util/q$a;->amP:Landroid/content/SharedPreferences;

    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amO:Ljava/lang/String;

    const-wide/16 v0, -0x1

    invoke-interface {p1, p2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    .line 131
    iget-object p3, p3, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    invoke-virtual {p3, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/q;

    iput-object p1, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    goto :goto_0

    .line 133
    :cond_0
    new-instance p3, Lcom/android/launcher3/q;

    invoke-direct {p3}, Lcom/android/launcher3/q;-><init>()V

    iput-object p3, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    .line 134
    iget-object p3, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    sget v0, Lcom/android/launcher3/ba$q;->work_folder_name:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    iput-object p1, p3, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    .line 135
    iget-object p1, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    const/4 p3, 0x2

    const/4 v0, 0x1

    invoke-virtual {p1, p3, v0, p2}, Lcom/android/launcher3/q;->a(IZLcom/android/launcher3/model/j;)V

    .line 136
    iput-boolean v0, p0, Lcom/android/launcher3/util/q$a;->amS:Z

    goto :goto_0

    .line 139
    :cond_1
    iput-object p2, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    :goto_0
    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/bb;Landroid/content/pm/LauncherActivityInfo;)Lcom/android/launcher3/aa;
    .locals 4

    .line 149
    invoke-virtual {p2}, Landroid/content/pm/LauncherActivityInfo;->getFirstInstallTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/launcher3/util/q$a;->amN:J

    cmp-long p2, v0, v2

    if-ltz p2, :cond_0

    return-object p1

    .line 153
    :cond_0
    iget-boolean p2, p0, Lcom/android/launcher3/util/q$a;->amQ:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 154
    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    if-nez p2, :cond_1

    return-object p1

    .line 160
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amL:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 165
    :cond_2
    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amL:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    iget-object p2, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Lcom/android/launcher3/q;->b(Lcom/android/launcher3/bb;Z)V

    .line 167
    iget-boolean p1, p0, Lcom/android/launcher3/util/q$a;->amS:Z

    if-eqz p1, :cond_3

    .line 168
    iput-boolean v1, p0, Lcom/android/launcher3/util/q$a;->amS:Z

    .line 169
    iget-object p1, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    return-object p1

    :cond_3
    return-object v0
.end method

.method public a(Lcom/android/launcher3/model/j;)V
    .locals 11

    .line 177
    iget-object v0, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 182
    iget-boolean v1, p0, Lcom/android/launcher3/util/q$a;->amQ:Z

    if-eqz v1, :cond_1

    .line 183
    iget-object v0, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    iget-object v0, v0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 186
    :cond_1
    iget-object v1, p0, Lcom/android/launcher3/util/q$a;->amL:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/launcher3/bb;

    add-int/lit8 v2, v0, 0x1

    .line 187
    iput v0, v4, Lcom/android/launcher3/bb;->zh:I

    .line 188
    iget-object v0, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    iget-wide v5, v0, Lcom/android/launcher3/q;->id:J

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v10}, Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V

    move v0, v2

    goto :goto_0

    .line 191
    :cond_2
    iget-boolean p1, p0, Lcom/android/launcher3/util/q$a;->amQ:Z

    if-eqz p1, :cond_3

    .line 193
    new-instance p1, Lcom/android/launcher3/ap;

    invoke-direct {p1}, Lcom/android/launcher3/ap;-><init>()V

    new-instance v0, Lcom/android/launcher3/util/q$a$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/util/q$a$1;-><init>(Lcom/android/launcher3/util/q$a;)V

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ap;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 204
    :cond_3
    iget-object p1, p0, Lcom/android/launcher3/util/q$a;->amP:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/util/q$a;->amO:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/launcher3/util/q$a;->amR:Lcom/android/launcher3/q;

    iget-wide v1, v1, Lcom/android/launcher3/q;->id:J

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_1
    return-void
.end method

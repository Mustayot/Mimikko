.class public Lcom/android/launcher3/aa;
.super Ljava/lang/Object;
.source "ItemInfo.java"


# static fields
.field public static final NO_ID:I = -0x1


# instance fields
.field public id:J

.field public spanX:I

.field public spanY:I

.field public tG:J

.field public tH:J

.field public tN:I

.field public tO:I

.field public title:Ljava/lang/CharSequence;

.field public xC:Ljava/lang/CharSequence;

.field public yl:Landroid/os/UserHandle;

.field public ze:I

.field public zf:I

.field public zg:I

.field public zh:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 37
    iput-wide v0, p0, Lcom/android/launcher3/aa;->id:J

    .line 55
    iput-wide v0, p0, Lcom/android/launcher3/aa;->tH:J

    .line 62
    iput-wide v0, p0, Lcom/android/launcher3/aa;->tG:J

    const/4 v0, -0x1

    .line 67
    iput v0, p0, Lcom/android/launcher3/aa;->tN:I

    .line 72
    iput v0, p0, Lcom/android/launcher3/aa;->tO:I

    const/4 v0, 0x1

    .line 77
    iput v0, p0, Lcom/android/launcher3/aa;->spanX:I

    .line 82
    iput v0, p0, Lcom/android/launcher3/aa;->spanY:I

    .line 87
    iput v0, p0, Lcom/android/launcher3/aa;->zf:I

    .line 92
    iput v0, p0, Lcom/android/launcher3/aa;->zg:I

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lcom/android/launcher3/aa;->zh:I

    .line 112
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    return-void
.end method

.method constructor <init>(Lcom/android/launcher3/aa;)V
    .locals 2

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 37
    iput-wide v0, p0, Lcom/android/launcher3/aa;->id:J

    .line 55
    iput-wide v0, p0, Lcom/android/launcher3/aa;->tH:J

    .line 62
    iput-wide v0, p0, Lcom/android/launcher3/aa;->tG:J

    const/4 v0, -0x1

    .line 67
    iput v0, p0, Lcom/android/launcher3/aa;->tN:I

    .line 72
    iput v0, p0, Lcom/android/launcher3/aa;->tO:I

    const/4 v0, 0x1

    .line 77
    iput v0, p0, Lcom/android/launcher3/aa;->spanX:I

    .line 82
    iput v0, p0, Lcom/android/launcher3/aa;->spanY:I

    .line 87
    iput v0, p0, Lcom/android/launcher3/aa;->zf:I

    .line 92
    iput v0, p0, Lcom/android/launcher3/aa;->zg:I

    const/4 v0, 0x0

    .line 97
    iput v0, p0, Lcom/android/launcher3/aa;->zh:I

    .line 116
    invoke-virtual {p0, p1}, Lcom/android/launcher3/aa;->c(Lcom/android/launcher3/aa;)V

    .line 118
    invoke-static {p0}, Lcom/android/launcher3/LauncherModel;->e(Lcom/android/launcher3/aa;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/ContentValues;)V
    .locals 2

    const-string v0, "itemType"

    .line 160
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/aa;->ze:I

    const-string v0, "container"

    .line 161
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/aa;->tH:J

    const-string v0, "screen"

    .line 162
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/aa;->tG:J

    const-string v0, "cellX"

    .line 163
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/aa;->tN:I

    const-string v0, "cellY"

    .line 164
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/aa;->tO:I

    const-string v0, "spanX"

    .line 165
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/aa;->spanX:I

    const-string v0, "spanY"

    .line 166
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/aa;->spanY:I

    const-string v0, "rank"

    .line 167
    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/aa;->zh:I

    return-void
.end method

.method public a(Lcom/android/launcher3/util/d;)V
    .locals 5

    .line 174
    iget-wide v0, p0, Lcom/android/launcher3/aa;->tG:J

    const-wide/16 v2, -0xc9

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 179
    invoke-virtual {p0, p1}, Lcom/android/launcher3/aa;->b(Lcom/android/launcher3/util/d;)V

    const-string v0, "profileId"

    .line 180
    iget-object v1, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->i(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/launcher3/util/d;

    return-void

    .line 176
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Screen id should not be EXTRA_EMPTY_SCREEN_ID"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Lcom/android/launcher3/util/d;)V
    .locals 3

    const-string v0, "itemType"

    .line 149
    iget v1, p0, Lcom/android/launcher3/aa;->ze:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "container"

    iget-wide v1, p0, Lcom/android/launcher3/aa;->tH:J

    .line 150
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "screen"

    iget-wide v1, p0, Lcom/android/launcher3/aa;->tG:J

    .line 151
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Long;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "cellX"

    iget v1, p0, Lcom/android/launcher3/aa;->tN:I

    .line 152
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "cellY"

    iget v1, p0, Lcom/android/launcher3/aa;->tO:I

    .line 153
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "spanX"

    iget v1, p0, Lcom/android/launcher3/aa;->spanX:I

    .line 154
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "spanY"

    iget v1, p0, Lcom/android/launcher3/aa;->spanY:I

    .line 155
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "rank"

    iget v1, p0, Lcom/android/launcher3/aa;->zh:I

    .line 156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    return-void
.end method

.method public c(Lcom/android/launcher3/aa;)V
    .locals 2

    .line 122
    iget-wide v0, p1, Lcom/android/launcher3/aa;->id:J

    iput-wide v0, p0, Lcom/android/launcher3/aa;->id:J

    .line 123
    iget v0, p1, Lcom/android/launcher3/aa;->tN:I

    iput v0, p0, Lcom/android/launcher3/aa;->tN:I

    .line 124
    iget v0, p1, Lcom/android/launcher3/aa;->tO:I

    iput v0, p0, Lcom/android/launcher3/aa;->tO:I

    .line 125
    iget v0, p1, Lcom/android/launcher3/aa;->spanX:I

    iput v0, p0, Lcom/android/launcher3/aa;->spanX:I

    .line 126
    iget v0, p1, Lcom/android/launcher3/aa;->spanY:I

    iput v0, p0, Lcom/android/launcher3/aa;->spanY:I

    .line 127
    iget v0, p1, Lcom/android/launcher3/aa;->zh:I

    iput v0, p0, Lcom/android/launcher3/aa;->zh:I

    .line 128
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tG:J

    iput-wide v0, p0, Lcom/android/launcher3/aa;->tG:J

    .line 129
    iget v0, p1, Lcom/android/launcher3/aa;->ze:I

    iput v0, p0, Lcom/android/launcher3/aa;->ze:I

    .line 130
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    iput-wide v0, p0, Lcom/android/launcher3/aa;->tH:J

    .line 131
    iget-object v0, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    iput-object v0, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    .line 132
    iget-object p1, p1, Lcom/android/launcher3/aa;->xC:Ljava/lang/CharSequence;

    iput-object p1, p0, Lcom/android/launcher3/aa;->xC:Ljava/lang/CharSequence;

    return-void
.end method

.method protected gH()Ljava/lang/String;
    .locals 3

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/launcher3/aa;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->ze:I

    .line 190
    invoke-static {v1}, Lcom/android/launcher3/al$d;->ag(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " container="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/launcher3/aa;->tH:J

    long-to-int v1, v1

    .line 191
    invoke-static {v1}, Lcom/android/launcher3/al$d;->af(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " screen="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/launcher3/aa;->tG:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " cell("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->tN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->tO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") span("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->spanX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->spanY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") minSpan("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->zf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->zg:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") rank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/aa;->zh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " user="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/aa;->title:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gK()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public iQ()Landroid/content/ComponentName;
    .locals 1

    .line 140
    invoke-virtual {p0}, Lcom/android/launcher3/aa;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/launcher3/aa;->gH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

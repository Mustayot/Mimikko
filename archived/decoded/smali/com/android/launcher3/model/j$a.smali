.class abstract Lcom/android/launcher3/model/j$a;
.super Ljava/lang/Object;
.source "ModelWriter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/model/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "a"
.end annotation


# instance fields
.field final synthetic aeG:Lcom/android/launcher3/model/j;

.field private final aeJ:[Ljava/lang/StackTraceElement;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/j;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 362
    new-instance p1, Ljava/lang/Throwable;

    invoke-direct {p1}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/model/j$a;->aeJ:[Ljava/lang/StackTraceElement;

    return-void
.end method


# virtual methods
.method protected a(Lcom/android/launcher3/aa;J)V
    .locals 9

    .line 367
    iget-object v0, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object v0, v0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v0

    .line 368
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object v2, p0, Lcom/android/launcher3/model/j$a;->aeJ:[Ljava/lang/StackTraceElement;

    invoke-static {v1, p2, p3, p1, v2}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/model/j;JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    .line 370
    iget-wide v1, p1, Lcom/android/launcher3/aa;->tH:J

    const-wide/16 v3, -0x65

    const-wide/16 v5, -0x64

    cmp-long v7, v1, v5

    if-eqz v7, :cond_0

    iget-wide v1, p1, Lcom/android/launcher3/aa;->tH:J

    cmp-long v7, v1, v3

    if-eqz v7, :cond_0

    .line 373
    iget-object v1, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object v1, v1, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v1, v1, Lcom/android/launcher3/model/c;->acW:Lcom/android/launcher3/util/n;

    iget-wide v7, p1, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {v1, v7, v8}, Lcom/android/launcher3/util/n;->containsKey(J)Z

    move-result v1

    if-nez v1, :cond_0

    .line 376
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "item: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " container being set to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, p1, Lcom/android/launcher3/aa;->tH:J

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", not in the list of folders"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ModelWriter"

    .line 378
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object p1, p1, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object p1, p1, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/aa;

    if-eqz p1, :cond_3

    .line 386
    iget-wide p2, p1, Lcom/android/launcher3/aa;->tH:J

    cmp-long v1, p2, v5

    if-eqz v1, :cond_1

    iget-wide p2, p1, Lcom/android/launcher3/aa;->tH:J

    cmp-long v1, p2, v3

    if-nez v1, :cond_3

    .line 389
    :cond_1
    iget p2, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 p3, 0x6

    if-eq p2, p3, :cond_2

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    .line 394
    :cond_2
    :pswitch_0
    iget-object p2, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object p2, p2, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object p2, p2, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 395
    iget-object p2, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object p2, p2, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object p2, p2, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 402
    :cond_3
    iget-object p2, p0, Lcom/android/launcher3/model/j$a;->aeG:Lcom/android/launcher3/model/j;

    iget-object p2, p2, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object p2, p2, Lcom/android/launcher3/model/c;->acT:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 404
    :cond_4
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

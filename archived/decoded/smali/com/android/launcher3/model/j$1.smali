.class Lcom/android/launcher3/model/j$1;
.super Ljava/lang/Object;
.source "ModelWriter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/j;->d(Lcom/android/launcher3/aa;JJII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic CS:Lcom/android/launcher3/aa;

.field final synthetic CU:[Ljava/lang/StackTraceElement;

.field final synthetic CX:Landroid/content/ContentResolver;

.field final synthetic aeF:Lcom/android/launcher3/util/d;

.field final synthetic aeG:Lcom/android/launcher3/model/j;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/j;Landroid/content/ContentResolver;Lcom/android/launcher3/util/d;Lcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iput-object p2, p0, Lcom/android/launcher3/model/j$1;->CX:Landroid/content/ContentResolver;

    iput-object p3, p0, Lcom/android/launcher3/model/j$1;->aeF:Lcom/android/launcher3/util/d;

    iput-object p4, p0, Lcom/android/launcher3/model/j$1;->CS:Lcom/android/launcher3/aa;

    iput-object p5, p0, Lcom/android/launcher3/model/j$1;->CU:[Ljava/lang/StackTraceElement;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 251
    iget-object v0, p0, Lcom/android/launcher3/model/j$1;->CX:Landroid/content/ContentResolver;

    sget-object v1, Lcom/android/launcher3/al$d;->CONTENT_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/android/launcher3/model/j$1;->aeF:Lcom/android/launcher3/util/d;

    iget-object v3, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iget-object v3, v3, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/util/d;->aO(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 253
    iget-object v0, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iget-object v0, v0, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    monitor-enter v0

    .line 254
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iget-object v2, p0, Lcom/android/launcher3/model/j$1;->CS:Lcom/android/launcher3/aa;

    iget-wide v2, v2, Lcom/android/launcher3/aa;->id:J

    iget-object v4, p0, Lcom/android/launcher3/model/j$1;->CS:Lcom/android/launcher3/aa;

    iget-object v5, p0, Lcom/android/launcher3/model/j$1;->CU:[Ljava/lang/StackTraceElement;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/launcher3/model/j;->a(Lcom/android/launcher3/model/j;JLcom/android/launcher3/aa;[Ljava/lang/StackTraceElement;)V

    .line 255
    iget-object v1, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iget-object v1, v1, Lcom/android/launcher3/model/j;->aei:Lcom/android/launcher3/model/c;

    iget-object v2, p0, Lcom/android/launcher3/model/j$1;->aeG:Lcom/android/launcher3/model/j;

    iget-object v2, v2, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/launcher3/model/j$1;->CS:Lcom/android/launcher3/aa;

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/launcher3/model/c;->a(Landroid/content/Context;Lcom/android/launcher3/aa;Z)V

    .line 256
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

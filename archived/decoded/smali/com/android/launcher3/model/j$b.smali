.class public Lcom/android/launcher3/model/j$b;
.super Lcom/android/launcher3/model/j$a;
.source "ModelWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/model/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "b"
.end annotation


# instance fields
.field final synthetic aeG:Lcom/android/launcher3/model/j;

.field private final aeK:Lcom/android/launcher3/aa;

.field private final aeL:Lcom/android/launcher3/util/d;

.field private final mItemId:J


# direct methods
.method public constructor <init>(Lcom/android/launcher3/model/j;Lcom/android/launcher3/aa;Lcom/android/launcher3/util/d;)V
    .locals 0

    .line 314
    iput-object p1, p0, Lcom/android/launcher3/model/j$b;->aeG:Lcom/android/launcher3/model/j;

    invoke-direct {p0, p1}, Lcom/android/launcher3/model/j$a;-><init>(Lcom/android/launcher3/model/j;)V

    .line 315
    iput-object p2, p0, Lcom/android/launcher3/model/j$b;->aeK:Lcom/android/launcher3/aa;

    .line 316
    iput-object p3, p0, Lcom/android/launcher3/model/j$b;->aeL:Lcom/android/launcher3/util/d;

    .line 317
    iget-wide p1, p2, Lcom/android/launcher3/aa;->id:J

    iput-wide p1, p0, Lcom/android/launcher3/model/j$b;->mItemId:J

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 322
    iget-wide v0, p0, Lcom/android/launcher3/model/j$b;->mItemId:J

    invoke-static {v0, v1}, Lcom/android/launcher3/al$d;->r(J)Landroid/net/Uri;

    move-result-object v0

    .line 323
    iget-object v1, p0, Lcom/android/launcher3/model/j$b;->aeG:Lcom/android/launcher3/model/j;

    iget-object v1, v1, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/android/launcher3/model/j$b;->aeL:Lcom/android/launcher3/util/d;

    iget-object v3, p0, Lcom/android/launcher3/model/j$b;->aeG:Lcom/android/launcher3/model/j;

    iget-object v3, v3, Lcom/android/launcher3/model/j;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/util/d;->aO(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 324
    iget-object v0, p0, Lcom/android/launcher3/model/j$b;->aeK:Lcom/android/launcher3/aa;

    iget-wide v1, p0, Lcom/android/launcher3/model/j$b;->mItemId:J

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/launcher3/model/j$b;->a(Lcom/android/launcher3/aa;J)V

    return-void
.end method

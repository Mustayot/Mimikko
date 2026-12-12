.class final Lcom/android/launcher3/util/k$7;
.super Lcom/android/launcher3/util/k;
.source "ItemInfoMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)Lcom/android/launcher3/util/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic amB:Lcom/android/launcher3/util/n;

.field final synthetic amC:Ljava/lang/Boolean;


# direct methods
.method constructor <init>(Lcom/android/launcher3/util/n;Ljava/lang/Boolean;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/android/launcher3/util/k$7;->amB:Lcom/android/launcher3/util/n;

    iput-object p2, p0, Lcom/android/launcher3/util/k$7;->amC:Ljava/lang/Boolean;

    invoke-direct {p0}, Lcom/android/launcher3/util/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z
    .locals 2

    .line 140
    iget-object p2, p0, Lcom/android/launcher3/util/k$7;->amB:Lcom/android/launcher3/util/n;

    iget-wide v0, p1, Lcom/android/launcher3/aa;->id:J

    iget-object p1, p0, Lcom/android/launcher3/util/k$7;->amC:Ljava/lang/Boolean;

    invoke-virtual {p2, v0, v1, p1}, Lcom/android/launcher3/util/n;->get(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

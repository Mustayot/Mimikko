.class Lcom/android/launcher3/model/h$10;
.super Ljava/lang/Object;
.source "LoaderResults.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/model/h;->a(JLjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/aa;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aek:Lcom/android/launcher3/model/h;


# direct methods
.method constructor <init>(Lcom/android/launcher3/model/h;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/android/launcher3/model/h$10;->aek:Lcom/android/launcher3/model/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I
    .locals 2

    .line 247
    iget-wide v0, p1, Lcom/android/launcher3/aa;->tH:J

    iget-wide p1, p2, Lcom/android/launcher3/aa;->tH:J

    invoke-static {v0, v1, p1, p2}, Lcom/android/launcher3/bf;->d(JJ)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 244
    check-cast p1, Lcom/android/launcher3/aa;

    check-cast p2, Lcom/android/launcher3/aa;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/model/h$10;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/aa;)I

    move-result p1

    return p1
.end method

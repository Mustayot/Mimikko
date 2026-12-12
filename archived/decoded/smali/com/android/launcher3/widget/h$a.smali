.class public Lcom/android/launcher3/widget/h$a;
.super Ljava/lang/Object;
.source "WidgetsListAdapter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/widget/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/widget/f;",
        ">;"
    }
.end annotation


# instance fields
.field private final apx:Lcom/android/launcher3/util/l;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 289
    new-instance v0, Lcom/android/launcher3/util/l;

    invoke-direct {v0}, Lcom/android/launcher3/util/l;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/widget/h$a;->apx:Lcom/android/launcher3/util/l;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/f;)I
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/android/launcher3/widget/h$a;->apx:Lcom/android/launcher3/util/l;

    iget-object p1, p1, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object p1, p1, Lcom/android/launcher3/model/l;->title:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object p2, p2, Lcom/android/launcher3/model/l;->title:Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/l;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 287
    check-cast p1, Lcom/android/launcher3/widget/f;

    check-cast p2, Lcom/android/launcher3/widget/f;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/widget/h$a;->a(Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/f;)I

    move-result p1

    return p1
.end method

.class public Lcom/android/launcher3/util/c;
.super Ljava/lang/Object;
.source "ComponentKeyMapper.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final alO:Lcom/android/launcher3/util/b;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/util/b;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/android/launcher3/util/c;->alO:Lcom/android/launcher3/util/b;

    return-void
.end method


# virtual methods
.method public g(Ljava/util/Map;)Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/android/launcher3/util/b;",
            "TT;>;)TT;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/android/launcher3/util/c;->alO:Lcom/android/launcher3/util/b;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getPackage()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/android/launcher3/util/c;->alO:Lcom/android/launcher3/util/b;

    iget-object v0, v0, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public sO()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/util/c;->alO:Lcom/android/launcher3/util/b;

    iget-object v0, v0, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/android/launcher3/util/c;->alO:Lcom/android/launcher3/util/b;

    invoke-virtual {v0}, Lcom/android/launcher3/util/b;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class Lcom/android/launcher3/allapps/search/b$1;
.super Ljava/lang/Object;
.source "DefaultAppSearchAlgorithm.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/allapps/search/b;->a(Ljava/lang/String;Lcom/android/launcher3/allapps/search/a$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic QN:Lcom/android/launcher3/allapps/search/a$a;

.field final synthetic QO:Ljava/util/ArrayList;

.field final synthetic QP:Lcom/android/launcher3/allapps/search/b;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/launcher3/allapps/search/b;Lcom/android/launcher3/allapps/search/a$a;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/android/launcher3/allapps/search/b$1;->QP:Lcom/android/launcher3/allapps/search/b;

    iput-object p2, p0, Lcom/android/launcher3/allapps/search/b$1;->QN:Lcom/android/launcher3/allapps/search/a$a;

    iput-object p3, p0, Lcom/android/launcher3/allapps/search/b$1;->val$query:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/launcher3/allapps/search/b$1;->QO:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/android/launcher3/allapps/search/b$1;->QN:Lcom/android/launcher3/allapps/search/a$a;

    iget-object v1, p0, Lcom/android/launcher3/allapps/search/b$1;->val$query:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/launcher3/allapps/search/b$1;->QO:Ljava/util/ArrayList;

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/allapps/search/a$a;->e(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

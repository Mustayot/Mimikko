.class Lcom/android/launcher3/popup/PopupPopulator$a;
.super Ljava/lang/Object;
.source "PopupPopulator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/PopupPopulator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private aik:Lcom/android/launcher3/notification/NotificationItemView;

.field private ail:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/notification/NotificationItemView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/notification/NotificationItemView;",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/b;",
            ">;)V"
        }
    .end annotation

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 266
    iput-object p1, p0, Lcom/android/launcher3/popup/PopupPopulator$a;->aik:Lcom/android/launcher3/notification/NotificationItemView;

    .line 267
    iput-object p2, p0, Lcom/android/launcher3/popup/PopupPopulator$a;->ail:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/android/launcher3/popup/PopupPopulator$a;->aik:Lcom/android/launcher3/notification/NotificationItemView;

    iget-object v1, p0, Lcom/android/launcher3/popup/PopupPopulator$a;->ail:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/notification/NotificationItemView;->p(Ljava/util/List;)V

    return-void
.end method

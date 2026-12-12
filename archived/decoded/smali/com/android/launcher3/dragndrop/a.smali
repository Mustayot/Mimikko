.class public abstract Lcom/android/launcher3/dragndrop/a;
.super Ljava/lang/Object;
.source "BaseItemDragListener.java"

# interfaces
.implements Landroid/view/View$OnDragListener;
.implements Lcom/android/launcher3/dragndrop/d$a;
.implements Lcom/android/launcher3/l;


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseItemDragListener"

.field private static final Uy:Ljava/lang/String; = "com.android.launcher3.drag_and_drop/"

.field public static final Uz:Ljava/lang/String; = "pin_item_drag_listener"


# instance fields
.field private final UA:Landroid/graphics/Rect;

.field private final UB:I

.field private final UC:I

.field private UD:J

.field private final mId:Ljava/lang/String;

.field protected pD:Lcom/android/launcher3/Launcher;

.field private zS:Lcom/android/launcher3/dragndrop/b;


# direct methods
.method public constructor <init>(Landroid/graphics/Rect;II)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/a;->UA:Landroid/graphics/Rect;

    .line 67
    iput p2, p0, Lcom/android/launcher3/dragndrop/a;->UB:I

    .line 68
    iput p3, p0, Lcom/android/launcher3/dragndrop/a;->UC:I

    .line 69
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/a;->mId:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    sget-object v0, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/a;->UA:Landroid/graphics/Rect;

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/a;->UB:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/a;->UC:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/a;->mId:Ljava/lang/String;

    return-void
.end method

.method private pi()V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    if-eqz v0, :cond_0

    .line 196
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const-string v1, "pin_item_drag_listener"

    .line 197
    invoke-virtual {v0, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 198
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/Launcher;->setIntent(Landroid/content/Intent;)V

    .line 201
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/android/launcher3/dragndrop/a$1;

    invoke-direct {v1, p0}, Lcom/android/launcher3/dragndrop/a$1;-><init>(Lcom/android/launcher3/dragndrop/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V
    .locals 2

    if-nez p3, :cond_0

    if-eqz p4, :cond_0

    .line 179
    iget-object p3, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p3}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p3

    if-eq p1, p3, :cond_1

    instance-of p3, p1, Lcom/android/launcher3/DeleteDropTarget;

    if-nez p3, :cond_1

    instance-of p1, p1, Lcom/android/launcher3/folder/Folder;

    if-nez p1, :cond_1

    .line 183
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    const/4 p3, 0x1

    const/16 v0, 0x1f4

    const/4 v1, 0x0

    invoke-virtual {p1, p3, v0, v1}, Lcom/android/launcher3/Launcher;->a(ZILjava/lang/Runnable;)V

    :cond_1
    if-nez p4, :cond_2

    const/4 p1, 0x0

    .line 188
    iput-boolean p1, p2, Lcom/android/launcher3/m$a;->wq:Z

    .line 190
    :cond_2
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/a;->pi()V

    return-void
.end method

.method public a(Lcom/android/launcher3/m$a;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 157
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    :cond_0
    return-void
.end method

.method protected a(Landroid/view/DragEvent;)Z
    .locals 8

    .line 113
    invoke-virtual {p1}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 114
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/a;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    new-instance v5, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {v5, v0, p1}, Landroid/graphics/Point;-><init>(II)V

    .line 120
    new-instance v7, Lcom/android/launcher3/dragndrop/d;

    invoke-direct {v7}, Lcom/android/launcher3/dragndrop/d;-><init>()V

    .line 121
    iput-object v5, v7, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    .line 122
    iput-object p0, v7, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    .line 129
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/a;->ph()Lcom/android/launcher3/widget/c;

    move-result-object v1

    new-instance v2, Landroid/graphics/Rect;

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->UA:Landroid/graphics/Rect;

    invoke-direct {v2, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget v3, p0, Lcom/android/launcher3/dragndrop/a;->UB:I

    iget v4, p0, Lcom/android/launcher3/dragndrop/a;->UC:I

    move-object v6, p0

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/widget/c;->a(Landroid/graphics/Rect;IILandroid/graphics/Point;Lcom/android/launcher3/l;Lcom/android/launcher3/dragndrop/d;)V

    .line 131
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/launcher3/dragndrop/a;->UD:J

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const-string p1, "BaseItemDragListener"

    const-string v0, "Someone started a dragAndDrop before us."

    .line 115
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1
.end method

.method public d(D)Z
    .locals 0

    .line 140
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jF()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public e(Lcom/android/launcher3/Launcher;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    .line 92
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jC()Lcom/android/launcher3/dragndrop/b;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/dragndrop/a;->zS:Lcom/android/launcher3/dragndrop/b;

    return-void
.end method

.method public getIntrinsicIconScaleFactor()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 2

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "com.android.launcher3.drag_and_drop/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/a;->mId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public i(Lcom/android/launcher3/m$a;)V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->setAlpha(F)V

    .line 150
    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    .line 151
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$f;->delete_target_hover_tint:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 150
    invoke-virtual {p1, v0}, Lcom/android/launcher3/dragndrop/DragView;->setColor(I)V

    return-void
.end method

.method public ip()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public iq()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 2

    .line 97
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->zS:Lcom/android/launcher3/dragndrop/b;

    if-nez p1, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 102
    invoke-virtual {p0, p2}, Lcom/android/launcher3/dragndrop/a;->a(Landroid/view/DragEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 105
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/a;->pi()V

    return v0

    .line 109
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/a;->zS:Lcom/android/launcher3/dragndrop/b;

    iget-wide v0, p0, Lcom/android/launcher3/dragndrop/a;->UD:J

    invoke-virtual {p1, v0, v1, p2}, Lcom/android/launcher3/dragndrop/b;->a(JLandroid/view/DragEvent;)Z

    move-result p1

    return p1

    .line 98
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/a;->pi()V

    return v0
.end method

.method protected abstract ph()Lcom/android/launcher3/widget/c;
.end method

.method public removeListener()V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    if-eqz v0, :cond_0

    .line 211
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    :cond_0
    return-void
.end method

.method protected writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/a;->UA:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->writeToParcel(Landroid/os/Parcel;I)V

    .line 81
    iget p2, p0, Lcom/android/launcher3/dragndrop/a;->UB:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget p2, p0, Lcom/android/launcher3/dragndrop/a;->UC:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object p2, p0, Lcom/android/launcher3/dragndrop/a;->mId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

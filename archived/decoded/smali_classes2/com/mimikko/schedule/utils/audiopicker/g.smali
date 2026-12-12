.class Lcom/mimikko/schedule/utils/audiopicker/g;
.super Ljava/lang/Object;
.source "FileLoaderCallbacks.java"

# interfaces
.implements Landroid/support/v4/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/support/v4/app/LoaderManager$LoaderCallbacks<",
        "Landroid/database/Cursor;",
        ">;"
    }
.end annotation


# static fields
.field public static final TYPE_AUDIO:I = 0x2


# instance fields
.field private ded:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private dee:Lcom/mimikko/schedule/utils/audiopicker/h;

.field private def:[Ljava/lang/String;

.field private deg:Landroid/support/v4/content/CursorLoader;

.field private deh:Ljava/lang/String;

.field private mType:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/mimikko/schedule/utils/audiopicker/h;I)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/mimikko/schedule/utils/audiopicker/g;-><init>(Landroid/content/Context;Lcom/mimikko/schedule/utils/audiopicker/h;I[Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/mimikko/schedule/utils/audiopicker/h;I[Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 33
    iput v0, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->mType:I

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->ded:Ljava/lang/ref/WeakReference;

    .line 44
    iput-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->dee:Lcom/mimikko/schedule/utils/audiopicker/h;

    .line 45
    iput p3, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->mType:I

    .line 46
    iput-object p4, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->def:[Ljava/lang/String;

    if-eqz p4, :cond_0

    .line 47
    array-length p1, p4

    if-lez p1, :cond_0

    .line 48
    invoke-direct {p0, p4}, Lcom/mimikko/schedule/utils/audiopicker/g;->n([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->deh:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private g(Landroid/database/Cursor;)V
    .locals 4

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 87
    invoke-interface {p1}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 88
    invoke-interface {p1, v2}, Landroid/database/Cursor;->moveToPosition(I)Z

    .line 91
    :cond_0
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 93
    new-instance v1, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-direct {v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;-><init>()V

    const-string v2, "_id"

    .line 94
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setId(J)V

    const-string v2, "title"

    .line 95
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setName(Ljava/lang/String;)V

    const-string v2, "_data"

    .line 96
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setPath(Ljava/lang/String;)V

    const-string v2, "_size"

    .line 97
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSize(J)V

    const-string v2, "date_added"

    .line 98
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setDate(J)V

    const-string v2, "duration"

    .line 100
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setDuration(J)V

    .line 103
    new-instance v2, Lcom/mimikko/schedule/utils/audiopicker/e;

    invoke-direct {v2}, Lcom/mimikko/schedule/utils/audiopicker/e;-><init>()V

    .line 104
    invoke-virtual {v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimikko/schedule/utils/audiopicker/i;->je(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimikko/schedule/utils/audiopicker/i;->jb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/e;->setName(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mimikko/schedule/utils/audiopicker/i;->je(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/schedule/utils/audiopicker/e;->setPath(Ljava/lang/String;)V

    .line 107
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 108
    invoke-virtual {v2, v1}, Lcom/mimikko/schedule/utils/audiopicker/e;->aX(Ljava/lang/Object;)V

    .line 109
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 111
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/schedule/utils/audiopicker/e;

    invoke-virtual {v2, v1}, Lcom/mimikko/schedule/utils/audiopicker/e;->aX(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 115
    :cond_2
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->dee:Lcom/mimikko/schedule/utils/audiopicker/h;

    if-eqz p1, :cond_3

    .line 116
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->dee:Lcom/mimikko/schedule/utils/audiopicker/h;

    invoke-interface {p1, v0}, Lcom/mimikko/schedule/utils/audiopicker/h;->onResult(Ljava/util/List;)V

    :cond_3
    return-void
.end method

.method private n([Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 123
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    if-nez v1, :cond_0

    .line 125
    aget-object v2, p1, v1

    const-string v3, "."

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const-string v2, "|\\."

    .line 127
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    aget-object v2, p1, v1

    const-string v3, "."

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 131
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ".+(\\."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")$"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Landroid/support/v4/content/Loader;Landroid/database/Cursor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    if-nez p2, :cond_0

    return-void

    .line 69
    :cond_0
    iget p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->mType:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 71
    :cond_1
    invoke-direct {p0, p2}, Lcom/mimikko/schedule/utils/audiopicker/g;->g(Landroid/database/Cursor;)V

    :goto_0
    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroid/support/v4/content/Loader;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroid/support/v4/content/Loader<",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation

    .line 54
    iget p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->mType:I

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 56
    :cond_0
    new-instance p1, Lcom/mimikko/schedule/utils/audiopicker/a;

    iget-object p2, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->ded:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->deg:Landroid/support/v4/content/CursorLoader;

    .line 61
    :goto_0
    iget-object p1, p0, Lcom/mimikko/schedule/utils/audiopicker/g;->deg:Landroid/support/v4/content/CursorLoader;

    return-object p1
.end method

.method public synthetic onLoadFinished(Landroid/support/v4/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 27
    check-cast p2, Landroid/database/Cursor;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/g;->a(Landroid/support/v4/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onLoaderReset(Landroid/support/v4/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/content/Loader<",
            "Landroid/database/Cursor;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

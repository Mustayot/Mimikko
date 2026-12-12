.class public Lcom/mimikko/mimikkoui/note/model/db/a;
.super Ldef/chr;
.source "DaoMaster.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/model/db/a$a;,
        Lcom/mimikko/mimikkoui/note/model/db/a$b;
    }
.end annotation


# static fields
.field public static final Dh:I = 0x5


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 45
    new-instance v0, Ldef/cii;

    invoke-direct {v0, p1}, Ldef/cii;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/note/model/db/a;-><init>(Ldef/cid;)V

    return-void
.end method

.method public constructor <init>(Ldef/cid;)V
    .locals 1

    const/4 v0, 0x5

    .line 49
    invoke-direct {p0, p1, v0}, Ldef/chr;-><init>(Ldef/cid;I)V

    .line 50
    const-class p1, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/a;->aW(Ljava/lang/Class;)V

    .line 51
    const-class p1, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/a;->aW(Ljava/lang/Class;)V

    return-void
.end method

.method public static I(Landroid/content/Context;Ljava/lang/String;)Lcom/mimikko/mimikkoui/note/model/db/b;
    .locals 1

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/db/a$a;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/a$a;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/model/db/a$a;->aYj()Ldef/cid;

    move-result-object p0

    .line 40
    new-instance p1, Lcom/mimikko/mimikkoui/note/model/db/a;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/note/model/db/a;-><init>(Ldef/cid;)V

    .line 41
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/model/db/a;->aor()Lcom/mimikko/mimikkoui/note/model/db/b;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/cid;Z)V
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->c(Ldef/cid;Z)V

    .line 25
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->c(Ldef/cid;Z)V

    return-void
.end method

.method public static b(Ldef/cid;Z)V
    .locals 0

    .line 30
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteContentEntityDao;->d(Ldef/cid;Z)V

    .line 31
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/NoteEntityDao;->d(Ldef/cid;Z)V

    return-void
.end method


# virtual methods
.method public a(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)Lcom/mimikko/mimikkoui/note/model/db/b;
    .locals 3

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/db/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/model/db/a;->ech:Ldef/cid;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/model/db/a;->ecr:Ljava/util/Map;

    invoke-direct {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/note/model/db/b;-><init>(Ldef/cid;Lorg/greenrobot/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V

    return-object v0
.end method

.method public aor()Lcom/mimikko/mimikkoui/note/model/db/b;
    .locals 4

    .line 55
    new-instance v0, Lcom/mimikko/mimikkoui/note/model/db/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/model/db/a;->ech:Ldef/cid;

    sget-object v2, Lorg/greenrobot/greendao/identityscope/IdentityScopeType;->Session:Lorg/greenrobot/greendao/identityscope/IdentityScopeType;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/model/db/a;->ecr:Ljava/util/Map;

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/note/model/db/b;-><init>(Ldef/cid;Lorg/greenrobot/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V

    return-object v0
.end method

.method public synthetic aos()Ldef/chs;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/model/db/a;->aor()Lcom/mimikko/mimikkoui/note/model/db/b;

    move-result-object v0

    return-object v0
.end method

.method public synthetic b(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)Ldef/chs;
    .locals 0

    .line 19
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/model/db/a;->a(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)Lcom/mimikko/mimikkoui/note/model/db/b;

    move-result-object p1

    return-object p1
.end method

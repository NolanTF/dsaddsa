.class public Lnet/robotmedia/billing/a/a;
.super Ljava/lang/Object;


# static fields
.field private static final b:[Ljava/lang/String;


# instance fields
.field a:Landroid/database/sqlite/SQLiteDatabase;

.field private c:Lnet/robotmedia/billing/a/b;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "productId"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "state"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "purchaseTime"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "developerPayload"

    aput-object v2, v0, v1

    sput-object v0, Lnet/robotmedia/billing/a/a;->b:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lnet/robotmedia/billing/a/b;

    invoke-direct {v0, p0, p1}, Lnet/robotmedia/billing/a/b;-><init>(Lnet/robotmedia/billing/a/a;Landroid/content/Context;)V

    iput-object v0, p0, Lnet/robotmedia/billing/a/a;->c:Lnet/robotmedia/billing/a/b;

    iget-object v0, p0, Lnet/robotmedia/billing/a/a;->c:Lnet/robotmedia/billing/a/b;

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lnet/robotmedia/billing/a/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method protected static final a(Landroid/database/Cursor;)Lnet/robotmedia/billing/a/c;
    .locals 3

    new-instance v0, Lnet/robotmedia/billing/a/c;

    invoke-direct {v0}, Lnet/robotmedia/billing/a/c;-><init>()V

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lnet/robotmedia/billing/a/d;->a(I)Lnet/robotmedia/billing/a/d;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    const/4 v1, 0x3

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lnet/robotmedia/billing/a/c;->g:J

    const/4 v1, 0x4

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lnet/robotmedia/billing/a/a;->c:Lnet/robotmedia/billing/a/b;

    invoke-virtual {v0}, Lnet/robotmedia/billing/a/b;->close()V

    return-void
.end method

.method public a(Lnet/robotmedia/billing/a/c;)V
    .locals 4

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "_id"

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "productId"

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "state"

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->f:Lnet/robotmedia/billing/a/d;

    invoke-virtual {v2}, Lnet/robotmedia/billing/a/d;->ordinal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "purchaseTime"

    iget-wide v2, p1, Lnet/robotmedia/billing/a/c;->g:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "developerPayload"

    iget-object v2, p1, Lnet/robotmedia/billing/a/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lnet/robotmedia/billing/a/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "purchases"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->replace(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    return-void
.end method

.method public b()Landroid/database/Cursor;
    .locals 8

    const/4 v3, 0x0

    iget-object v0, p0, Lnet/robotmedia/billing/a/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "purchases"

    sget-object v2, Lnet/robotmedia/billing/a/a;->b:[Ljava/lang/String;

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    move-object v7, v3

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public b(Lnet/robotmedia/billing/a/c;)V
    .locals 6

    iget-object v0, p0, Lnet/robotmedia/billing/a/a;->a:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "purchases"

    const-string v2, "_id=?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p1, Lnet/robotmedia/billing/a/c;->c:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

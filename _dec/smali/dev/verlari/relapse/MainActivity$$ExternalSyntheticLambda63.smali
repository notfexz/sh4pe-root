.class public final synthetic Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/verlari/relapse/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Ldev/verlari/relapse/MainActivity;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$0:Ldev/verlari/relapse/MainActivity;

    iput-boolean p2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    iput-boolean p3, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$0:Ldev/verlari/relapse/MainActivity;

    iget-boolean v1, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    iget-boolean v2, p0, Ldev/verlari/relapse/MainActivity$$ExternalSyntheticLambda63;->f$2:Z

    invoke-virtual {v0, v1, v2}, Ldev/verlari/relapse/MainActivity;->lambda$setSelinuxEnforcing$122$dev-verlari-relapse-MainActivity(ZZ)V

    return-void
.end method

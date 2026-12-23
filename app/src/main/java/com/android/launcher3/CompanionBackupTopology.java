package com.android.launcher3;

import android.database.sqlite.SQLiteDatabase;

import java.io.IOException;

/** Shares the launcher marker and transaction with the unchanged ordinary-only backup wire. */
final class CompanionBackupTopology {
    private CompanionBackupTopology() {}

    static DesktopStore.BackupTopology read(SQLiteDatabase db) throws IOException {
        return CompanionTopologyActivation.ENABLED ? readVerified(db) : null;
    }

    /** The DesktopStore already owns the complete read/apply transaction. */
    static DesktopStore.BackupTopology readVerified(SQLiteDatabase db) throws IOException {
        try {
            CompanionPageTopology.Snapshot state = new CompanionPageTopologyStore(db)
                    .readInCallerTransaction(CompanionPageTopology.MISSING);
            return state == null ? null : new DesktopStore.BackupTopology(
                    CompanionPageTopology.COMPANION, state.revision, state.legacyBackupOrder());
        } catch (RuntimeException unavailable) {
            throw new IOException("Companion topology is unavailable", unavailable);
        }
    }
}

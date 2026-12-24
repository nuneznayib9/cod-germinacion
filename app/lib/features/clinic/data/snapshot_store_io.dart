import 'dart:io';

import 'memory_snapshot.dart';
import 'snapshot_codec.dart';
import 'snapshot_store.dart';

export 'snapshot_store.dart';

class FileSnapshotStore implements SnapshotStore {
  FileSnapshotStore(this.file);

  final File file;

  @override
  bool get exists => file.existsSync();

  @override
  MemorySnapshot? read() {
    if (!exists) return null;
    try {
      return SnapshotCodec.decode(file.readAsStringSync());
    } catch (_) {
      return null;
    }
  }

  @override
  bool write(MemorySnapshot snapshot) {
    final backup = File('${file.path}.bak');
    try {
      final encoded = SnapshotCodec.encode(snapshot);
      if (file.existsSync()) file.copySync(backup.path);
      file.writeAsStringSync(encoded, flush: true);
      if (file.readAsStringSync() != encoded) {
        _restoreBackup(backup);
        return false;
      }
      if (backup.existsSync()) backup.deleteSync();
      return file.existsSync();
    } catch (_) {
      _restoreBackup(backup);
      return false;
    }
  }

  void _restoreBackup(File backup) {
    try {
      if (!backup.existsSync()) {
        if (file.existsSync()) file.deleteSync();
        return;
      }
      backup.copySync(file.path);
      backup.deleteSync();
    } catch (_) {
      // The caller already treats the write as failed.
    }
  }
}

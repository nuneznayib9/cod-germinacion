import 'memory_snapshot.dart';

/// Local snapshot file. [write] is true only after the bytes are on disk.
abstract class SnapshotStore {
  bool get exists;

  MemorySnapshot? read();

  bool write(MemorySnapshot snapshot);
}

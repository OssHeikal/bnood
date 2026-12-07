import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/project_photo_models.dart';
import '../../data/project_photos_api.dart';

typedef ProjectPhotosQuery = ({
  String projectId,
  String? itemId,
  String? stage,
});

final projectPhotosApiProvider = Provider<ProjectPhotosApi>((ref) {
  final api = ProjectPhotosApi();
  ref.onDispose(api.close);
  return api;
});

final projectPhotosProvider =
    AsyncNotifierProvider.family<ProjectPhotosNotifier, ProjectPhotosPage, ProjectPhotosQuery>(
      ProjectPhotosNotifier.new,
    );

class ProjectPhotosNotifier extends FamilyAsyncNotifier<ProjectPhotosPage, ProjectPhotosQuery> {
  @override
  Future<ProjectPhotosPage> build(ProjectPhotosQuery arg) {
    return ref.read(projectPhotosApiProvider).listProjectPhotos(
          projectId: arg.projectId,
          itemId: arg.itemId,
          stage: arg.stage,
        );
  }

  Future<void> refreshSilently() async {
    final previous = state.valueOrNull;
    if (previous != null) {
      state = AsyncValue<ProjectPhotosPage>.loading().copyWithPrevious(
        AsyncValue.data(previous),
      );
    }
    try {
      final next = await ref.read(projectPhotosApiProvider).listProjectPhotos(
            projectId: arg.projectId,
            itemId: arg.itemId,
            stage: arg.stage,
          );
      state = AsyncValue.data(next);
    } catch (error, stackTrace) {
      if (previous != null) {
        state = AsyncValue<ProjectPhotosPage>.error(error, stackTrace).copyWithPrevious(
          AsyncValue.data(previous),
        );
      } else {
        state = AsyncValue.error(error, stackTrace);
      }
    }
  }

  Future<void> deletePhotos(Iterable<String> ids) async {
    final api = ref.read(projectPhotosApiProvider);
    for (final id in ids) {
      await api.deletePhoto(id);
    }
    await refreshSilently();
  }
}
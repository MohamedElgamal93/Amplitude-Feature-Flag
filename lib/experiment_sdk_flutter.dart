import 'package:feature_flage_amplitude/experiment_client.dart';
import 'package:feature_flage_amplitude/integrations/experiment_analytics.dart';
import 'package:feature_flage_amplitude/types/experiment_config.dart';

final Map<String, ExperimentClient> instances = {};

// Experiment class is the initial main point of contact and responsible to construct ExperimentClient
class Experiment {
  /// Initialize basic ExperimentClient
  static ExperimentClient initialize({required String apiKey, ExperimentConfig? config}) {
    final instanceName = config?.instanceName;
    final instanceKey = '$instanceName.$apiKey';

    if (instances[instanceKey] == null) {
      instances[instanceKey] = ExperimentClient(apiKey: apiKey, config: config);
    }

    return instances[instanceKey]!;
  }

  /// Initialize ExperimentClient with Amplitude instance to handle exposure events
  static ExperimentClient initializeWithAmplitude({required String apiKey, ExperimentConfig? config}) {
    final trackExposureProvider = AnalyticsExposureTrackingProvider();

    final newConfig = (config ?? ExperimentConfig()).copyWith(exposureTrackingProvider: trackExposureProvider);

    return Experiment.initialize(apiKey: apiKey, config: newConfig);
  }
}

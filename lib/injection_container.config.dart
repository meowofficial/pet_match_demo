// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'application/app/stores/app_initialization_flow_store/app_initialization_flow_store.dart'
    as _i109;
import 'application/app/stores/app_initialization_flow_store/impl/app_initialization_flow_store_impl.dart'
    as _i143;
import 'application/app/use_cases/handle_app_launch/handle_app_launch.dart'
    as _i963;
import 'application/app/use_cases/handle_app_launch/impl/handle_app_launch_impl.dart'
    as _i307;
import 'application/app/use_cases/initialize_app_initialization_flow_store/impl/initialize_app_initialization_flow_store_impl.dart'
    as _i396;
import 'application/app/use_cases/initialize_app_initialization_flow_store/initialize_app_initialization_flow_store.dart'
    as _i585;
import 'application/app/use_cases/read_app_initialization_flow_state/impl/read_app_initialization_flow_state_impl.dart'
    as _i998;
import 'application/app/use_cases/read_app_initialization_flow_state/read_app_initialization_flow_state.dart'
    as _i321;
import 'application/app/use_cases/watch_app_initialization_flow_notification/impl/watch_app_initialization_flow_notification_impl.dart'
    as _i291;
import 'application/app/use_cases/watch_app_initialization_flow_notification/watch_app_initialization_flow_notification.dart'
    as _i848;
import 'application/app/use_cases/watch_app_initialization_flow_state/impl/watch_app_initialization_flow_state_impl.dart'
    as _i333;
import 'application/app/use_cases/watch_app_initialization_flow_state/watch_app_initialization_flow_state.dart'
    as _i997;
import 'application/core/repositories/api/questionnaire_api_repository/factories/api_question_dto_factory/api_question_dto_factory.dart'
    as _i399;
import 'application/core/repositories/api/questionnaire_api_repository/factories/api_question_dto_factory/impl/api_question_dto_factory_impl.dart'
    as _i524;
import 'application/core/repositories/api/questionnaire_api_repository/factories/api_question_option_dto_factory/api_question_option_dto_factory.dart'
    as _i72;
import 'application/core/repositories/api/questionnaire_api_repository/factories/api_question_option_dto_factory/impl/api_question_option_dto_factory_impl.dart'
    as _i641;
import 'application/core/repositories/api/questionnaire_api_repository/questionnaire_api_repository.dart'
    as _i607;
import 'application/intro/stores/intro_flow_store/impl/intro_flow_store_impl.dart'
    as _i110;
import 'application/intro/stores/intro_flow_store/intro_flow_store.dart'
    as _i787;
import 'application/intro/stores/user_store/impl/user_store_impl.dart' as _i96;
import 'application/intro/stores/user_store/user_store.dart' as _i458;
import 'application/intro/use_cases/acknowledge_questionnaire_intro/acknowledge_questionnaire_intro.dart'
    as _i618;
import 'application/intro/use_cases/acknowledge_questionnaire_intro/impl/acknowledge_questionnaire_intro_impl.dart'
    as _i272;
import 'application/intro/use_cases/acknowledge_welcome/acknowledge_welcome.dart'
    as _i589;
import 'application/intro/use_cases/acknowledge_welcome/impl/acknowledge_welcome_impl.dart'
    as _i878;
import 'application/intro/use_cases/bootstrap_intro_flow/bootstrap_intro_flow.dart'
    as _i324;
import 'application/intro/use_cases/bootstrap_intro_flow/impl/bootstrap_intro_flow_impl.dart'
    as _i1050;
import 'application/intro/use_cases/change_multiple_choice_question_option_selection/change_multiple_choice_question_option_selection.dart'
    as _i968;
import 'application/intro/use_cases/change_multiple_choice_question_option_selection/impl/change_multiple_choice_question_option_selection_impl.dart'
    as _i449;
import 'application/intro/use_cases/read_intro_flow_state/impl/read_intro_flow_state_impl.dart'
    as _i309;
import 'application/intro/use_cases/read_intro_flow_state/read_intro_flow_state.dart'
    as _i593;
import 'application/intro/use_cases/select_dynamic_option_question_option/impl/select_dynamic_option_question_option_impl.dart'
    as _i676;
import 'application/intro/use_cases/select_dynamic_option_question_option/select_dynamic_option_question_option.dart'
    as _i906;
import 'application/intro/use_cases/select_single_choice_question_option/impl/select_single_choice_question_option_impl.dart'
    as _i258;
import 'application/intro/use_cases/select_single_choice_question_option/select_single_choice_question_option.dart'
    as _i397;
import 'application/intro/use_cases/submit_question_answer/impl/submit_question_answer_impl.dart'
    as _i869;
import 'application/intro/use_cases/submit_question_answer/submit_question_answer.dart'
    as _i880;
import 'application/intro/use_cases/watch_intro_flow_state/impl/watch_intro_flow_state_impl.dart'
    as _i107;
import 'application/intro/use_cases/watch_intro_flow_state/watch_intro_flow_state.dart'
    as _i190;
import 'common/logger.dart' as _i542;
import 'common/uuid_generator.dart' as _i164;
import 'frameworks/infrastructure/core/api/export.dart' as _i852;
import 'frameworks/infrastructure/core/config/app_config.dart' as _i123;
import 'frameworks/infrastructure/core/dio/log_interceptor.dart' as _i741;
import 'frameworks/infrastructure/core/repositories/api/questionnaire_api_repository/questionnaire_api_repository_impl.dart'
    as _i462;
import 'frameworks/infrastructure/core/services/uuid_generator/uuid_generator_impl.dart'
    as _i151;
import 'injection_module.dart' as _i212;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectionModule = _$InjectionModule();
    gh.lazySingleton<_i72.ApiQuestionOptionDtoFactory>(
      () => const _i641.ApiQuestionOptionDtoFactoryImpl(),
    );
    gh.lazySingleton<_i458.UserStore>(() => _i96.UserStoreImpl());
    gh.lazySingleton<_i741.AppLogInterceptor>(
      () => injectionModule.logInterceptor(logger: gh<_i542.Logger>()),
    );
    gh.lazySingleton<_i109.AppInitializationFlowStore>(
      () => _i143.AppInitializationFlowStoreImpl(),
    );
    gh.lazySingleton<_i399.ApiQuestionDtoFactory>(
      () => _i524.ApiQuestionDtoFactoryImpl(
        apiQuestionOptionDtoFactory: gh<_i72.ApiQuestionOptionDtoFactory>(),
      ),
    );
    gh.lazySingleton<_i787.IntroFlowStore>(() => _i110.IntroFlowStoreImpl());
    gh.lazySingleton<_i593.ReadIntroFlowState>(
      () => _i309.ReadIntroFlowStateImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i997.WatchAppInitializationFlowState>(
      () => _i333.WatchAppInitializationFlowStateImpl(
        appInitializationFlowStore: gh<_i109.AppInitializationFlowStore>(),
      ),
    );
    gh.lazySingleton<_i164.UuidGenerator>(
      () => const _i151.UuidGeneratorImpl(),
    );
    gh.lazySingleton<_i906.SelectDynamicOptionQuestionOption>(
      () => _i676.SelectDynamicOptionQuestionOptionImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i963.HandleAppLaunch>(
      () => _i307.HandleAppLaunchImpl(
        appInitializationFlowStore: gh<_i109.AppInitializationFlowStore>(),
        introFlowStore: gh<_i787.IntroFlowStore>(),
        userStore: gh<_i458.UserStore>(),
        uuidGenerator: gh<_i164.UuidGenerator>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => injectionModule.dio(
        appConfig: gh<_i123.AppConfig>(),
        logInterceptor: gh<_i741.AppLogInterceptor>(),
      ),
      instanceName: 'Dio',
    );
    gh.lazySingleton<_i585.InitializeAppInitializationFlowStore>(
      () => _i396.InitializeAppInitializationFlowStoreImpl(
        appInitializationFlowStore: gh<_i109.AppInitializationFlowStore>(),
      ),
    );
    gh.lazySingleton<_i321.ReadAppInitializationFlowState>(
      () => _i998.ReadAppInitializationFlowStateImpl(
        appInitializationFlowStore: gh<_i109.AppInitializationFlowStore>(),
      ),
    );
    gh.lazySingleton<_i848.WatchAppInitializationFlowNotification>(
      () => _i291.WatchAppInitializationFlowNotificationImpl(
        appInitializationFlowStore: gh<_i109.AppInitializationFlowStore>(),
      ),
    );
    gh.lazySingleton<_i618.AcknowledgeQuestionnaireIntro>(
      () => _i272.AcknowledgeQuestionnaireIntroImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i589.AcknowledgeWelcome>(
      () => _i878.AcknowledgeWelcomeImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i190.WatchIntroFlowState>(
      () => _i107.WatchIntroFlowStateImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i397.SelectSingleChoiceQuestionOption>(
      () => _i258.SelectSingleChoiceQuestionOptionImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i968.ChangeMultipleChoiceQuestionOptionSelection>(
      () => _i449.ChangeMultipleChoiceQuestionOptionSelectionImpl(
        introFlowStore: gh<_i787.IntroFlowStore>(),
      ),
    );
    gh.lazySingleton<_i852.RestClient>(
      () => injectionModule.restClient(dio: gh<_i361.Dio>(instanceName: 'Dio')),
    );
    gh.lazySingleton<_i607.QuestionnaireApiRepository>(
      () => _i462.QuestionnaireApiRepositoryImpl(
        restClient: gh<_i852.RestClient>(),
      ),
    );
    gh.lazySingleton<_i880.SubmitQuestionAnswer>(
      () => _i869.SubmitQuestionAnswerImpl(
        apiQuestionDtoFactory: gh<_i399.ApiQuestionDtoFactory>(),
        introFlowStore: gh<_i787.IntroFlowStore>(),
        questionnaireApiRepository: gh<_i607.QuestionnaireApiRepository>(),
        userStore: gh<_i458.UserStore>(),
      ),
    );
    gh.lazySingleton<_i324.BootstrapIntroFlow>(
      () => _i1050.BootstrapIntroFlowImpl(
        apiQuestionDtoFactory: gh<_i399.ApiQuestionDtoFactory>(),
        introFlowStore: gh<_i787.IntroFlowStore>(),
        questionnaireApiRepository: gh<_i607.QuestionnaireApiRepository>(),
        userStore: gh<_i458.UserStore>(),
      ),
    );
    return this;
  }
}

class _$InjectionModule extends _i212.InjectionModule {}

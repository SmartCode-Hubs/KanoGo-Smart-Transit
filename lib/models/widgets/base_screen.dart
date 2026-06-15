import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';
import 'app_bar_widget.dart';
import 'loading_error_widgets.dart' as state_widgets;

/// Base screen widget for consistent screen structure across the app
class BaseScreen extends StatelessWidget {
  /// App bar settings
  final String? appBarTitle;
  final Widget? appBarTitleWidget;
  final List<Widget>? appBarActions;
  final Widget? appBarLeading;
  final bool showAppBarBackButton;
  final Color? appBarBackgroundColor;
  final bool showAppBar;
  final VoidCallback? onAppBarBackPressed;

  /// Body content
  final Widget? body;
  final List<Widget>? bodyChildren;
  final bool bodyScroll;
  final EdgeInsets? bodyPadding;
  final Color? bodyBackgroundColor;

  /// Loading and error states
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onRetry;

  /// Bottom navigation
  final Widget? bottomNavigationBar;

  /// Floating action button
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  /// Other
  final bool safeArea;
  final VoidCallback? onWillPop;
  final Color? statusBarColor;

  const BaseScreen({
    super.key,
    this.appBarTitle,
    this.appBarTitleWidget,
    this.appBarActions,
    this.appBarLeading,
    this.showAppBarBackButton = true,
    this.appBarBackgroundColor,
    this.showAppBar = true,
    this.onAppBarBackPressed,
    this.body,
    this.bodyChildren,
    this.bodyScroll = true,
    this.bodyPadding,
    this.bodyBackgroundColor,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.onRetry,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.safeArea = true,
    this.onWillPop,
    this.statusBarColor,
  });

  @override
  Widget build(BuildContext context) {
    Widget? mainBody;

    if (isLoading) {
      mainBody = const state_widgets.LoadingWidget(
        message: 'Loading...',
        isFullScreen: false,
      );
    } else if (hasError) {
      mainBody = state_widgets.ErrorWidget(
        message: errorMessage ?? 'An error occurred. Please try again.',
        onRetry: onRetry,
        isFullScreen: false,
      );
    } else if (body != null) {
      mainBody = body;
    } else if (bodyChildren != null) {
      mainBody = bodyScroll
          ? SingleChildScrollView(
              padding: bodyPadding ?? const EdgeInsets.all(AppSpacing.lg),
              child: Column(children: bodyChildren!),
            )
          : Padding(
              padding: bodyPadding ?? const EdgeInsets.all(AppSpacing.lg),
              child: Column(children: bodyChildren!),
            );
    }

    final scaffold = Scaffold(
      appBar: showAppBar
          ? AppBarWidget(
              title: appBarTitle,
              titleWidget: appBarTitleWidget,
              actions: appBarActions,
              leading: appBarLeading,
              showBackButton: showAppBarBackButton,
              backgroundColor: appBarBackgroundColor,
              onBackPressed: onAppBarBackPressed,
            )
          : null,
      body: Container(
        color: bodyBackgroundColor ?? Colors.grey.shade50,
        child: mainBody ?? const SizedBox.expand(),
      ),
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
    );

    Widget result = scaffold;

    if (safeArea) {
      result = SafeArea(child: result);
    }

    if (onWillPop != null) {
      result = WillPopScope(
        onWillPop: () async {
          onWillPop?.call();
          return true;
        },
        child: result,
      );
    }

    return result;
  }
}

/// Lightweight base screen for simple screens without much customization
class SimpleScreen extends StatelessWidget {
  final String? title;
  final Widget child;
  final bool showBackButton;
  final List<Widget>? actions;
  final VoidCallback? onBackPressed;
  final bool showAppBar;

  const SimpleScreen({
    super.key,
    this.title,
    required this.child,
    this.showBackButton = true,
    this.actions,
    this.onBackPressed,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showAppBar
          ? AppBarWidget(
              title: title,
              showBackButton: showBackButton,
              actions: actions,
              onBackPressed: onBackPressed,
            )
          : null,
      body: SafeArea(child: child),
    );
  }
}

/// Screen with centered content (useful for splash, onboarding, etc.)
class CenteredScreen extends StatelessWidget {
  final Widget child;
  final bool scrollable;
  final Color? backgroundColor;
  final EdgeInsets padding;

  const CenteredScreen({
    super.key,
    required this.child,
    this.scrollable = true,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);

    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.grey.shade50,
      body: scrollable
          ? SingleChildScrollView(
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                child: Center(child: content),
              ),
            )
          : Center(child: content),
    );
  }
}

/// Screen with form layout (optimized for form submission)
class FormScreen extends StatelessWidget {
  final String? title;
  final List<Widget> formFields;
  final Widget? submitButton;
  final String? submitButtonText;
  final VoidCallback? onSubmit;
  final bool showBackButton;
  final GlobalKey<FormState>? formKey;
  final EdgeInsets? contentPadding;

  const FormScreen({
    super.key,
    this.title,
    required this.formFields,
    this.submitButton,
    this.submitButtonText = 'Submit',
    this.onSubmit,
    this.showBackButton = true,
    this.formKey,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return SimpleScreen(
      title: title,
      showBackButton: showBackButton,
      child: SingleChildScrollView(
        padding: contentPadding ?? const EdgeInsets.all(AppSpacing.lg),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              ...formFields,
              const SizedBox(height: AppSpacing.xl),
              submitButton ??
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onSubmit,
                      child: Text(submitButtonText!),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tab-based screen
class TabbedScreen extends StatefulWidget {
  final String? title;
  final List<TabInfo> tabs;
  final bool showBackButton;
  final Color? tabBarBackgroundColor;
  final bool scrollTabs;

  const TabbedScreen({
    super.key,
    this.title,
    required this.tabs,
    this.showBackButton = true,
    this.tabBarBackgroundColor,
    this.scrollTabs = false,
  });

  @override
  State<TabbedScreen> createState() => _TabbedScreenState();
}

class _TabbedScreenState extends State<TabbedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: widget.title,
        showBackButton: widget.showBackButton,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: widget.scrollTabs,
          tabs: widget.tabs.map((tab) => Tab(text: tab.label)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: widget.tabs.map((tab) => tab.child).toList(),
      ),
    );
  }
}

class TabInfo {
  final String label;
  final Widget child;

  TabInfo({required this.label, required this.child});
}

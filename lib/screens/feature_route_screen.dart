import 'package:flutter/material.dart';

import '../data/mock_api.dart';
import '../data/route_catalog.dart';
import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';

class FeatureRouteScreen extends StatefulWidget {
  const FeatureRouteScreen({
    super.key,
    required this.spec,
    required this.currentPath,
    required this.queryParameters,
  });

  final RouteFeatureSpec spec;
  final String currentPath;
  final Map<String, String> queryParameters;

  @override
  State<FeatureRouteScreen> createState() => _FeatureRouteScreenState();
}

class _FeatureRouteScreenState extends State<FeatureRouteScreen> {
  final MockApi _mockApi = const MockApi();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _textController = TextEditingController();
  bool _toggleA = false;
  bool _toggleB = false;
  bool _loading = false;
  bool _showError = false;
  List<Map<String, String>> _results = const <Map<String, String>>[];

  @override
  void initState() {
    super.initState();
    if (widget.spec.pathPattern == '/daily/youtube-results') {
      _runLoading();
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _runLoading() async {
    setState(() {
      _loading = true;
      _showError = false;
      _results = const <Map<String, String>>[];
    });
    try {
      final bool forceError = widget.queryParameters['error'] == '1';
      final String query = widget.queryParameters['q'] ?? 'sample';
      final List<Map<String, String>> data = await _mockApi.loadYouTubeResults(
        query: query,
        forceError: forceError,
      );
      if (!mounted) return;
      setState(() {
        _loading = false;
        _showError = false;
        _results = data;
      });
    } on StateError {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _showError = true;
      });
    }
  }

  void _showDialogAction() {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text('${widget.spec.title} 다이얼로그'),
        content: const Text('React 화면의 Dialog/AlertDialog 동작 대응 영역입니다.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('닫기'),
          ),
        ],
      ),
    );
  }

  void _showSheetAction() {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('${widget.spec.title} 바텀시트', style: AppTypography.title16),
                const SizedBox(height: 8),
                const Text('React Sheet 컴포넌트(ExplainWhy/WhyReco/Settings 등) 대응 영역'),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('확인'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showToastAction(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _handleAction(RouteActionSpec action) {
    switch (action.kind) {
      case RouteActionKind.navigate:
        if (action.targetPath == null) return;
        Navigator.pushNamed(context, action.targetPath!);
        return;
      case RouteActionKind.dialog:
        _showDialogAction();
        return;
      case RouteActionKind.sheet:
        _showSheetAction();
        return;
      case RouteActionKind.toast:
        _showToastAction('${action.label} 완료');
        return;
      case RouteActionKind.submit:
        if (widget.spec.hasFormValidation) {
          if (_formKey.currentState?.validate() != true) {
            _showToastAction('필수 입력을 확인하세요.');
            return;
          }
        }
        _showToastAction('${action.label} 처리됨');
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(widget.spec.title, style: AppTypography.h1.copyWith(color: AppColors.foreground)),
        const SizedBox(height: AppSpacing.s4),
        Text(
          '${widget.spec.sourceComponent} (${widget.spec.sourceFile})',
          style: AppTypography.body12.copyWith(color: AppColors.mutedForeground),
        ),
        const SizedBox(height: AppSpacing.s12),
        _sectionCard(
          title: '섹션',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.spec.sections
                .map((String section) => Chip(label: Text(section)))
                .toList(),
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        _sectionCard(
          title: '상태 키',
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.spec.stateKeys.isEmpty
                ? <Widget>[const Text('상태 없음')]
                : widget.spec.stateKeys
                    .map((String key) => Chip(
                          label: Text(key, style: AppTypography.body11),
                          backgroundColor: AppColors.secondary,
                        ))
                    .toList(),
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        if (widget.spec.hasInput || widget.spec.hasFormValidation) _buildFormCard(),
        if (widget.spec.pathPattern == '/daily/youtube-results') _buildLoadingStateCard(),
        const SizedBox(height: AppSpacing.s8),
        _buildActionsCard(),
      ],
    );
  }

  Widget _buildFormCard() {
    return Column(
      children: <Widget>[
        _sectionCard(
          title: '입력/검증',
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                TextFormField(
                  controller: _textController,
                  decoration: const InputDecoration(
                    labelText: '입력 값',
                    border: OutlineInputBorder(),
                  ),
                  validator: widget.spec.hasFormValidation
                      ? (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return '값을 입력하세요.';
                          }
                          return null;
                        }
                      : null,
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  value: _toggleA,
                  title: const Text('토글 A'),
                  onChanged: (bool value) => setState(() => _toggleA = value),
                ),
                SwitchListTile(
                  value: _toggleB,
                  title: const Text('토글 B'),
                  onChanged: (bool value) => setState(() => _toggleB = value),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
      ],
    );
  }

  Widget _buildLoadingStateCard() {
    Widget content;
    if (_loading) {
      content = const Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 8),
            Text('검색 결과 로딩 중...'),
          ],
        ),
      );
    } else if (_showError) {
      content = const ListTile(
        leading: Icon(Icons.error_outline, color: Colors.red),
        title: Text('결과를 불러오지 못했습니다.'),
        subtitle: Text('query ?error=1 상태를 통해 에러 분기 확인'),
      );
    } else {
      content = Column(
        children: _results.map((Map<String, String> row) {
          return ListTile(
            title: Text(row['title'] ?? '-'),
            subtitle: Text(row['channel'] ?? '-'),
          );
        }).toList(),
      );
    }
    return Column(
      children: <Widget>[
        _sectionCard(title: '로딩/에러 상태', child: content),
        const SizedBox(height: AppSpacing.s8),
      ],
    );
  }

  Widget _buildActionsCard() {
    final List<RouteActionSpec> actionSpecs = <RouteActionSpec>[
      ...widget.spec.actions,
      if (widget.spec.hasDialog)
        const RouteActionSpec(label: '다이얼로그 열기', kind: RouteActionKind.dialog),
      if (widget.spec.hasSheet)
        const RouteActionSpec(label: '시트 열기', kind: RouteActionKind.sheet),
      if (widget.spec.hasToast)
        const RouteActionSpec(label: '토스트', kind: RouteActionKind.toast),
    ];

    return _sectionCard(
      title: '액션',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: actionSpecs.map((RouteActionSpec action) {
          final bool isPrimary = action.kind == RouteActionKind.navigate;
          return ElevatedButton(
            onPressed: () => _handleAction(action),
            style: ElevatedButton.styleFrom(
              backgroundColor: isPrimary ? AppColors.primary : Colors.white,
              foregroundColor: isPrimary ? Colors.white : AppColors.foreground,
              side: isPrimary ? null : const BorderSide(color: AppColors.border),
            ),
            child: Text(action.label),
          );
        }).toList(),
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: AppTypography.title16.copyWith(color: AppColors.foreground)),
          const SizedBox(height: AppSpacing.s8),
          child,
        ],
      ),
    );
  }
}

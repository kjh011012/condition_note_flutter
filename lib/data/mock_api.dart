class MockApi {
  const MockApi();

  Future<List<Map<String, String>>> loadYouTubeResults({
    required String query,
    bool forceError = false,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (forceError) {
      throw StateError('YouTube results unavailable');
    }
    return <Map<String, String>>[
      <String, String>{'title': '가벼운 스트레칭 10분', 'channel': '컨디션노트'},
      <String, String>{'title': '호흡 명상 입문 8분', 'channel': '마음연습'},
      <String, String>{'title': '수면 루틴 가이드 12분', 'channel': '리듬클래스'},
    ];
  }
}

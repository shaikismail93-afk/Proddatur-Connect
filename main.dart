Widget _simplePage(int tab) {
  final titles = ['Home', 'Explore', 'Post', 'Messages', 'Profile'];

  if (tab == 2) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.add_circle,
              size: 60,
              color: Color(0xFF167B58),
            ),
            const SizedBox(height: 16),
            const Text(
              'Create a post',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Choose what you want to post in the community.',
            ),
            const SizedBox(height: 16),
            ...[
              'Ask for help',
              'Sell or rent something',
              'Post a job',
              'Promote a business',
            ].map(
              (s) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _show(
                      s,
                      'Posting will be enabled in the next development step.',
                    ),
                    child: Text(s),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          [
            Icons.home,
            Icons.search,
            Icons.add_circle,
            Icons.chat_bubble,
            Icons.person,
          ][tab],
          size: 52,
          color: const Color(0xFF167B58),
        ),
        const SizedBox(height: 12),
        Text(
          titles[tab],
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text('This section is planned for the next version.'),
      ],
    ),
  );
}

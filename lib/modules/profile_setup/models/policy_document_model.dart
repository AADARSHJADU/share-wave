/// Document variants accessible from the Terms & Privacy screen.
enum PolicyDocumentType {
  terms,
  privacy,
  rewardConditions,
}

/// Structured content model for legal and reward condition detail screens.
class PolicyDocumentModel {
  const PolicyDocumentModel({
    required this.appBarTitle,
    this.lastUpdated,
    this.paragraphs = const [],
    this.sectionHeading,
    this.numberedItems = const [],
  });

  final String appBarTitle;
  final String? lastUpdated;
  final List<String> paragraphs;
  final String? sectionHeading;
  final List<String> numberedItems;

  static PolicyDocumentModel forType(PolicyDocumentType type) {
    switch (type) {
      case PolicyDocumentType.terms:
        return const PolicyDocumentModel(
          appBarTitle: 'Terms & Privacy',
          lastUpdated: 'Last Update: 14/08/2026',
          paragraphs: [
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam. Fusce a scelerisque neque, sed accumsan metus.',
            'Nunc auctor tortor in dolor luctus, quis euismod urna tincidunt. Aenean arcu metus, bibendum at rhoncus at, volutpat ut lacus. Morbi pellentesque malesuada eros semper ultrices. Vestibulum lobortis enim vel neque auctor, a ultrices ex placerat. Mauris ut lacinia justo, sed suscipit tortor. Nam egestas nulla posuere neque tincidunt porta.',
          ],
          sectionHeading: 'Terms & Conditions',
          numberedItems: [
            'Ut lacinia justo sit amet lorem sodales accumsan. Proin malesuada eleifend fermentum. Donec condimentum, nunc at rhoncus faucibus, ex nisi laoreet ipsum, eu pharetra eros est vitae orci. Morbi quis rhoncus mi. Nullam lacinia ornare accumsan. Duis laoreet, ex eget rutrum pharetra, lectus nisl posuere risus, vel facilisis nisi tellus ac turpis.',
            'Ut lacinia justo sit amet lorem sodales accumsan. Proin malesuada eleifend fermentum. Donec condimentum, nunc at rhoncus faucibus, ex nisi laoreet ipsum, eu pharetra eros est vitae orci. Morbi quis rhoncus mi. Nullam lacinia ornare accumsan. Duis laoreet, ex eget rutrum pharetra, lectus nisl posuere risus, vel facilisis nisi tellus.',
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam.',
          ],
        );

      case PolicyDocumentType.privacy:
        return const PolicyDocumentModel(
          appBarTitle: 'Privacy Policy',
          lastUpdated: 'Last Update: 14/08/2026',
          paragraphs: [
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent pellentesque congue lorem, vel tincidunt tortor placerat a. Proin ac diam quam. Aenean in sagittis magna, ut feugiat diam. Fusce a scelerisque neque, sed accumsan metus.',
            'Nunc auctor tortor in dolor luctus, quis euismod urna tincidunt. Aenean arcu metus, bibendum at rhoncus at, volutpat ut lacus. Morbi pellentesque malesuada.',
          ],
        );

      case PolicyDocumentType.rewardConditions:
        return const PolicyDocumentModel(
          appBarTitle: 'Reward conditions',
          numberedItems: [
            '150 XAF is paid per approved placement with at least 100 evidenced views.',
            'You must claim a campaign before posting.',
            'Post within 2 hours of claiming. Submit evidence within 24 hours of posting.',
            'Max 4 placement slots per day, one payable placement per campaign.',
            'Max 4 placement slots per day, one payable placement per campaign.',
            'Evidence is reviewed by our team. Target: 48 hours, not guaranteed.',
          ],
        );
    }
  }
}

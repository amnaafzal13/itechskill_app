

// // lib/screens/browser_screen.dart
// import 'package:flutter/material.dart';
// import 'enrollment_screen.dart';
// import 'courses_screen.dart'; // imports CourseItem + fetchPrograms()

// // ── Theme constants ───────────────────────────────────────────────────────────
// const _bPurple     = Color(0xFF22013A);
// const _bPurpleMid  = Color(0xFF4A0870);
// const _bDarkPurple = Color(0xFF2D1B4E);
// const _bGold       = Color(0xFF8E5203);
// const _bYellow     = Color(0xFFF9F493);
// const _bGrey       = Color(0xFF6A6F73);
// const _bWhite      = Colors.white;

// const _categories  = ['All', 'professional', 'short'];
// const _catLabels   = {'All': 'All', 'professional': 'Professional', 'short': 'Short Courses'};
// const _levels      = ['All Levels', 'Beginner', 'Intermediate', 'Advanced'];
// const _sortOptions = ['Most Popular', 'Highest Rated', 'Price: Low to High', 'Newest'];

// // ═════════════════════════════════════════════════════════════════════════════
// // BROWSE SCREEN
// // ═════════════════════════════════════════════════════════════════════════════

// class BrowseScreen extends StatefulWidget {
//   final String initialCategory;
//   final bool showAppBar;

//   const BrowseScreen({
//     Key? key,
//     required this.initialCategory,
//     this.showAppBar = true,
//   }) : super(key: key);

//   @override
//   BrowseScreenState createState() => BrowseScreenState();
// }

// class BrowseScreenState extends State<BrowseScreen> {
//   final TextEditingController _searchCtrl     = TextEditingController();
//   final ScrollController      _chipScrollCtrl = ScrollController();

//   List<CourseItem> _allCourses = [];
//   bool   _loading     = true;
//   String? _error;

//   String _query       = '';
//   late String _selCategory;
//   String _selLevel    = 'All Levels';
//   String _selSort     = 'Most Popular';
//   bool   _showFilters = false;

//   @override
//   void initState() {
//     super.initState();
//     _selCategory = _categories.contains(widget.initialCategory)
//         ? widget.initialCategory : 'All';
//     _loadCourses();
//   }

//   Future<void> _loadCourses() async {
//     setState(() { _loading = true; _error = null; });
//     try {
//       final data = await fetchPrograms();

//       // Simply cast the data directly since it should already be List<CourseItem>
//       final professionalList = (data['professional'] ?? []) as List<CourseItem>;
//       final shortList = (data['short'] ?? []) as List<CourseItem>;

//       final all = [...professionalList, ...shortList];

//       setState(() {
//         _allCourses = all;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _error   = e.toString().replaceFirst('Exception: ', '');
//         _loading = false;
//       });
//     }
//   }

//   void toggleFilters() => setState(() => _showFilters = !_showFilters);

//  List<CourseItem> get _filtered {
//     var list = _allCourses.where((c) {
//       final q           = _query.toLowerCase();
//       final matchSearch = q.isEmpty ||
//           c.title.toLowerCase().contains(q) ||
//           c.category.toLowerCase().contains(q);
//       final matchCat = _selCategory == 'All' || c.category == _selCategory;
//       return matchSearch && matchCat;
//     }).toList();

//     switch (_selSort) {
//       case 'Price: Low to High':
//         list.sort((a, b) {
//           final aPrice = double.tryParse(
//                   a.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
//           final bPrice = double.tryParse(
//                   b.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
//           return aPrice.compareTo(bPrice);
//         });
//         break;
//       case 'Price: High to Low':
//         list.sort((a, b) {
//           final aPrice = double.tryParse(
//                   a.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
//           final bPrice = double.tryParse(
//                   b.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
//           return bPrice.compareTo(aPrice);
//         });
//         break;
//       case 'Newest':
//         list.sort((a, b) => b.title.compareTo(a.title));
//         break;
//       case 'Highest Rated':
//       case 'Most Popular':
//       default:
//         // Keep original order from backend (most popular/default)
//         break;
//     }
//     return list;
//   }
//   @override
//   void dispose() {
//     _searchCtrl.dispose();
//     _chipScrollCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!widget.showAppBar) return _buildBodyContent();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F5F7),
//       body: _buildBodyContent(),
//     );
//   }

//   // ── Shared body ───────────────────────────────────────────────────────────
//   Widget _buildBodyContent() {
//     return ColoredBox(
//       color: const Color(0xFFF4F5F7),
//       child: Column(children: [
//         _buildSearchBar(),
//         _buildFilterChips(),
//         if (_showFilters) _buildFilterPanel(),
//         if (!_loading && _error == null)
//           _buildResultsHeader(_filtered.length),
//         Expanded(child: _buildListArea()),
//       ]),
//     );
//   }

//   // ── List area: loading / error / empty / results ──────────────────────────
//   Widget _buildListArea() {
//     if (_loading) {
//       return const Center(
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           CircularProgressIndicator(color: _bPurple),
//           SizedBox(height: 14),
//           Text('Loading courses...', style: TextStyle(fontSize: 13, color: _bGrey)),
//         ]),
//       );
//     }

//     if (_error != null) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(32),
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             const Icon(Icons.wifi_off_rounded, size: 56, color: _bPurple),
//             const SizedBox(height: 14),
//             const Text('Could not load courses',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _bPurple)),
//             const SizedBox(height: 8),
//             Text(_error!, textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 12, color: _bGrey)),
//             const SizedBox(height: 20),
//             ElevatedButton.icon(
//               onPressed: _loadCourses,
//               icon: const Icon(Icons.refresh),
//               label: const Text('Try Again'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _bPurple, foregroundColor: _bWhite,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//               ),
//             ),
//           ]),
//         ),
//       );
//     }

//     final results = _filtered;
//     if (results.isEmpty) return _buildEmpty();

//     return ListView.builder(
//       padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
//       itemCount: results.length,
//       itemBuilder: (_, i) => _BrowseCourseCard(course: results[i]),
//     );
//   }

//   // ── Search bar ────────────────────────────────────────────────────────────
//   Widget _buildSearchBar() {
//     return Container(
//       color: _bDarkPurple,
//       padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
//       child: Row(children: [
//         Expanded(
//           child: TextField(
//             controller: _searchCtrl,
//             onChanged: (v) => setState(() => _query = v),
//             decoration: InputDecoration(
//               hintText: 'Search courses, topics...',
//               hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
//               prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
//               suffixIcon: _query.isNotEmpty
//                   ? IconButton(
//                       icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
//                       onPressed: () { _searchCtrl.clear(); setState(() => _query = ''); })
//                   : null,
//               filled: true, fillColor: _bWhite,
//               contentPadding: const EdgeInsets.symmetric(vertical: 0),
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
//             ),
//           ),
//         ),
//         const SizedBox(width: 8),
//         GestureDetector(
//           onTap: toggleFilters,
//           child: Container(
//             width: 44, height: 44,
//             decoration: BoxDecoration(
//               color: _showFilters ? _bYellow : _bWhite.withOpacity(0.15),
//               borderRadius: BorderRadius.circular(24),
//             ),
//             child: Icon(Icons.tune, color: _showFilters ? _bPurple : _bWhite, size: 22),
//           ),
//         ),
//       ]),
//     );
//   }

//   // ── Category chips — NO scroll arrows ────────────────────────────────────
//   Widget _buildFilterChips() {
//     return Container(
//       color: _bWhite,
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: SizedBox(
//         height: 36,
//         child: ListView.separated(
//           controller: _chipScrollCtrl,
//           scrollDirection: Axis.horizontal,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           itemCount: _categories.length,
//           separatorBuilder: (_, __) => const SizedBox(width: 8),
//           itemBuilder: (_, i) {
//             final cat      = _categories[i];
//             final selected = _selCategory == cat;
//             return GestureDetector(
//               onTap: () => setState(() => _selCategory = cat),
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: selected ? _bPurple : const Color(0xFFF0F0F0),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(color: selected ? _bPurple : Colors.transparent),
//                 ),
//                 child: Text(
//                   _catLabels[cat] ?? cat,
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: selected ? _bWhite : _bGrey,
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // ── Filter panel ──────────────────────────────────────────────────────────
//   Widget _buildFilterPanel() {
//     return Container(
//       color: _bWhite,
//       padding: const EdgeInsets.fromLTRB(12, 4, 12, 14),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         const Divider(height: 1),
//         const SizedBox(height: 10),
//         const Text('Sort By', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _bPurple)),
//         const SizedBox(height: 8),
//         Wrap(spacing: 8, runSpacing: 8, children: _sortOptions.map((s) {
//           final sel = _selSort == s;
//           return GestureDetector(
//             onTap: () => setState(() => _selSort = s),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               decoration: BoxDecoration(
//                 color: sel ? _bGold : const Color(0xFFF0F0F0),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Text(s, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
//                   color: sel ? _bWhite : _bGrey)),
//             ),
//           );
//         }).toList()),
//         const SizedBox(height: 10),
//         GestureDetector(
//           onTap: () => setState(() {
//             _selCategory = 'All';
//             _selLevel    = 'All Levels';
//             _selSort     = 'Most Popular';
//           }),
//           child: const Text('Reset Filters',
//               style: TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.w600)),
//         ),
//       ]),
//     );
//   }

//   // ── Results header ────────────────────────────────────────────────────────
//   Widget _buildResultsHeader(int count) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
//       child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//         Text('$count result${count != 1 ? 's' : ''}',
//             style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _bPurple)),
//         Text(_selSort, style: const TextStyle(fontSize: 11, color: _bGrey)),
//       ]),
//     );
//   }

//   // ── Empty state ───────────────────────────────────────────────────────────
//   Widget _buildEmpty() {
//     return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
//       Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
//       const SizedBox(height: 16),
//       const Text('No courses found',
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _bGrey)),
//       const SizedBox(height: 8),
//       const Text('Try a different search or reset filters',
//           style: TextStyle(fontSize: 13, color: _bGrey)),
//     ]));
//   }
// }

// // ═════════════════════════════════════════════════════════════════════════════
// // BROWSE COURSE CARD  (uses real CourseItem from backend)
// // ═════════════════════════════════════════════════════════════════════════════

// class _BrowseCourseCard extends StatelessWidget {
//   final CourseItem course;
//   const _BrowseCourseCard({required this.course});

//   void _openEnrollment(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => EnrollmentModal(
//         course: {
//           'title':          course.title,
//           'category':       course.category,
//           'installmentFee': course.installmentFee,
//           'discountedFee':  course.discountedFee,
//           'duration':       course.duration,
//         },
//         onClose: () => Navigator.of(context).pop(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: _bWhite,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 2))],
//       ),
//       child: Row(children: [
//         // ── Colour thumbnail ──
//         Container(
//           width: 90, height: 90,
//           decoration: BoxDecoration(
//             color: course.color,
//             borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
//           ),
//           child: const Center(child: Icon(Icons.play_lesson_outlined, color: _bWhite, size: 34)),
//         ),
//         // ── Details ──
//         Expanded(child: Padding(
//           padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
//             // Category badge
//             _Badge(
//               text: course.category == 'short' ? 'Short Course' : 'Professional',
//               color: course.category == 'short' ? _bGold : _bPurple,
//             ),
//             const SizedBox(height: 5),
//             // Title
//             Text(
//               course.title,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
//                   color: Color(0xFF1C1D1F), height: 1.3),
//             ),
//             const SizedBox(height: 5),
//             // Fee row — discountedFee is the current price (bold), installmentFee is struck-through
//             Row(children: [
//               // Discounted fee = actual price to pay (prominent)
//               if (course.discountedFee.isNotEmpty)
//                 Text(
//                   course.discountedFee,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w800,
//                     color: _bPurple,
//                   ),
//                 ),
//               if (course.discountedFee.isEmpty)
//                 Text(
//                   course.installmentFee.isNotEmpty ? course.installmentFee : '—',
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w800,
//                     color: _bPurple,
//                   ),
//                 ),
//               // installmentFee = original/crossed-out price
//               if (course.discountedFee.isNotEmpty && course.installmentFee.isNotEmpty) ...[
//                 const SizedBox(width: 6),
//                 Text(
//                   course.installmentFee,
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: _bGrey,
//                     decoration: TextDecoration.lineThrough,
//                   ),
//                 ),
//               ],
//               if (course.duration.isNotEmpty) ...[
//                 const SizedBox(width: 8),
//                 const Icon(Icons.access_time, size: 11, color: _bGrey),
//                 const SizedBox(width: 2),
//                 Text(course.duration, style: const TextStyle(fontSize: 10, color: _bGrey)),
//               ],
//             ]),
//             const SizedBox(height: 6),
//             // Enroll button
//             Align(
//               alignment: Alignment.centerRight,
//               child: GestureDetector(
//                 onTap: () => _openEnrollment(context),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                   decoration: BoxDecoration(color: _bPurple, borderRadius: BorderRadius.circular(6)),
//                   child: const Text('Enroll', style: TextStyle(color: _bWhite, fontSize: 11, fontWeight: FontWeight.w700)),
//                 ),
//               ),
//             ),
//           ]),
//         )),
//       ]),
//     );
//   }
// }

// class _Badge extends StatelessWidget {
//   final String text;
//   final Color color;
//   const _Badge({required this.text, required this.color});
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//       decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
//       child: Text(text, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: color)),
//     );
//   }
// }

// lib/screens/browser_screen.dart
import 'package:flutter/material.dart';
import 'enrollment_screen.dart';
import 'courses_screen.dart'; // imports CourseItem + fetchPrograms()

// ── Theme constants ───────────────────────────────────────────────────────────
const _bPurple     = Color(0xFF22013A);
const _bPurpleMid  = Color(0xFF4A0870);
const _bDarkPurple = Color(0xFF2D1B4E);
const _bGold       = Color(0xFF8E5203);
const _bYellow     = Color(0xFFF9F493);
const _bGrey       = Color(0xFF6A6F73);
const _bWhite      = Colors.white;

const _categories  = ['All', 'professional', 'short'];
const _catLabels   = {'All': 'All', 'professional': 'Professional', 'short': 'Short Courses'};
const _levels      = ['All Levels', 'Beginner', 'Intermediate', 'Advanced'];
const _sortOptions = ['Most Popular', 'Highest Rated', 'Price: Low to High', 'Newest'];

// ═════════════════════════════════════════════════════════════════════════════
// BROWSE SCREEN
// ═════════════════════════════════════════════════════════════════════════════

class BrowseScreen extends StatefulWidget {
  final String initialCategory;
  final bool showAppBar;

  const BrowseScreen({
    Key? key,
    required this.initialCategory,
    this.showAppBar = true,
  }) : super(key: key);

  @override
  BrowseScreenState createState() => BrowseScreenState();
}

class BrowseScreenState extends State<BrowseScreen> {
  final TextEditingController _searchCtrl     = TextEditingController();
  final ScrollController      _chipScrollCtrl = ScrollController();

  List<CourseItem> _allCourses = [];
  bool   _loading     = true;
  String? _error;

  String _query       = '';
  late String _selCategory;
  String _selLevel    = 'All Levels';
  String _selSort     = 'Most Popular';
  bool   _showFilters = false;

  @override
  void initState() {
    super.initState();
    _selCategory = _categories.contains(widget.initialCategory)
        ? widget.initialCategory : 'All';
    _loadCourses();
  }

  Future<void> _loadCourses() async {
    setState(() { _loading = true; _error = null; });
    try {
      final data = await fetchPrograms();

      final professionalList = (data['professional'] ?? []) as List<CourseItem>;
      final shortList = (data['short'] ?? []) as List<CourseItem>;

      final all = [...professionalList, ...shortList];

      setState(() {
        _allCourses = all;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error   = e.toString().replaceFirst('Exception: ', '');
        _loading = false;
      });
    }
  }

  void toggleFilters() => setState(() => _showFilters = !_showFilters);

  List<CourseItem> get _filtered {
    var list = _allCourses.where((c) {
      final q           = _query.toLowerCase();
      final matchSearch = q.isEmpty ||
          c.title.toLowerCase().contains(q) ||
          c.category.toLowerCase().contains(q);
      final matchCat = _selCategory == 'All' || c.category == _selCategory;
      return matchSearch && matchCat;
    }).toList();

    switch (_selSort) {
      case 'Price: Low to High':
        list.sort((a, b) {
          final aPrice = double.tryParse(
                  a.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
          final bPrice = double.tryParse(
                  b.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
          return aPrice.compareTo(bPrice);
        });
        break;
      case 'Price: High to Low':
        list.sort((a, b) {
          final aPrice = double.tryParse(
                  a.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
          final bPrice = double.tryParse(
                  b.discountedFee.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
          return bPrice.compareTo(aPrice);
        });
        break;
      case 'Newest':
        list.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 'Highest Rated':
      case 'Most Popular':
      default:
        break;
    }
    return list;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _chipScrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.showAppBar) return _buildBodyContent();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),
      body: SafeArea(child: _buildBodyContent()),
    );
  }

  Widget _buildBodyContent() {
    return ColoredBox(
      color: const Color(0xFFF4F5F7),
      child: Column(children: [
        _buildSearchBar(),
        _buildFilterChips(),
        if (_showFilters) _buildFilterPanel(),
        if (!_loading && _error == null)
          _buildResultsHeader(_filtered.length),
        Expanded(child: _buildListArea()),
      ]),
    );
  }

  Widget _buildListArea() {
    if (_loading) {
      return const Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircularProgressIndicator(color: _bPurple),
          SizedBox(height: 14),
          Text('Loading courses...', style: TextStyle(fontSize: 13, color: _bGrey)),
        ]),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.wifi_off_rounded, size: 56, color: _bPurple),
            const SizedBox(height: 14),
            const Text('Could not load courses',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _bPurple)),
            const SizedBox(height: 8),
            Text(_error!, textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: _bGrey)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _loadCourses,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _bPurple, foregroundColor: _bWhite,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ]),
        ),
      );
    }

    final results = _filtered;
    if (results.isEmpty) return _buildEmpty();

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
      itemCount: results.length,
      itemBuilder: (_, i) => _BrowseCourseCard(course: results[i]),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: _bDarkPurple,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search courses, topics...',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                      onPressed: () { _searchCtrl.clear(); setState(() => _query = ''); })
                  : null,
              filled: true, fillColor: _bWhite,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: toggleFilters,
          child: Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: _showFilters ? _bYellow : _bWhite.withOpacity(0.15),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(Icons.tune, color: _showFilters ? _bPurple : _bWhite, size: 22),
          ),
        ),
      ]),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      color: _bWhite,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          controller: _chipScrollCtrl,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: _categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final cat      = _categories[i];
            final selected = _selCategory == cat;
            return GestureDetector(
              onTap: () => setState(() => _selCategory = cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? _bPurple : const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: selected ? _bPurple : Colors.transparent),
                ),
                child: Text(
                  _catLabels[cat] ?? cat,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected ? _bWhite : _bGrey,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Container(
      color: _bWhite,
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Divider(height: 1),
        const SizedBox(height: 10),
        const Text('Sort By', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _bPurple)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: _sortOptions.map((s) {
          final sel = _selSort == s;
          return GestureDetector(
            onTap: () => setState(() => _selSort = s),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: sel ? _bGold : const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(s, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                  color: sel ? _bWhite : _bGrey)),
            ),
          );
        }).toList()),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => setState(() {
            _selCategory = 'All';
            _selLevel    = 'All Levels';
            _selSort     = 'Most Popular';
          }),
          child: const Text('Reset Filters',
              style: TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }

  Widget _buildResultsHeader(int count) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('$count result${count != 1 ? 's' : ''}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _bPurple)),
        Text(_selSort, style: const TextStyle(fontSize: 11, color: _bGrey)),
      ]),
    );
  }

  Widget _buildEmpty() {
    return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
      const SizedBox(height: 16),
      const Text('No courses found',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _bGrey)),
      const SizedBox(height: 8),
      const Text('Try a different search or reset filters',
          style: TextStyle(fontSize: 13, color: _bGrey)),
    ]));
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// BROWSE COURSE CARD
// ═════════════════════════════════════════════════════════════════════════════

class _BrowseCourseCard extends StatelessWidget {
  final CourseItem course;
  const _BrowseCourseCard({required this.course});

  void _openEnrollment(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => EnrollmentModal(
        course: {
          'title':          course.title,
          'category':       course.category,
          'installmentFee': course.installmentFee,
          'discountedFee':  course.discountedFee,
          'duration':       course.duration,
        },
        onClose: () => Navigator.of(context).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _bWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── Colour thumbnail ──
          Container(
            width: 80,
            height: 100,
            decoration: BoxDecoration(
              color: course.color,
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            ),
            child: const Center(child: Icon(Icons.play_lesson_outlined, color: _bWhite, size: 30)),
          ),
          // ── Details ──
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Category badge
                  _Badge(
                    text: course.category == 'short' ? 'Short Course' : 'Professional',
                    color: course.category == 'short' ? _bGold : _bPurple,
                  ),
                  const SizedBox(height: 4),
                  // Title
                  Text(
                    course.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1C1D1F),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 5),
                  // ── FIX: fee + duration each on their own line ──
                  // Price row
                  Row(
                    children: [
                      // Discounted / actual price
                      Flexible(
                        child: Text(
                          course.discountedFee.isNotEmpty
                              ? course.discountedFee
                              : (course.installmentFee.isNotEmpty ? course.installmentFee : '—'),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: _bPurple,
                          ),
                        ),
                      ),
                      // Struck-through original price
                      if (course.discountedFee.isNotEmpty && course.installmentFee.isNotEmpty) ...[
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            course.installmentFee,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              color: _bGrey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  // Duration row (separate line — no overflow)
                  if (course.duration.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 11, color: _bGrey),
                        const SizedBox(width: 3),
                        Text(
                          course.duration,
                          style: const TextStyle(fontSize: 10, color: _bGrey),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 6),
                  // Enroll button
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => _openEnrollment(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          color: _bPurple,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Enroll',
                          style: TextStyle(
                            color: _bWhite,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color color;
  const _Badge({required this.text, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}
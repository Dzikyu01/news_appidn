import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';

class LoadingShimmer extends StatefulWidget {
  final int itemCount;
  
  const LoadingShimmer({
    Key? key,
    this.itemCount = 5,
  }) : super(key: key);

  @override
  _LoadingShimmerState createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -0.5, end: 1.5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: widget.itemCount,
      itemBuilder: (context, index) {
        return _buildNewsItemShimmer();
      },
    );
  }

  Widget _buildNewsItemShimmer() {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: Offset(0, 4),
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder dengan gradient purple
          _buildShimmerContainer(
            height: 180,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Source dan date
                Row(
                  children: [
                    _buildShimmerContainer(
                      height: 20,
                      width: 80,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    SizedBox(width: 12),
                    _buildShimmerContainer(
                      height: 20,
                      width: 60,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // Title - Line 1
                _buildShimmerContainer(
                  height: 18,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(8),
                ),
                SizedBox(height: 8),

                // Title - Line 2
                _buildShimmerContainer(
                  height: 18,
                  width: MediaQuery.of(context).size.width * 0.8,
                  borderRadius: BorderRadius.circular(8),
                ),
                SizedBox(height: 8),

                // Title - Line 3
                _buildShimmerContainer(
                  height: 18,
                  width: MediaQuery.of(context).size.width * 0.6,
                  borderRadius: BorderRadius.circular(8),
                ),
                SizedBox(height: 16),

                // Description - Line 1
                _buildShimmerContainer(
                  height: 14,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(7),
                ),
                SizedBox(height: 6),

                // Description - Line 2
                _buildShimmerContainer(
                  height: 14,
                  width: MediaQuery.of(context).size.width * 0.9,
                  borderRadius: BorderRadius.circular(7),
                ),
                SizedBox(height: 6),

                // Description - Line 3
                _buildShimmerContainer(
                  height: 14,
                  width: MediaQuery.of(context).size.width * 0.7,
                  borderRadius: BorderRadius.circular(7),
                ),
                SizedBox(height: 20),

                // Footer (Read More dan Bookmark)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildShimmerContainer(
                      height: 36,
                      width: 120,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    _buildShimmerContainer(
                      height: 36,
                      width: 36,
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerContainer({
    required double height,
    double? width,
    required BorderRadiusGeometry borderRadius,
  }) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.purple.shade100, // Light purple
                Colors.purple.shade300, // Medium purple
                Colors.deepPurple.shade400, // Deep purple
                Colors.purple.shade100, // Light purple
              ],
              stops: [0.0, 0.4, 0.6, 1.0],
              transform: _SlidingGradientTransform(
                slidePercent: _animation.value,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  final double slidePercent;

  _SlidingGradientTransform({required this.slidePercent});

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0.0, 0.0);
  }
}

// Grid Loading Shimmer dengan gradient purple
class GridLoadingShimmer extends StatefulWidget {
  final int crossAxisCount;

  const GridLoadingShimmer({
    Key? key,
    this.crossAxisCount = 2,
  }) : super(key: key);

  @override
  _GridLoadingShimmerState createState() => _GridLoadingShimmerState();
}

class _GridLoadingShimmerState extends State<GridLoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -0.5, end: 1.5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image dengan gradient purple
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.purple.shade100,
                          Colors.purple.shade300,
                          Colors.deepPurple.shade400,
                          Colors.purple.shade100,
                        ],
                        stops: [0.0, 0.4, 0.6, 1.0],
                        transform: _SlidingGradientTransform(
                          slidePercent: _animation.value,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Source
                        Container(
                          height: 12,
                          width: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            gradient: LinearGradient(
                              colors: [
                                Colors.purple.shade100,
                                Colors.purple.shade300,
                                Colors.deepPurple.shade400,
                                Colors.purple.shade100,
                              ],
                              stops: [0.0, 0.4, 0.6, 1.0],
                              transform: _SlidingGradientTransform(
                                slidePercent: _animation.value,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        // Title Line 1
                        Container(
                          height: 14,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            gradient: LinearGradient(
                              colors: [
                                Colors.purple.shade100,
                                Colors.purple.shade300,
                                Colors.deepPurple.shade400,
                                Colors.purple.shade100,
                              ],
                              stops: [0.0, 0.4, 0.6, 1.0],
                              transform: _SlidingGradientTransform(
                                slidePercent: _animation.value,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        // Title Line 2
                        Container(
                          height: 14,
                          width: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(7),
                            gradient: LinearGradient(
                              colors: [
                                Colors.purple.shade100,
                                Colors.purple.shade300,
                                Colors.deepPurple.shade400,
                                Colors.purple.shade100,
                              ],
                              stops: [0.0, 0.4, 0.6, 1.0],
                              transform: _SlidingGradientTransform(
                                slidePercent: _animation.value,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        // Date
                        Container(
                          height: 10,
                          width: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            gradient: LinearGradient(
                              colors: [
                                Colors.purple.shade100,
                                Colors.purple.shade300,
                                Colors.deepPurple.shade400,
                                Colors.purple.shade100,
                              ],
                              stops: [0.0, 0.4, 0.6, 1.0],
                              transform: _SlidingGradientTransform(
                                slidePercent: _animation.value,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// News Detail Loading dengan gradient purple
class NewsDetailLoadingShimmer extends StatefulWidget {
  @override
  _NewsDetailLoadingShimmerState createState() => _NewsDetailLoadingShimmerState();
}

class _NewsDetailLoadingShimmerState extends State<NewsDetailLoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -0.5, end: 1.5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          flexibleSpace: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.purple.shade100,
                      Colors.purple.shade300,
                      Colors.deepPurple.shade400,
                      Colors.purple.shade100,
                    ],
                    stops: [0.0, 0.4, 0.6, 1.0],
                    transform: _SlidingGradientTransform(
                      slidePercent: _animation.value,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Source and Date
                Row(
                  children: [
                    _buildShimmerLine(height: 24, width: 100),
                    SizedBox(width: 12),
                    _buildShimmerLine(height: 24, width: 80),
                  ],
                ),
                SizedBox(height: 20),
                
                // Title Lines
                _buildShimmerLine(height: 28, width: double.infinity),
                SizedBox(height: 12),
                _buildShimmerLine(height: 28, width: MediaQuery.of(context).size.width * 0.9),
                SizedBox(height: 12),
                _buildShimmerLine(height: 28, width: MediaQuery.of(context).size.width * 0.7),
                SizedBox(height: 30),
                
                // Content Lines
                ...List.generate(10, (index) => Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: _buildShimmerLine(
                    height: 16,
                    width: index % 3 == 0 
                      ? MediaQuery.of(context).size.width * 0.9
                      : index % 3 == 1
                        ? MediaQuery.of(context).size.width * 0.7
                        : MediaQuery.of(context).size.width * 0.8,
                  ),
                )),
                
                SizedBox(height: 30),
                
                // Read More Button
                _buildShimmerLine(height: 50, width: double.infinity),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerLine({required double height, required double width}) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(height / 2),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.purple.shade100,
                Colors.purple.shade300,
                Colors.deepPurple.shade400,
                Colors.purple.shade100,
              ],
              stops: [0.0, 0.4, 0.6, 1.0],
              transform: _SlidingGradientTransform(
                slidePercent: _animation.value,
              ),
            ),
          ),
        );
      },
    );
  }
}
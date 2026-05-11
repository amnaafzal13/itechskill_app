// lib/models/program.dart

class Program {
  final String id;
  final String title;
  final String category; // 'professional' or 'short'
  final String installmentFee;
  final String installmentDollar;
  final String discountedFee;
  final String discountedDollar;
  final String duration;
  final String color;
  final List<String> technologies;
  final String projects;
  final String description;
  final String overview;
  final List<String> learningOutcomes;
  final String targetAudience;
  final String prerequisites;
  final List<CurriculumModule> curriculum;
  final Instructor instructor;
  final String coverImage;
  final List<String> careerPaths;
  final String certification;
  final String additionalNotes;
  final bool isActive;
  final int displayOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  Program({
    required this.id,
    required this.title,
    required this.category,
    required this.installmentFee,
    required this.installmentDollar,
    required this.discountedFee,
    required this.discountedDollar,
    required this.duration,
    required this.color,
    required this.technologies,
    required this.projects,
    required this.description,
    required this.overview,
    required this.learningOutcomes,
    required this.targetAudience,
    required this.prerequisites,
    required this.curriculum,
    required this.instructor,
    required this.coverImage,
    required this.careerPaths,
    required this.certification,
    required this.additionalNotes,
    required this.isActive,
    required this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? 'professional',
      installmentFee: json['installmentFee'] ?? '0/- PKR',
      installmentDollar: json['installmentDollar'] ?? '',
      discountedFee: json['discountedFee'] ?? '0/- PKR',
      discountedDollar: json['discountedDollar'] ?? '',
      duration: json['duration'] ?? '0 Months',
      color: json['color'] ?? '#22013a',
      technologies: json['technologies'] != null 
          ? List<String>.from(json['technologies']) 
          : [],
      projects: json['projects'] ?? '5 Capstone Projects',
      description: json['description'] ?? '',
      overview: json['overview'] ?? '',
      learningOutcomes: json['learningOutcomes'] != null 
          ? List<String>.from(json['learningOutcomes']) 
          : [],
      targetAudience: json['targetAudience'] ?? '',
      prerequisites: json['prerequisites'] ?? 'No prior experience required',
      curriculum: json['curriculum'] != null 
          ? (json['curriculum'] as List)
              .map((c) => CurriculumModule.fromJson(c))
              .toList()
          : [],
      instructor: json['instructor'] != null 
          ? Instructor.fromJson(json['instructor']) 
          : Instructor.empty(),
      coverImage: json['coverImage'] ?? '',
      careerPaths: json['careerPaths'] != null 
          ? List<String>.from(json['careerPaths']) 
          : [],
      certification: json['certification'] ?? 'Certificate of Completion issued by ITechSkill',
      additionalNotes: json['additionalNotes'] ?? '',
      isActive: json['isActive'] ?? true,
      displayOrder: json['displayOrder'] ?? 0,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.parse(json['updatedAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'category': category,
      'installmentFee': installmentFee,
      'installmentDollar': installmentDollar,
      'discountedFee': discountedFee,
      'discountedDollar': discountedDollar,
      'duration': duration,
      'color': color,
      'technologies': technologies,
      'projects': projects,
      'description': description,
      'overview': overview,
      'learningOutcomes': learningOutcomes,
      'targetAudience': targetAudience,
      'prerequisites': prerequisites,
      'curriculum': curriculum.map((c) => c.toJson()).toList(),
      'instructor': instructor.toJson(),
      'coverImage': coverImage,
      'careerPaths': careerPaths,
      'certification': certification,
      'additionalNotes': additionalNotes,
      'isActive': isActive,
      'displayOrder': displayOrder,
    };
  }

  // Helper to check if program is short course
  bool get isShortCourse => category == 'short';
  
  // Helper to check if program is professional course
  bool get isProfessionalCourse => category == 'professional';
}

class CurriculumModule {
  final String moduleTitle;
  final List<String> topics;

  CurriculumModule({
    required this.moduleTitle,
    required this.topics,
  });

  factory CurriculumModule.fromJson(Map<String, dynamic> json) {
    return CurriculumModule(
      moduleTitle: json['moduleTitle'] ?? '',
      topics: json['topics'] != null 
          ? List<String>.from(json['topics']) 
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'moduleTitle': moduleTitle,
      'topics': topics,
    };
  }
}

class Instructor {
  final String name;
  final String bio;
  final String photo;

  Instructor({
    required this.name,
    required this.bio,
    required this.photo,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      name: json['name'] ?? '',
      bio: json['bio'] ?? '',
      photo: json['photo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'bio': bio,
      'photo': photo,
    };
  }

  factory Instructor.empty() {
    return Instructor(
      name: '',
      bio: '',
      photo: '',
    );
  }
}
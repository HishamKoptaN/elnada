#!/usr/bin/env dart

import 'dart:io';

void main(List<String> arguments) {
  stdout.writeln('🔍 فحص طول الملفات في المشروع...\n');
  
  final libDir = Directory('lib');
  if (!libDir.existsSync()) {
    stdout.writeln('❌ مجلد lib غير موجود');
    return;
  }
  
  final dartFiles = libDir
      .listSync(recursive: true)
      .where((entity) => entity is File && entity.path.endsWith('.dart'))
      .cast<File>()
      .toList();
  
  stdout.writeln('📊 إحصائيات المشروع:');
  stdout.writeln('عدد الملفات: ${dartFiles.length}\n');
  
  int totalFiles = 0;
  int filesUnder80 = 0;
  int filesOver80 = 0;
  int maxLines = 0;
  String? longestFile;
  
  for (final file in dartFiles) {
    try {
      final lines = file.readAsLinesSync();
      final lineCount = lines.length;
      
      totalFiles++;
      
      if (lineCount <= 80) {
        filesUnder80++;
      } else {
        filesOver80++;
        stdout.writeln('🔴 ${file.path}: $lineCount سطر (تجاوز الحد المسموح)');
      }
      
      if (lineCount > maxLines) {
        maxLines = lineCount;
        longestFile = file.path;
      }
      
    } catch (e) {
      stdout.writeln('❌ خطأ في قراءة الملف ${file.path}: $e');
    }
  }
  
  stdout.writeln('\n📈 النتائج النهائية:');
  stdout.writeln('✅ ملفات تحت 80 سطر: $filesUnder80');
  stdout.writeln('🔴 ملفات فوق 80 سطر: $filesOver80');
  stdout.writeln('📊 نسبة الامتثال: ${((filesUnder80 / totalFiles) * 100).toStringAsFixed(1)}%');
  
  if (longestFile != null) {
    stdout.writeln('\n📏 أطول ملف:');
    stdout.writeln('$longestFile: $maxLines سطر');
  }
  
  if (filesOver80 > 0) {
    stdout.writeln('\n⚠️  تنبيه: يوجد $filesOver80 ملفات تحتاج إلى تقسيم');
    stdout.writeln('👆 راجع معايير البرمجة في CODING_STANDARDS.md');
  } else {
    stdout.writeln('\n🎉 ممتاز! جميع الملفات تلتزم بالمعيار');
  }
}

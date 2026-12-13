import 'package:flutter/material.dart';

import '../data/course_curriculum.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';

class CourseAssessmentScreen extends StatefulWidget {
  const CourseAssessmentScreen({
    super.key,
    required this.store,
    required this.curriculum,
  });
  final LocalStore store;
  final CourseCurriculum curriculum;

  @override
  State<CourseAssessmentScreen> createState() => _CourseAssessmentScreenState();
}

class _CourseAssessmentScreenState extends State<CourseAssessmentScreen> {
  late final List<int?> _answers =
      List<int?>.filled(widget.curriculum.assessment.length, null);
  bool _submitted = false;
  int _score = 0;
  bool _passed = false;

  Future<void> _submit() async {
    if (_answers.any((answer) => answer == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Responda todas as questões antes de enviar.')),
      );
      return;
    }
    var score = 0;
    for (var i = 0; i < _answers.length; i++) {
      if (_answers[i] == widget.curriculum.assessment[i].correctIndex) score++;
    }
    final passed = score >= 4;
    await widget.store.recordCourseAssessment(
      widget.curriculum.id,
      score,
      totalQuestions: widget.curriculum.assessment.length,
    );
    if (!mounted) return;
    setState(() {
      _score = score;
      _passed = passed;
      _submitted = true;
    });
  }

  void _retry() {
    setState(() {
      for (var i = 0; i < _answers.length; i++) {
        _answers[i] = null;
      }
      _submitted = false;
      _score = 0;
      _passed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = widget.curriculum.assessment;
    final best = widget.store.courseBestScore(widget.curriculum.id);
    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        const CathedralBackdrop(),
        ListView(
          padding: const EdgeInsets.fromLTRB(16, FloatingHeader.topPadding + 18, 16, 40),
          children: [
            const Text('AVALIAÇÃO DO CURSO', textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.goldDeep, fontSize: 10,
                fontWeight: FontWeight.w800, letterSpacing: 1.6)),
            const SizedBox(height: 8),
            Text(widget.curriculum.id == 'm-historia'
                ? 'Verificação de aprendizagem'
                : 'Consolide o que aprendeu',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text('${widget.curriculum.assessment.length} questões · aprovação com 4 respostas corretas',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
            if (best > 0) ...[
              const SizedBox(height: 10),
              Text('Sua melhor nota: $best de ${questions.length}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.forest, fontWeight: FontWeight.w700)),
            ],
            const SizedBox(height: 18),
            if (_submitted)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _passed ? AppTheme.forestPale : AppTheme.cream,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _passed ? AppTheme.forest : AppTheme.border),
                ),
                child: Column(children: [
                  Icon(_passed ? Icons.workspace_premium_rounded : Icons.menu_book_rounded,
                    size: 38, color: _passed ? AppTheme.forest : AppTheme.goldDeep),
                  const SizedBox(height: 8),
                  Text(_passed ? 'Curso aprovado' : 'Continue estudando',
                    style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 5),
                  Text('$_score de ${questions.length} respostas corretas',
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 5),
                  Text(_passed
                      ? 'Você demonstrou domínio dos pontos centrais desta etapa.'
                      : 'Revise as explicações abaixo e tente novamente. A melhor nota fica registrada.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.muted, height: 1.45)),
                ]),
              ),
            for (var i = 0; i < questions.length; i++)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(15, 16, 15, 12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('QUESTÃO ${i + 1} DE ${questions.length}',
                      style: const TextStyle(color: AppTheme.goldDeep, fontSize: 9.5,
                        fontWeight: FontWeight.w800, letterSpacing: 1.1)),
                    const SizedBox(height: 8),
                    Text(questions[i].prompt,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, height: 1.4)),
                    const SizedBox(height: 8),
                    for (var option = 0; option < questions[i].options.length; option++)
                      RadioListTile<int>(
                        value: option,
                        groupValue: _answers[i],
                        onChanged: _submitted ? null : (value) => setState(() => _answers[i] = value),
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        activeColor: AppTheme.crimson,
                        title: Text(questions[i].options[option],
                          style: const TextStyle(fontSize: 13, height: 1.35)),
                      ),
                    if (_submitted) ...[
                      const Divider(height: 18),
                      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(_answers[i] == questions[i].correctIndex
                          ? Icons.check_circle_rounded : Icons.info_outline_rounded,
                          color: _answers[i] == questions[i].correctIndex ? AppTheme.forest : AppTheme.crimson,
                          size: 18),
                        const SizedBox(width: 8),
                        Expanded(child: Text(questions[i].explanation,
                          style: const TextStyle(fontSize: 12.5, height: 1.45))),
                      ]),
                      const SizedBox(height: 5),
                      Text('Referência: ${questions[i].reference}',
                        style: const TextStyle(color: AppTheme.goldDeep,
                          fontSize: 10.5, fontWeight: FontWeight.w700)),
                    ],
                  ]),
                ),
              ),
            if (!_submitted)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.fact_check_rounded),
                  label: const Text('Corrigir avaliação'),
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _retry,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Tentar novamente'),
                ),
              ),
          ],
        ),
        FloatingHeader(
          leading: FloatingHeaderButton(icon: Icons.arrow_back,
            tooltip: 'Voltar', onPressed: () => Navigator.of(context).pop()),
        ),
      ]),
    );
  }
}

import {
  addGrade,
  addStudent,
  deleteStudent,
  getGrade,
  getTranscript,
  initialize,
  type Transcript,
} from './transcriptManager';

// These are pure data-layer unit tests. No HTTP server is started here.

describe('transcriptManager data layer', () => {
  // Reset the in-memory state before each test so tests don't affect each other.
  beforeEach(() => initialize());

  // addStudent() returns a numeric ID > 0 and stores the student; transcript should be empty initially.
  it('addStudent returns ID > 0 and initial transcript has no grades', () => {
    const id = addStudent('Alice');
    expect(typeof id).toBe('number');
    expect(id).toBeGreaterThan(0);
    const t = (getTranscript as unknown as (id: number) => Transcript | undefined)(id);
    expect(t).toBeDefined();
    expect(t!.student.studentID).toBe(id);
    expect(t!.student.studentName).toBe('Alice');
    expect(t!.grades).toEqual([]);
  });

  // Different students with the same name get different IDs.
  it('same-name students get different IDs', () => {
    const id1 = addStudent('Bob');
    const id2 = addStudent('Bob');
    expect(id1).not.toBe(id2);
  });

  // getTranscript() returns undefined for a missing ID.
  it('getTranscript returns undefined for missing ID', () => {
    const missing = (getTranscript as unknown as (id: number) => Transcript | undefined)(999999);
    expect(missing).toBeUndefined();
  });

  // deleteStudent() removes only the requested student, and throws if the student doesn’t exist.
  it('deleteStudent removes only the requested student and throws if missing', () => {
    const id1 = addStudent('Carol');
    const id2 = addStudent('Dave');

    deleteStudent(id1);

    const t1 = (getTranscript as unknown as (id: number) => Transcript | undefined)(id1);
    const t2 = (getTranscript as unknown as (id: number) => Transcript | undefined)(id2);
    expect(t1).toBeUndefined();
    expect(t2).toBeDefined();

    expect(() => deleteStudent(id1)).toThrow();
  });

  // addGrade() works for different courses but rejects duplicate courses.
  it('addGrade accepts different courses and rejects duplicate course', () => {
    const id = addStudent('Eve');
    addGrade(id, 'CS101', 90);
    addGrade(id, 'MATH200', 85);

    const t = (getTranscript as unknown as (id: number) => Transcript | undefined)(id)!;
    expect(t.grades).toEqual(
      expect.arrayContaining([
        { course: 'CS101', grade: 90 },
        { course: 'MATH200', grade: 85 },
      ]),
    );

    expect(() => addGrade(id, 'CS101', 95)).toThrow();
  });

  // getGrade() returns the correct grade, but throws for missing student or missing course.
  it('getGrade returns correct grade; throws for missing student or course', () => {
    const id = addStudent('Frank');
    addGrade(id, 'CS360', 100);
    expect(getGrade(id, 'CS360')).toBe(100);

    expect(() => getGrade(999999, 'CS360')).toThrow();
    expect(() => getGrade(id, 'NONEXISTENT')).toThrow();
  });
});






import * as client from '../client/client';
import Express from 'express';
import * as http from 'http';
import transcriptServer from './transcriptServer';
import { AddressInfo } from 'net';
import { setBaseURL } from './remoteService';
import * as db from './transcriptManager';

/**
 * Tests for the Transcript Manager. This test suite automatically deploys a local testing server
 * and cleans it up when it's done. Each test is hermetic, as the datastore is cleared before each
 * test runs.
 */
describe('Integration: Transcript server + client', () => {
  // The server instance, once deployed for testing purposes
  let server: http.Server;

  // Set up the server once before all tests run
  beforeAll(async () => {
    // Deploy a testing server
    const app = Express();
    server = http.createServer(app);

    // Add the transcript server's routes to the express server
    transcriptServer(app);

    db.initialize();

    // Start the server on a random, free port, then fetch that address and configure the client to use that server.
    await server.listen();
    const address = server.address() as AddressInfo;
    setBaseURL(`http://localhost:${address.port}`);
  });

  // Tear down the server once all tests are done
  afterAll(async () => {
    // After all tests are done, shut down the server to avoid any resource leaks
    await server.close();
  });

  // Clear the datastore before each test to ensure hermetic tests
  beforeEach(() => {
    // Reset the in-memory DB before each test
    db.initialize();
  });

  // POST /transcripts returns 201 with a valid ID for a name.
  it('POST /transcripts returns 201 with a valid ID for a name', async () => {
    const { studentID } = await client.addStudent('Nodir');
    expect(typeof studentID).toBe('number');
    expect(studentID).toBeGreaterThan(0);
  });

  // POST /transcripts returns 400 when name is missing or empty.
  it('POST /transcripts returns 400 for missing name', async () => {
    await expect(client.addStudent(undefined as unknown as string)).rejects.toThrow();
  });
  it('POST /transcripts returns 400 for empty name', async () => {
    await expect(client.addStudent('' as unknown as string)).rejects.toThrow();
  });

  // GET /transcripts/:id returns 200 for valid ID, and 404 for a missing one.
  it('GET /transcripts/:id returns 200 for valid ID, 404 for missing', async () => {
    const { studentID } = await client.addStudent('Laylo');
    const t = await client.getTranscript(studentID);
    expect(t.student.studentID).toBe(studentID);

    await expect(client.getTranscript(999999)).rejects.toThrow();
  });

  // GET /studentids?name=… returns all IDs for a given name.
  it('GET /studentids returns all IDs for a given name', async () => {
    const a = await client.addStudent('Ali');
    const b = await client.addStudent('Ali');
    const ids = await client.getStudentIDs('Ali');
    expect(ids).toEqual(expect.arrayContaining([a.studentID, b.studentID]));
  });

  // DELETE /transcripts/:id returns 204 and actually deletes the student.
  it('DELETE /transcripts/:id returns 204 and deletes the student', async () => {
    const { studentID } = await client.addStudent('Zara');
    // We only care that the call succeeds (204). Some HTTP clients may return an empty body.
    await client.deleteStudent(studentID);
    await expect(client.getTranscript(studentID)).rejects.toThrow();
  });

  // POST /transcripts/:studentID/:course adds a grade (201), but duplicate or invalid grades return 400.
  it('POST /transcripts/:studentID/:course adds grade, duplicate or invalid rejected', async () => {
    const { studentID } = await client.addStudent('Umid');
    await expect(client.addGrade(studentID, 'CS360', 95)).resolves.toBeDefined();
    await expect(client.addGrade(studentID, 'CS360', 97)).rejects.toThrow();
    await expect(client.addGrade(999999, 'CS360', 95)).rejects.toThrow();
  });

  // GET /transcripts/:studentID/:course returns the correct { studentID, course, grade } object.
  it('GET /transcripts/:studentID/:course returns correct object', async () => {
    const { studentID } = await client.addStudent('Olim');
    await client.addGrade(studentID, 'MATH101', 88);
    const res = await client.getGrade(studentID, 'MATH101');
    expect(res).toEqual({ studentID, course: 'MATH101', grade: 88 });
  });
});

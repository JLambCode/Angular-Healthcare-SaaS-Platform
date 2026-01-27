import express, { Express, Request, Response } from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import Client from 'fhir-kit-client';

dotenv.config();

const app: Express = express();
const port = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// FHIR Client Configuration
const fhirClient = new Client({
  baseUrl: process.env.FHIR_SERVER_URL || 'http://hapi.fhir.org/baseR4'
});

// Health check
app.get('/health', (req: Request, res: Response) => {
  res.json({ status: 'ok', service: 'FHIR Integration Service' });
});

// Get FHIR server info
app.get('/api/fhir/metadata', async (req: Request, res: Response) => {
  try {
    const metadata = await fhirClient.capabilityStatement();
    res.json(metadata);
  } catch (error: any) {
    res.status(500).json({ error: error.message });
  }
});

// Search for patients
app.get('/api/fhir/patients', async (req: Request, res: Response) => {
  try {
    const { name, identifier } = req.query;
    const searchParams: any = { resourceType: 'Patient' };
    
    if (name && typeof name === 'string') searchParams.searchParams = { name };
    if (identifier && typeof identifier === 'string') searchParams.searchParams = { ...searchParams.searchParams, identifier };
    
    const response = await fhirClient.search(searchParams);
    res.json(response);
  } catch (error: any) {
    res.status(500).json({ error: error.message });
  }
});

// Get patient by ID
app.get('/api/fhir/patients/:id', async (req: Request, res: Response) => {
  try {
    const patient = await fhirClient.read({
      resourceType: 'Patient',
      id: req.params.id as string
    });
    res.json(patient);
  } catch (error: any) {
    res.status(500).json({ error: error.message });
  }
});

// Create patient
app.post('/api/fhir/patients', async (req: Request, res: Response) => {
  try {
    const patient = await fhirClient.create({
      resourceType: 'Patient',
      body: req.body
    });
    res.status(201).json(patient);
  } catch (error: any) {
    res.status(500).json({ error: error.message });
  }
});

// Update patient
app.put('/api/fhir/patients/:id', async (req: Request, res: Response) => {
  try {
    const patient = await fhirClient.update({
      resourceType: 'Patient',
      id: req.params.id as string,
      body: req.body
    });
    res.json(patient);
  } catch (error: any) {
    res.status(500).json({ error: error.message });
  }
});

app.listen(port, () => {
  console.log(`⚡️[FHIR Service]: Server is running at http://localhost:${port}`);
  console.log(`📡 FHIR Server: ${process.env.FHIR_SERVER_URL || 'http://hapi.fhir.org/baseR4'}`);
});

import express, {Express} from 'express'
import { routes } from './routes/routes';
import cors from 'cors';
import { errorHandling } from './middlewares/error-handling.middlewares';
import { log } from './middlewares/log.middlewares';

const app: Express = express();

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(log);
app.use(routes);  
app.use(errorHandling);

export { app };


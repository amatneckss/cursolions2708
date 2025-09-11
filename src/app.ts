import express, {Express} from 'express'
import { routes } from './routes/routes';
import morgan from 'morgan';
import fs from 'fs'; 
import path from 'path'; 
import { database } from './database/database';

(async () => {
    console.log(await database.query('select now() as data_atual', []));
})();



const app: Express = express();

const firelog = fs.createWriteStream(path.join(__dirname, 'storage', 'access.log'), {flags: 'a' });

app.use(express.json())
app.use(express.urlencoded({ extended: true }));

app.use(morgan('combined', { stream: firelog }));

app.use(routes);  

export { app };


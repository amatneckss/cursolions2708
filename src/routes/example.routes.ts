import { Router } from 'express'
import { ExampleController } from '../controllers/example.controllers'
 

const exampleRoutes: Router = Router(); 

const exampleControllers = new ExampleController();

exampleRoutes.get('/hello-world', exampleControllers.helloWorld); 
exampleRoutes.get('/test-error', exampleControllers.testError);
export {exampleRoutes};
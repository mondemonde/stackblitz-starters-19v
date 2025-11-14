import { Component } from '@angular/core';
import { bootstrapApplication } from '@angular/platform-browser';
import { ProductsComponent } from './pages/products/products.component';

@Component({
  selector: 'app-root',
  imports: [ProductsComponent],
  template: `
    <app-products></app-products>
  `,
})
export class App {}

bootstrapApplication(App);

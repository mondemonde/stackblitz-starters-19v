import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SupabaseService, Product } from '../../services/supabase.service';

@Component({
  selector: 'app-products',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './products.template.html',
  styleUrl: './products.styles.css'
})
export class ProductsComponent implements OnInit {
  products: Product[] = [];
  loading = true;

  constructor(private supabaseService: SupabaseService) {}

  async ngOnInit() {
    this.products = await this.supabaseService.getProducts();
    this.loading = false;
  }
}

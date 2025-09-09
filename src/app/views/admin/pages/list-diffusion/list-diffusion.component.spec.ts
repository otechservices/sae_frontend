import { ComponentFixture, TestBed } from '@angular/core/testing';

import { ListDiffusionComponent } from './list-diffusion.component';

describe('ListDiffusionComponent', () => {
  let component: ListDiffusionComponent;
  let fixture: ComponentFixture<ListDiffusionComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ListDiffusionComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(ListDiffusionComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

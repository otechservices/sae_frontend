import { ComponentFixture, TestBed } from '@angular/core/testing';

import { PrimestatutComponent } from './primestatut.component';

describe('PrimestatutComponent', () => {
  let component: PrimestatutComponent;
  let fixture: ComponentFixture<PrimestatutComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [PrimestatutComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(PrimestatutComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

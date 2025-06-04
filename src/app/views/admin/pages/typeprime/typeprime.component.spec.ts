import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TypeprimeComponent } from './typeprime.component';

describe('TypeprimeComponent', () => {
  let component: TypeprimeComponent;
  let fixture: ComponentFixture<TypeprimeComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [TypeprimeComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TypeprimeComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

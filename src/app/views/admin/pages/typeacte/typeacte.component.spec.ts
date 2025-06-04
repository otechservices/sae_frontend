import { ComponentFixture, TestBed } from '@angular/core/testing';

import { TypeacteComponent } from './typeacte.component';

describe('TypeacteComponent', () => {
  let component: TypeacteComponent;
  let fixture: ComponentFixture<TypeacteComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [TypeacteComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TypeacteComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

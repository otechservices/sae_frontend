import { ComponentFixture, TestBed } from '@angular/core/testing';

import { UAComponent } from './ua.component';

describe('UAComponent', () => {
  let component: UAComponent;
  let fixture: ComponentFixture<UAComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [UAComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(UAComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

import { ComponentFixture, TestBed } from '@angular/core/testing';

import { JoursferieComponent } from './joursferie.component';

describe('JoursferieComponent', () => {
  let component: JoursferieComponent;
  let fixture: ComponentFixture<JoursferieComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [JoursferieComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(JoursferieComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

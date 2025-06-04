import { ComponentFixture, TestBed } from '@angular/core/testing';

import { NotationagentComponent } from './notationagent.component';

describe('NotationagentComponent', () => {
  let component: NotationagentComponent;
  let fixture: ComponentFixture<NotationagentComponent>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [NotationagentComponent]
    })
    .compileComponents();

    fixture = TestBed.createComponent(NotationagentComponent);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});

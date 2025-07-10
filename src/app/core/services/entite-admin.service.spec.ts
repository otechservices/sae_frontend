import { TestBed } from '@angular/core/testing';

import { EntiteAdminService } from './entite-admin.service';

describe('EntiteAdminService', () => {
  let service: EntiteAdminService;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(EntiteAdminService);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});

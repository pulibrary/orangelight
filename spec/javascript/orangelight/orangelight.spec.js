import { orangelight } from '../../../app/javascript/orangelight/orangelight.es6';

describe('clickable browse rows', () => {
  let location;

  beforeEach(() => {
    document.body.innerHTML = '<header></header>';
    location = { assign: vi.fn() };
    vi.stubGlobal('window', { location, addEventListener: vi.fn() });
  });

  afterEach(() => {
    vi.unstubAllGlobals();
  });

  it('opens a call number record when a non-link cell is clicked', () => {
    document.body.insertAdjacentHTML(
      'beforeend',
      `<table><tbody>
        <tr class="clickable-row" data-href="/catalog/991234567890">
          <td><a href="/catalog/991234567890">PN842 .S539 2006</a></td>
          <td class="title">Book title</td>
        </tr>
      </tbody></table>`
    );
    orangelight();

    document.querySelector('.title').click();

    expect(location.assign).toHaveBeenCalledWith('/catalog/991234567890');
  });

  it('opens a browse list row without changing its encoded facet URL', () => {
    document.body.insertAdjacentHTML(
      'beforeend',
      `<ul>
        <li class="clickable-row" data-href="/catalog/?f[author][]=A%26B">
          <span class="label">A &amp; B</span>
        </li>
      </ul>`
    );
    orangelight();

    document.querySelector('.label').click();

    expect(location.assign).toHaveBeenCalledWith('/catalog/?f[author][]=A%26B');
  });

  it('leaves clicks on the actual link to the browser', () => {
    document.body.insertAdjacentHTML(
      'beforeend',
      `<ul>
        <li class="clickable-row" data-href="/catalog/991234567890">
          <a href="#record"><span>Call number</span></a>
        </li>
      </ul>`
    );
    orangelight();

    document.querySelector('a span').click();

    expect(location.assign).not.toHaveBeenCalled();
    expect(window.location).toBe(location);
  });
});

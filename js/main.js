// Website entry point. Wires up the shared DS components on the page.
import { hydrateIcons } from './components/icons.js';
import './components/popover.js';
import './components/modal.js';
import { initTextFields } from './components/text-field.js';
import { initSelects } from './components/select.js';
import { initAccordions } from './components/accordion.js';

hydrateIcons();
initTextFields(document);
initSelects(document);
initAccordions(document);

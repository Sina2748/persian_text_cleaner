// Prints what the original Virastar (JavaScript) produces for some text when
// only the given options are enabled. Used to get expected values for tests.
//
// Setup (in any scratch folder, not inside the Dart package):
//   npm install virastar
// Usage (from that same scratch folder):
//   NODE_PATH="$(npm root)" node /path/to/tool/virastar_reference.js \
//     fix_arabic_numbers,fix_english_numbers "text 1" "text 2"
const Virastar = require('virastar');

const [optionList, ...texts] = process.argv.slice(2);
if (!optionList || texts.length === 0) {
  console.error('Usage: node virastar_reference.js option1,option2 "text" ["text" ...]');
  process.exit(1);
}

const options = {};
for (const name of Object.keys(new Virastar().defaults)) options[name] = false;
for (const name of optionList.split(',')) {
  if (!(name in options)) {
    console.error('Unknown option: ' + name);
    process.exit(1);
  }
  options[name] = true;
}

for (const text of texts) {
  console.log(JSON.stringify(text) + ' -> ' + JSON.stringify(new Virastar(options).cleanup(text)));
}

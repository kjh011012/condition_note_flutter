import { runCapture } from './capture_shared';

runCapture('flutter').catch((error) => {
  console.error(error);
  process.exit(1);
});

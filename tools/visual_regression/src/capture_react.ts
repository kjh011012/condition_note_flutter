import { runCapture } from './capture_shared';

runCapture('react').catch((error) => {
  console.error(error);
  process.exit(1);
});

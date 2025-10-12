import { killPort, killPorts } from './src/index.js';

async function examples() {
  try {
    // Example 1: Kill single port
    console.log('Example 1: Kill single port');
    await killPort(3000);
    console.log('✓ Port 3000 killed\n');

    // Example 2: Kill with verbose
    console.log('Example 2: Kill with verbose');
    await killPort(8080, { verbose: true });
    console.log('✓ Port 8080 killed\n');

    // Example 3: Kill UDP port
    console.log('Example 3: Kill UDP port');
    await killPort(9000, { protocol: 'udp' });
    console.log('✓ UDP port 9000 killed\n');

    // Example 4: Kill multiple ports
    console.log('Example 4: Kill multiple ports');
    await killPorts([3000, 8080, 5000]);
    console.log('✓ Ports 3000, 8080, 5000 killed\n');
  } catch (error) {
    console.error('Error:', error.message);
  }
}

// Run examples
examples();

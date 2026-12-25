This is a [Next.js](https://nextjs.org) project bootstrapped with [`create-next-app`](https://github.com/vercel/next.js/tree/canary/packages/create-next-app).

## Getting Started

First, run the development server:

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

You can start editing the page by modifying `app/page.js`. The page auto-updates as you edit the file.

This project uses [`next/font`](https://nextjs.org/docs/app/building-your-application/optimizing/fonts) to automatically optimize and load [Geist](https://vercel.com/font), a new font family for Vercel.

## Learn More

To learn more about Next.js, take a look at the following resources:

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.
- [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

You can check out [the Next.js GitHub repository](https://github.com/vercel/next.js) - your feedback and contributions are welcome!

## Deploy on Vercel

The easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

Check out our [Next.js deployment documentation](https://nextjs.org/docs/app/building-your-application/deploying) for more details.

## Deploying to AWS Lightsail

Pushing to `main` runs `.github/workflows/deploy-lightsail.yml`. The workflow builds a Next.js standalone bundle in `deployment/`, uploads it to the Lightsail instance, installs it as a release under `/var/www/portfolio/releases/`, updates the `current` symlink, and restarts the `portfolio` systemd service.

Add these GitHub Actions repository secrets:

- `LIGHTSAIL_HOST`: the instance's public IP address or DNS name
- `LIGHTSAIL_USER`: the SSH user (the provided systemd unit defaults to `ubuntu`)
- `LIGHTSAIL_SSH_KEY`: the private key for that SSH user

The workflow retrieves the instance's SSH host key with `ssh-keyscan` at deploy time. Pinning a host key verified out of band is more secure against man-in-the-middle attacks.

On an Ubuntu Lightsail instance, install Node.js 20 and provision the deployment directory and service once. From the repository root, copy the service unit to the instance, replacing `<LIGHTSAIL_HOST>` with the same host used in the Actions secret:

```bash
scp deploy/portfolio.service ubuntu@<LIGHTSAIL_HOST>:/tmp/portfolio.service
ssh ubuntu@<LIGHTSAIL_HOST>
```

Then, on the instance:

```bash
sudo mkdir -p /var/www/portfolio/releases
sudo chown -R ubuntu:ubuntu /var/www/portfolio
sudo install -m 644 /tmp/portfolio.service /etc/systemd/system/portfolio.service
sudo systemctl daemon-reload
sudo systemctl enable portfolio
```

The service unit expects Node.js at `/usr/bin/node`; adjust `ExecStart` if Node.js is installed elsewhere. Allow the SSH user to restart only this service by creating a sudoers drop-in with `sudo visudo -f /etc/sudoers.d/portfolio-deploy` and adding:

```text
ubuntu ALL=(root) NOPASSWD: /usr/bin/systemctl restart portfolio
```

The existing Nginx site should proxy to `127.0.0.1:3000`. To build the deployment folder locally after installing dependencies, run `npm run build:deploy` from Bash.

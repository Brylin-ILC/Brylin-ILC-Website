# Brylin Independent Learning Centre website

The static website for brylin.co.za. It's plain HTML, CSS and a little JavaScript, with no build step and no paid plugins, hosted free on GitHub Pages.

## Structure

```
index.html              Home
montessori/index.html   Montessori (Elliot Academy)
primary-school/         Primary School
high-school/            High School
contact-us/             Contact Us
404.html                Page-not-found
assets/css/style.css    All styling (colours and fonts are at the top)
assets/js/main.js       Menu, sliders, popup, contact form
assets/images/          Photos and logos
assets/docs/            PDFs (application forms, fees, policies)
scripts/fetch-assets.sh Copies images and PDFs from the old site
```

Page URLs match the old WordPress site (`/montessori/`, `/primary-school/` and so on), so existing links and Google results keep working.

## First-time setup

1. **Get the images and PDFs** (while the old site is still online): go to **Actions → Fetch assets from old site → Run workflow**. It downloads everything into `assets/` and commits it. If the old site is already offline, copy the files from the handover backup (`wp-content/uploads/...`) into `assets/images` and `assets/docs` using the same file names.
2. **Turn on GitHub Pages**: go to **Settings → Pages → Source: Deploy from a branch → `main` / root**. The site will appear at `https://brylin-ilc.github.io/Brylin-ILC-Website/` for testing.
3. **Contact form**: sign up free at [web3forms.com](https://web3forms.com) with `admin@brylin.co.za`, then replace `YOUR-WEB3FORMS-ACCESS-KEY` in `index.html` and `contact-us/index.html`. The key is public by design, so it's safe in the repo.

## Switching the domain (go-live)

Do this only after testing the github.io link.

1. Copy all the existing DNS records first, especially **MX** (email), TXT and any `mail`/`webmail` records.
2. In the domain's DNS (Absolute Hosting), set:
   - `A` records for `brylin.co.za` → `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   - `CNAME` for `www` → `brylin-ilc.github.io`
   - Leave the MX/email records unchanged.
3. In **Settings → Pages → Custom domain**, enter `brylin.co.za`, save, and tick **Enforce HTTPS** once it's available (this can take up to an hour).

## Everyday edits

- **Change text**: edit the page's `index.html` on GitHub (pencil icon), then commit. The site updates within a minute or two.
- **Replace a PDF** (e.g. new fees): upload it to `assets/docs/` with the **same file name** to replace it. If you use a new name, update the links that point to it.
- **Announcement popup** (matric results): it's at the bottom of `index.html` (`id="popup"`). Delete that block to turn it off.

## Costs

Hosting is free (GitHub Pages) and so is the form service (Web3Forms, free tier). The only cost is the yearly renewal of brylin.co.za.

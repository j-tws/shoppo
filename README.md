# Shoppo
TLDR:
Check sales at Woolworths and Coles in one place.

Normally you'd have to open two websites to compare specials. Shoppo puts them on a single page so you only look once.

You can access the website here https://shoppo.au/

## Built with

A small Rails app. You log in with your Google account.

## What you need to run it yourself

You only need these if you want to run it on your own machine:

1. A Google login (OAuth client ID and secret).
2. A residential proxy IP — the supermarket sites can block you otherwise. (You may not need one just for local use.)

## Quick start

You'll need Ruby 3.4.4 installed.

1. Install everything:
   ```sh
   bin/setup
   ```

2. Add your Google login keys to the app's secret settings:
   ```sh
   bin/rails credentials:edit
   ```

   Then fill in:
   ```yml
   google_client_id: your-client-id
   google_secret: your-secret
   ```

3. Start the app:
   ```sh
   bin/dev
   ```

4. Open http://localhost:5000 in your browser.



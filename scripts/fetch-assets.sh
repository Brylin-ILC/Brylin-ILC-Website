#!/usr/bin/env bash
# Downloads every image and PDF the new site uses from the old WordPress site.
# Run once from the repo root, BEFORE the old site is switched off:
#   bash scripts/fetch-assets.sh
# Then commit the assets folder. If the old site is already gone, copy the same
# files from the handover backup (wp-content/uploads/...) into assets/images and assets/docs.
set -u
BASE="https://brylin.co.za/wp-content/uploads"
mkdir -p assets/images assets/docs

IMAGES=(
  2022/10/BrylinLogo.png
  2022/10/Elliot-Academy-Logo-optimized.jpg
  2022/10/brylin-backgrounf1.jpg
  2022/10/brylin-background2.jpg
  2022/10/brylin-background7.jpg
  2022/10/high-school-image3.jpg
  2022/10/high-school-image5.jpg
  2022/10/high-school-image6.jpg
  2022/10/brylin-image.jpg
  2022/10/brylin-image5.jpg
  2026/09/photo-1-768x1024-1-optimized.jpg
  2022/10/Basic-White-11.png
  2022/10/Basic-White-12.png
  2022/10/Basic-White-37.png
  2022/10/Basic-White-48.png
  2022/10/left-quotes-sign-01.png
  2022/10/montessori.jpg
  2022/10/montessori-image2.jpg
  2022/10/montessori-image3.jpg
  2022/10/montessori-image4.jpg
  2022/10/montessori-playdough.jpg
  2022/10/montessori-puzzles.jpg
  2022/10/montessori-learn-how-to-knit.jpg
  2022/10/montessori-hoolahoop.jpg
  2022/10/montessori-hopskotch-1.jpg
  2022/11/BrylinMontessori_20221101.jpg
  2022/11/BrylinMontessori_20221101_2.jpg
  2022/11/NSC-Sub-1.png
  2022/10/primary-school-image4.jpg
  2022/10/primary-school-image5.jpg
  2022/10/primary-school-image6.jpg
  2022/10/primary-school-image7.jpg
)

DOCS=(
  2026/11/Application-Form-Brylin-2026.pdf
  2026/11/Application-Form-Elliot-2026.pdf
  2026/08/Brylin-2026-High-School-Fees_.pdf
  2026/08/Brylin-2026-Montessori-Fees.pdf
  2026/08/Brylin-2026-Primary-School-Fees.pdf
  2026/09/CHECK-SHEET-Gr-R-12.pdf
  2026/09/CHECK-SHEET.pdf
  2026/09/CODE-OF-CONDUCT-UPDATED-JANUARY-2026.pdf
  2025/08/Copy-of-UNIFORM-REQUIEMENTS-2025-GRADE-1-TO-3.pdf
  2025/08/Copy-of-UNIFORM-REQUIEMENTS-2025-GRADE-4-TO-7.pdf
  2025/08/Copy-of-UNIFORM-REQUIREMENTS-2025-GRADE-R.pdf
  2022/10/D6-COMMUNICATOR-Gr-R-12_compressed.pdf
  2022/11/D6_compressed.pdf
  2026/09/DEBIT-ORDER-Gr-R-12.pdf
  2026/09/DEBIT-ORDER.pdf
  2022/11/DRUG-ALCOHOL-AND-TOBACCO-POLICY-HIGH-SCHOOL-Gr-8-12_compressed.pdf
  2025/08/MEDICAL-INFORMATION-FORM-FROM-2023-LATEST_compressed.pdf
  2022/11/MEDICAL-INFORMATION-FORM_compressed.pdf
  2025/08/PLAGIARISM-POLICY-HIGH-SCHOOL-Gr-8-12_compressed-1.pdf
  2022/10/POPI-POLICY-PARENT-AGREEMENT-AND-CONSENT-DECLARTAION_compressed.pdf
  2022/10/PROGRESSION-REQUIREMENTS-POLICY-LETTER-TO-PARENTS-FOR-SIGNING-Gr-1-7_compressed.pdf
  2022/10/SUPPORTER-CARD-APPLICATION-Gr-R-7_compressed.pdf
  2026/09/UNIFORM-REQUIRMENTS_Sep-2026.pdf
  2022/10/VERIFICATION-AND-REFERENCE-DOCUMENT-Gr-2-12_compressed.pdf
)

fail=0
get() { # $1 = path under uploads, $2 = target folder
  local out="$2/$(basename "$1")"
  if curl -fsSL "$BASE/$1" -o "$out"; then echo "ok   $out"; else echo "FAIL $1"; rm -f "$out"; fail=$((fail+1)); fi
}
for f in "${IMAGES[@]}"; do get "$f" assets/images; done
for f in "${DOCS[@]}"; do get "$f" assets/docs; done

echo
if [ "$fail" -eq 0 ]; then echo "All files downloaded."; else echo "$fail file(s) failed - copy them from the backup."; fi

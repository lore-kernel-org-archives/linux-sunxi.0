Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298582;
	b=x0Q72cXe61zxVqfdfUI3YHT4QoPty2+/9FMfE8GOTxsw4vSHTPiZIi3vrKyOCeXd637V
	 q53WdyY82nfNzG05e8AA8WDoHg2Xh0dMgsGz9KzPYmqLzYsok453YSLYJ8+M/1/BhQH9t
	 m6iJxPXQYBEHYXkD5V0pmY0n2eBDAyoKi6VpkQ0eFIseL7vUxUHxU6FfCJg4/8esJTU3r
	 n40XkHb2r5mbu1EoBqxSbKG/WP65ReR0qc5dyHgD8zORjlz9RJBMYZsRb+Y4PLOXJvlR3
	 +MbwAmczINPr3/0VEoIbTmxpZtutRHGifU9mdU2/6ZMT0b8wMTTDKbIHU488yZQL3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298582;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gr5x0UW/xL72qT6W4b6B4zqcKjxjINFXquBqZGqRNWI=;
	b=0XVHokoHOgj5oLtt576qqdwWRA2+c0jt7cmUCgmsyb685PGrsASIbJcx8Ele9XmGTCud
	 gaOxGg5tXjqQgWed1XH7l2j3+DGUthfnqrS9sFoR6EFVz6BBIcn/bLKXCMd3qk4fDwibs
	 ABpK1OOjnx3lmWHPBd+Ya/VIZ8KzHbNjrEZmewNBoHNlsz+SIqdT4tAiukLKf7+Vp8OZX
	 mswEnRtm9UTCEe3Shxe/n3+qDNzJLzKxNpViRTS6nwqTGpp+3efbOkCoFDfl3tKz7jlLu
	 cJnQSWH9ddJ2Wgp/UvZ8X1X6Opx5Xejw0gdDZkWLauY2kN8NIZERT7bX2zyY2LDS+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=uDtopL8V;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C54606A31F
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 15:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=uDtopL8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798298576;
	bh=Gr5x0UW/xL72qT6W4b6B4zqcKjxjINFXquBqZGqRNWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uDtopL8Vz9+SmgoUJlbKT8fz7PVbDWXPMXtHLyW249EpnFyJ2xalVjhxbbJwE3UJr
	 OI/Z5GDBVVaJiGUmFIE5I5ECDdzVmMmlY6DKdL99u9mN9wfbSBkwI9ad8P9znHollk
	 C+GwwkcoZUja+kC4mKJzYi9x2BPslhpSlT1Edsxw=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 56B0D061; Sat, 26 Dec 2026 23:21:43 +0800
X-QQ-mid: xmsmtpt1798298503tn7oh0u9g
Message-ID: <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
X-QQ-XMAILINFO: NWEwCzsFJJ7Km80aqriKLbk7pol0HtFnJBuYzDJRpRTDIlzyYl7vpvhqODfRJm
	 599GE4WWj4FGW3BSyoAILHMCenXUCiZeFbu/FM43zOcl9zBPmsAnfiACzAsP/iQnhu0JNztWGX8J
	 W3NQflQv/7rnnf21cQhL/KZ7XFGemm9NThAAVLLpFiQkNdEsEPRjNjEQMH+tHQqcPoZ3nWTyve77
	 77X53A1UiAuSQJQvlyzqS01CZAEsX0wQKyRvC2HJawfwWzl22DKXTgrrK9AfUCWPkmNGJrZELNSb
	 setTGhqZWAY8n3SRZ+uOFh5P3gozURmlrM/SNWM2ulAmezw/Q+FJ7zHg6g2h8vcHn8u336ZST+UA
	 iG4SYOXo0yPSJvKGP5wT2pR3+CxYdKNWBc/uW3l+G9eoHIabJ/1x02BKdidXJFK9sPYtfw+oRzbC
	 09axf7xxZU37sJi1AXQRWXpcBXiOscGny2kwQPgQ8ynINn4OgKxd6Oa9JAf2h4WWFK4Rzv7TxoS+
	 CAHU4VzyhQ8B8VBMnqyEv5G417EP8i6KmNn/ALB8DcHHanwfE7DGL0ZN3L7wAPyiA+3i6r0qI5XC
	 xa8lBFGqB0DBZD4xxf3sJRy6otOPu+KbcmsntT+fpz9o938DFXXIk79DatMdiGAfpdVWHlsOTDV3
	 it/EVeJ++G9XlcH6MXzErkQrywk/2YL9K9bZmEEhILy5O02NpCskpM8n6kVPSW+7mmXOLZT7DrLZ
	 tgOOb7HTj41zDYlBYmKShvqZf7FMRRS+wfy6Ftg2m4tXe8y0thZsASckTldvIapApFQzmhsrua7V
	 B3tZ2VH+1gB2ZxHN5aTO7yd0XnlAZbCi6vPRsUZ8kNdzyjCHJdZtFxUu7lNWqv/DcRx1Ndr0Wus1
	 rqspSxXG8ENK2YXI+mdPghJl5677uZtLkDDLRp35ESwMsHKrnoSlATogt0EUO+90u7dspl/XYuzR
	 bWUHnZSVeRIeHC8i+1j3uPBsISCotsDZOChaWYZ4WLjh4ExxTE7LcRtdQXgAj4/3kG5xi+ZmLbB8
	 CONdZAeqGPUs5UdGddUNnAA7tBxfow6vWqtq6hl/EMXweG2P5svvIyiZvLjXq574qeaBhKzNKYoo
	 PytC2CFbS+/XJ8ISNW59Nl9Y010u+cP3vengE2
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: [PATCH v2] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sat, 26 Dec 2026 23:21:42 +0800
X-OQ-MSGID: <20261226152142.90562-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261226144549.74490-1-conleylee@foxmail.com>
References: <20261226144549.74490-1-conleylee@foxmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Conley Lee <conleylee@foxmail.com>

Micron MT29F64G08CBABA is an 8GiB, 3.3V, 8-bit MLC NAND with an 8KiB
page, 744B OOB, 2MiB eraseblock and a 40-bit/1KiB ECC requirement. It
is ONFI 2.3 compliant, so its geometry and ECC requirements are parsed
from the ONFI parameter page.

Enable data randomization for this chip when the Allwinner sunxi NFC
controller is used. This is an empirical workaround for the erased-page
and uniform-pattern ECC failures observed on HAOYU MarsBoard A20, not a
requirement stated in the Micron datasheet or ONFI parameter page.

Without scrambling, writing uniform 0xFF pages (as done by UBIFS padding
nodes or when flashing sparse images) results in severe program disturb
and uncorrectable ECC errors on the A20 NFC; uniform 0x00 pages also show
elevated bitflips. With scrambling enabled, all patterns read back
cleanly.

Set NAND_NEED_SCRAMBLING in micron_nand_init() when the ONFI model
matches "MT29F64G08CBABA" so that controllers with a hardware randomizer
(e.g. sunxi NFC) can enable it without duplicating geometry in
nand_ids.c. The suffix "WP" on the tested part (MT29F64G08CBABAWP) is
only a package/lead-free code and is not part of the ONFI model string.

Verified on HAOYU MarsBoard A20 (sun7i, sunxi_nand.c, BCH 40-bit/1KiB),
test region 0xC0000000..0xC1000000 (16MiB, 8 eraseblocks), comparing the
same board/NAND with scrambling disabled vs. enabled by this change:

  Pattern / test                   scrambling OFF        scrambling ON
  ---------------------------------------------------------------------
  write 16MiB of 0x00, read x3     MATCH, ~4000 bit      MATCH, ~4680 bit
                                   corrected per read    corrected per read
                                   0 ECC failures        0 ECC failures
  write 16MiB of 0xFF, read x3     8/8 blocks MISMATCH    MATCH, ~4310 bit
                                   +16384 ECC failures   corrected per read
                                   per read              0 ECC failures
  nandtest 3 passes x 2 reads      PASS (on clean         PASS
  (pseudo-random data)             erased NAND)          0 ECC failures

Both kernels were booted from SD card with the same DTB. With scrambling
disabled, writing 0xFF produced repeated pseudo-random data on readback
(e.g. b1 41 9d 05 ...) and 100% ECC step failures; with scrambling
enabled, all patterns read back cleanly with zero uncorrectable ECC
failures.

Signed-off-by: Conley Lee <conleylee@foxmail.com>
v2: Clarify that scrambling is an empirical workaround for the
    Allwinner sunxi NFC controller on HAOYU MarsBoard A20, not a
    requirement stated in the Micron datasheet or ONFI parameter page.

---
 drivers/mtd/nand/raw/nand_micron.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_micron.c b/drivers/mtd/nand/raw/nand_micron.c
index 8807b8aade41..476fcc0a5c6a 100644
--- a/drivers/mtd/nand/raw/nand_micron.c
+++ b/drivers/mtd/nand/raw/nand_micron.c
@@ -499,6 +499,11 @@ static int micron_nand_init(struct nand_chip *chip)
 	if (mtd->writesize == 2048)
 		chip->options |= NAND_BBM_SECONDPAGE;
 
+	if (chip->parameters.model &&
+	    !strncmp(chip->parameters.model, "MT29F64G08CBABA",
+		     sizeof("MT29F64G08CBABA") - 1))
+		chip->options |= NAND_NEED_SCRAMBLING;
+
 	ondie = micron_supports_on_die_ecc(chip);
 
 	if (ondie == MICRON_ON_DIE_MANDATORY &&
-- 
2.43.7


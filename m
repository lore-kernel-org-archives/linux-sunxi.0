Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296437;
	b=AKsKPBEj7aUiM2j+vNl67xSarUATqwyuGurgL2tjftfJo+YA/nKI1SLI6MCSDCJDV0g/
	 4+gEvH8qGsLxwQYIsIu/iyGFEoyWh/33XqU0ScD9PyhLDT0T79AS++kPGVzFUykKxCi4e
	 itdRjeNX6/aHvMDe5g2peysZ/CAktg3bY39iTu+zJtUJukHN6Li3ipy7ABJXVI6s1KhO+
	 Q8Y1ECu/MFlOoEVt/asHE3ckGesCuYBUEMsEcIsotNK1e/wJNj4HtJbFsAh9kyJLWEr6T
	 ZSdrWodCg4OPuAFKnL2EQT+fEytYab5z1e7gfaJqoTYrB0Cg4WFjurcWYzudCGBsGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296437;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SoqTybcNNmz7yZqfJOJJ598qhxo24c+qMmm04mlncYA=;
	b=UbcHmHNcmBCRTA9D89E8+su1ZwLnZaMKC2QOrYIsZoPEmztef/E0bNOFJynHO6FjFTE6
	 imYxUH0EpBK1FftH0jctHe7wv9aSiU3A8xzVhiW8A3/tY0i4qU/VS7kCT87p9HbzHc8ft
	 4jNwOLt2UsUTZAjRgot8vICQYQ7lkG0Q1rCudxYlk146phmwqFuJi6iB4bOxU3f27Y/fL
	 DaSY/cxUIOLTRhC3zFLWZykPhOpEmNg1nQiXWIZcVXUyBiFdJwxSUjKlLhtKiOiYB/63x
	 fA6Uxgp9KRJc83bIgd9sjB4kcqNIXQXvAgUBz+BlahjHDGsakZ2MtjxOblRB3xpsPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oDriGtIC;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28840606A31F
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 14:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=oDriGtIC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798296426;
	bh=SoqTybcNNmz7yZqfJOJJ598qhxo24c+qMmm04mlncYA=;
	h=From:To:Cc:Subject:Date;
	b=oDriGtICjJbvSHqg0E8OVDse+YM/ETNS+/jFDarng4fa5f8q2JKtP7NcBtJRdb2Gr
	 lFtTgfFc3CX7KNs9DZulAkwapOJh9hIrTW5uzQDdfPPMm+gPipAj6b7Eckr5GTmb5b
	 HhPP19iiKERFXkbIWxfK3oH4UNRU6BJFreIFEOH4=
Received: from BROOKSLI-MC5.tencent.com ([2409:8a55:4e3a:fa20:b1d7:5f93:3cf3:418c])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B711FEBD; Sat, 26 Dec 2026 22:45:49 +0800
X-QQ-mid: xmsmtpt1798296349tw7hfqd53
Message-ID: <tencent_AEAA056FA51F5BCE4D8905E56C121E0AEF08@qq.com>
X-QQ-XMAILINFO: NMiAo2azIaDAtrPc+w+MzYFRzuBuR5rO8hdqwKh8r1bN8Qy0j/cjL9FGNcymrn
	 EQkuAbtl8HlWYN+YNI9ZewMgi1Q8SfiKA1E7igWAD2RTfFDPUpJivk9TDoswCl3jOQvCDbiaCdsK
	 k+Gi0goD6pbPiXjIX6MRJY3dSkQwuiYgjllQO3eGpfy1xumcWyvy2PK6VeUo9eothwmKTmKrpOqz
	 sDPGO2GElFPjWwtVhAETyVAIdMD2BwqctDo4Hy1MGHGPZpeTc2sO01laQTZs4fqWz45Gn6zl8ncI
	 4LyDnM4KOcXHXhyEU6b5kPMbW9OGrOcCyyw5eK2HNIV81n5RXWV6Yfjq4EJw7dhSX/ag2LtscjMt
	 AiwvezO1+XMp5W5WNnV5h9fHnhGY1IyMIEtO5pMONPxkpFqpdIBidoZJuaJBOPffdehid+IHuaa/
	 yyxuyjc0ESfFCrtcIwcE6LaZcXLNpXhmzMkGDi/8aaXFJB6KeFWqAXXFgFKFUI15X6coeAzEbSKL
	 7/StpaRG2Mwz+5yL3uGZGPnaU9u9afoIwNHIa9SaUxpvWPAFQGBTkU+vljKMrSDTJWdW/QEYNWcw
	 XlLfqRaa0YX3vnlAF+VOGpcbu9mrGfUlelhLcrfwSK1KlcLAUPZf/lwSnh7Dap67mW0IrP9rL3HJ
	 sN5cftCxo8z84Lp7y7I5WEN+/G7Fwfvz22oskjKjtp0t6jeN2sdTGwGJGFqqjrByx4IqbpOQiR37
	 6wltXiWZf6wUPSi1Fe3ue/o/1Jscp1uK8duOKGZEC82oKr1YVgRiX28Smjj/hrxpFqPwII6mVh/m
	 QNzpSoWpj1CoT/8OZA38YJrB1HYG7qGSeaUe7zsq5PGjZ60pvA9q9qwr0Uh6yVtAsIt9DKgW/3Pg
	 Nd1oVvm/izksylYLMTxx0MoFrljopmlp7JYwjuvpMPy0Dp+AzwIUhaBnrCrpr7NvasceKP855Xm5
	 uCAnlwoh/SHSa8Jv+ET5UuHFBMyAad5OIsG+0MgOepWQ5xx+OqO8eehq85C4uO5gpUww58S0/OE1
	 1Vyz0fkQkY02X8J96srJzWPLgkxEAUKeYe9bEwITuGJ89YTiCg55VK6A8gPavFHBuQQfG/83ToeL
	 PTmrwAqKbcWGsKS+/RPOZAOF16aSPO8FvSAnpfHIHvkEkTjV4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-USESPAMBG: true
From: conleylee@foxmail.com
To: linux-mtd@lists.infradead.org,
	miquel.raynal@bootlin.com,
	vigneshr@ti.com
Cc: richard@nod.at,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Conley Lee <conleylee@foxmail.com>
Subject: [PATCH] mtd: rawnand: micron: Enable scrambling for MT29F64G08CBABA
Date: Sat, 26 Dec 2026 22:45:49 +0800
X-OQ-MSGID: <20261226144549.74490-1-conleylee@foxmail.com>
X-Mailer: git-send-email 2.54.0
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
from the ONFI parameter page. However, the ONFI parameter page does not
advertise that this chip requires data randomization (scrambling) to
limit program disturb on uniform data patterns.

Set NAND_NEED_SCRAMBLING in micron_nand_init() when the ONFI model
matches "MT29F64G08CBABA". This enables the controller's hardware
randomizer (e.g. the Allwinner sunxi NFC randomizer) without duplicating
geometry in nand_ids.c. The suffix "WP" on the tested part
(MT29F64G08CBABAWP) is only a package/lead-free code and is not part of
the ONFI model string.

Without scrambling, writing uniform 0xFF pages (as done by UBIFS padding
nodes or when flashing sparse images) results in severe program disturb
and uncorrectable ECC errors; uniform 0x00 pages also show elevated
bitflips. With scrambling enabled, all patterns read back cleanly.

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


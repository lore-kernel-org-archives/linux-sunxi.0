Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806005;
	b=VI0SUrszXYvk4AfCQSxTVGhPAI/kNjWPaUhGPrtQd4fg0Eo4bP7seTNwQ0b1YR8L68NS
	 uG86Jeroq4dE5jUHVyZTWhEiU+rgtBMeMn/uOapSl2VBP4ha1bA3fmsLFTPFDCmeI7rwb
	 AQZXkHrNcBmEH3vwnWc2qqN9cirsye8NLRww/N2C+FqwNDh+RMs1Jneh67FvSwaTpmzSz
	 CBuAYsj4Onqpa4KK6WPwt8bVwC5ygPbJQX3a+vYv6VqdoCuEo1YyXGiMWLk3PU5hZ073Z
	 zkfRSiRSr/6VI5jOs4knbOiTTeXrKeO4M9EdDpzCpmBmhV4y60+cZwub9EGoRgZkRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806005;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02e97K73vMCzNvwu7g8EDVaDs5cW27E+3lXwmKYqKO8=;
	b=MP15hzom6W9MuGWflV0aejhyMLvJoV0zXsm4G5Ju9Rozm46HT8K0E+BsCPP695l1GbR5
	 ItsGIlhY+G6o1QG/RCk1p/EnbdQ3X6hvAtvwjdSCaqR1lIfRTqnFI7nNJ3P6LAC2zE0DM
	 ApqhvmMFTj1QE2cLCaKNT7+nQDNhTLcgr9EUGu5doimXEEXGFhNxDbCCirCm49RkdLQ6E
	 Qsy2U8+qrB/nY29ilPDfZdOBMQq7nLtTEMLFGjNX5GRVAswsHpjOw+d6oq/E/ogKVp3A2
	 CesajB4MWVgPlVHJJ8HppvBSWhGRw+Jbi175SXhYPG0/pD6R07OSeZvnT4twSsKgZqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=idN2HCWe;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17E2606A33F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 22:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17E2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=idN2HCWe
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id C9DAC4494C;
	Mon, 21 Dec 2026 09:33:15 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=02e97K73vMCzNvwu7g8EDVaDs5cW27E+3lXwmKYqKO8=;
	b=idN2HCWesozyjuaRCwICh1HWMJ3vU3LLZcsLccfpBfQaMMl3qof0CHhT7UjANfLf3Z0Kl+
	b9RsPYxDXhoxFbrlaCAQOGNJFGfvL0Ian+ceagcXzaJ1Cewy6W9Ge/+BecreCJhnYf09VL
	jmQ5xflCVwcYLB43TqB3wkxCzCC9NevxDWa6Qcm8u6drrnuDZkLAK04x6c6kZdZ4nJDLWf
	U3uwUySbMUS27t89lmjt5xB1TA+O4PhWYjY+q4x2Sgf5AQ+nl24Dv7wrhPxUnNsjXdnGMQ
	UT+Xf04XXNPUrQWZvlTfXrwoyW4GzDUaAHGuratMP1QJgIkLTBJ+EXeedZyvjA==
X-GPT-Reason: Legitimate personal/development traffic: a Linux
	kernel patch submission titled "[PATCH v4 3/8] usb: ohci-platform: Add Allwinner A733 support" sent
	by/from Alastair D'Silva <alastair@d-silva.org>, which is one of
	the listed personal mailboxes on d-silva.org, so the From domain
	matching the recipient domain is fully consistent. The body contains
	only technical content — matching the "allwinner,sun60i-a733-ohci" compatible
	string in ohci-platform — plus a Signed-off-by trailer, with
	no marketing copy, no credential or payment requests, and no urgency
	or scare tactics. No URLs are present at all, so there is no
	display-vs-target mismatch or shortener to evaluate; authentication
	results and Return-Path/Reply-To details are not shown, but nothing
	in the visible content suggests unsolicited marketing or phishing.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	=?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 3/8] usb: ohci-platform: Add Allwinner A733 support
Date: Mon, 21 Dec 2026 09:32:49 +1100
Message-ID: <20261220223254.3478569-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220223254.3478569-1-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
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

Match the standalone allwinner,sun60i-a733-ohci compatible in
ohci-platform so the Allwinner A733 OHCI controllers bind to this
driver.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ohci-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/ohci-platform.c b/drivers/usb/host/ohci-platform.c
index c2a90a4ed793..8fbdc3598f2f 100644
--- a/drivers/usb/host/ohci-platform.c
+++ b/drivers/usb/host/ohci-platform.c
@@ -334,6 +334,7 @@ static int ohci_platform_restore(struct device *dev)
 #endif /* CONFIG_PM_SLEEP */
 
 static const struct of_device_id ohci_platform_ids[] = {
+	{ .compatible = "allwinner,sun60i-a733-ohci", },
 	{ .compatible = "generic-ohci", },
 	{ .compatible = "cavium,octeon-6335-ohci", },
 	{ .compatible = "ti,ohci-omap3", },
-- 
2.53.0


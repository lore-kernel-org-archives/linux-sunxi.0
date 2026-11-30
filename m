Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004221;
	b=FR0gdnOCaL4Dfnh1gTO5NMi7xw9GcV7xxDDSUgCL4qB6RvibXteZAcEFCpnygQn3W3TD
	 lB6EAAcKi+5B69V2/F98MSJD0MURb0QTG8TMeRRsxQNl4q2IDCRl53l4qShOQfakCBHDv
	 L7pY0+PcYd5asvMr5t75k3k0mijw+I/MOHQLuI8i3GqHgiulSyKGqZRnwX/6o9Ih84VhO
	 usAPsb1Tb428sEiSMZJgEGB90kMO+KTI7rMsLHMFj9zggT8uJ+eorL4VfI8sgYJQspmra
	 7ThlbUHz3W88j0CjzVjY4eSTq/K3EicTQI9o7dijQkRHOxoZDvHevpLFJzh45GQjSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004221;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=;
	b=1VGsPF+6m2dCyn1YaJ4UkEGAD3NJcMp503CaGV86KSu311BDRxQ/cNxYWwwCGtAEPGmG
	 h2teZhHLExQVGSEBmyBqroinkJv7NuvNHp4FLyZsuO0CBZ9czdkifqkayPU5sWVQun8In
	 NUCGa0k4XVqG+m51WnZGHSeuS22Ic01jx0QaQiu8BL4wA23JcIdSspL7aihsBPP41NFPa
	 QsbGZgOJI3LZRQ8f1r5RytFW7w2r7L5kxpnp41VE3gNITETGyAKAFtzyu8yF6NClQDq0J
	 M6xr8GKwbDRB1v2bRh7f37H2r6zl4RZovmDTC4dj2EppzRQ6+jrFiyex9ea72ZdB/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=L588JsMf;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11469606A32A
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11469606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=L588JsMf
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5B0FB4585A;
	Mon, 30 Nov 2026 13:03:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SaxT1UdeYr/MMX7gUWqGK5YI4SUF6NHb3+JuaCi3Pkw=;
	b=L588JsMfpeVKiZqYhObtaZUZRz/bBm9VLifTrUNhjUGGAav+ABpDIgDbiDwNAboZHPmPDY
	kIW4J6b+HNAFX+YAOiuIlsMnAiBhqz/Is9aZ8EsezSIJ9v4PTtYzwLI8wnWKKHMF8dNmxt
	1fDzI+SXydi4llkY2DZWJgPvipgTjDWiszf60mnEdcNA+2OITNhDfjeY6q1/xy/DJVwl9d
	QndcTDxns17sNP7UU1XDAmbyLv48CEd0hSGdsdZCIawwXvsnfo2a2t5HRyosBq5w2PJjrE
	IrGsIy7B5zi5mWq4ISLIb2W79G7nOvmULKhp6gFPStg0M3EwJGCHOGq0G9ah9w==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The intended mailbox (alastair@d-silva.org) aligns
	perfectly with the sender's identity (alastair@d-silva.org) and
	the content is a technical patch description for a hardware project.
	There are no indicators of phishing, no urgency or fear tactics,
	and the lack of URLs is consistent with a standard developer mailing
	list or technical commit message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Olivia Mackall <olivia@selenic.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 4/4] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable Crypto Engine
Date: Mon, 30 Nov 2026 13:02:53 +1100
Message-ID: <20261130020253.3574516-6-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020253.3574516-1-alastair@d-silva.org>
References: <20261130020253.3574516-1-alastair@d-silva.org>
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

Enable the Crypto Engine TRNG on the Xunlong OrangePi 4 Pro.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index df70967264ed..f63fe124d108 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -27,6 +27,10 @@ memory@40000000 {
 	};
 };
 
+&ce {
+	status = "okay";
+};
+
 &mmc0 {
 	vmmc-supply = <&reg_dldo1>;
 	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
-- 
2.53.0


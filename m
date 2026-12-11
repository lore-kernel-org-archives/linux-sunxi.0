Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027204;
	b=MBy5SviuqFmQHVB+oyj0akfLZvMQQ7+ccJhavquQxWwxQGRDF/viy8EENthogPPEDL/a
	 y7Cuvyu+XS5c3DQwItK5Hz1qk7mtG3q8vECVtpaD7kzSFeB71b/QE8HHrpqHaHTKXU1a+
	 zBLn3EepC46HLeoDwsvCKE3o/H+4c+gH+tcWYPEnhH6WYKsgopF1DYR0gr62WThbb1T2m
	 tdPb9TZz0saStiJBnvIeF0xunaOVZXYiZWevbf18D1QYt8K/1Rpi0WUeNz+Se2QKIj2ci
	 EJF1mWPvwq656T5kc2gVPTqB+SkuI8WwFTrOVjmz9QnXVue1I6varT86VZg1znIlgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027204;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5JPpFY0hECrEe9mCnFOBWYTmJnbrH34kIgbOGhGkD9I=;
	b=4d3bOqQnJj3KTy8514+R0feZ0gjqYbRYcgmJGQ0jhJysGijJw8FS58bH7daFXET+rwT0
	 s2x15WiGW2gBhwbvvE64UZAd8iJteZqXgDdsr+fLsTHji6ine9ONtlN0pRwKcwFb2iDuH
	 qQyI0jrn9h35e7UlcJdR2hXMsyjJy4wjKnIil+hkitLxwFCs4VoIcaWJLcxkjJ9nxaN/E
	 GJvIwvJL8uQmnI8zxS9c9RE0ESjjPKnOSBCr+kFQBLBqCFH5cdIkYYBYM2hWYgQwqFJQX
	 fpSxFf+JOFm3khZrb7lnOJYP5hY54QhTiKZ4zWYxVORK0Hd/X+T/e+361Vls3g3X5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GuSj7s3C;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226D7606A325
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 22:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 226D7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GuSj7s3C
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 0B1E54015B;
	Sat, 12 Dec 2026 09:13:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797027194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5JPpFY0hECrEe9mCnFOBWYTmJnbrH34kIgbOGhGkD9I=;
	b=GuSj7s3CWmjbotTSuxNRwU+lFuII6ZiHaLJXzoLW28MMb9wpGfAkmPHkO4c6AjLsaoDIwD
	kTFYGFkMmukTA6IFTkLVtRdSBsd8FPbQ6hJkIa/r3GVKIKxn9shYhKGM/N/+7WlzM3K0Pi
	kQHF1FiSdoGpxU76d40hUMv3OhSUYDX5+Z/KcEi5e48Z9BjV1xlKK0PgzQExpezzZhgBbL
	sqNQbVskGmW+ke0uVwAgHiRVelzN5tsPt77O+xuThL9E+03erKFtpwdTtrimD5KpMf2B6V
	6HW0Li50Ql+tHfkaAA6fKSWt+XSFlRrgrlDU5Fru7vWXsb5QRRsSAhMgpb2sZw==
X-GPT-Reason: This is a legitimate personal/professional correspondence.
	The email is a direct reply to a technical discussion regarding
	a Linux kernel patch (dt-bindings), and the sender's domain (d-silva.org)
	matches the recipient's personal domain (alastair@d-silva.org),
	indicating a trusted, established communication channel. There
	are no phishing indicators, no marketing content, no external links,
	and no urgency tactics; it follows a standard technical peer-to-peer
	workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Daniel Golle <daniel@makrotopia.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 MSI-Lite0 clocks
Date: Sat, 12 Dec 2026 09:13:13 +1100
Message-ID: <20261211221313.1154022-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207205542.GA3317366-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org> <20261130013002.3513695-3-alastair@d-silva.org> <20261207205542.GA3317366-robh@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Rob,

On Mon, Dec 07, 2026 at 02:55:42PM -0600, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 12:29:57PM +1100, Alastair D'Silva wrote:
> > On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
> > fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
> > consumers holding references to these gates, clk_disable_unused() shuts
> > down the shared fabric and breaks GMAC0 link-up and DMA.
> > 
> > Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
> > allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
> > them directly instead of marking the clocks critical in the CCU driver.
> 
> As mentioned elsewhere, these look like bus/interconnect clocks, not 
> clocks that go to the h/w block.

We originally asked to mark ahb-msi-lite0 and mbus-msi-lite0 as
CLK_IS_CRITICAL in ccu-sun60i-a733.c, but received pushback on keeping
them enabled unconditionally in the CCU driver.

The A733 has no interconnect driver yet. Would wrapping GMAC0 (and any
other masters behind MSI-Lite0) in a "simple-pm-bus" node that holds
<&ccu CLK_AHB_MSI_LITE0> and <&ccu CLK_MBUS_MSI_LITE0> be acceptable?

For context, the in-flight A733 USB2 and USB3 bindings (not yet
accepted) currently list <&ccu CLK_MBUS_MSI_LITE2> directly in the
peripheral clocks. We can align those too if simple-pm-bus (or another
bus/interconnect binding) is preferred.

Alastair

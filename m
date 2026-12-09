Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818114;
	b=LbO01lgUJWdhNPbKENu8IJmj05ne5/FuxDIDmqngOPannIAEri0/nJQph+m5BTyShgbw
	 BJjJ1ejWxUL2YeAy7Q6/I1tbNiPk8MrXYpB7a9o0NSmqvTEMqDXLko7s7+4iswPMzehgP
	 Yj6N+leznVsXhT66XAa5fKwRkAHUydZbnbuM+/gV+YVBDRhhV2MbokiI7daTUBDCteUnK
	 zpO2UQ9B4F23JOXC+RVhZjg3N5Z8/XlKV8sD0xiDLmS36r8YJciVNIIn63ti1+g+kqfsJ
	 mO8sejiYDqnzv2rM4qmyh1P/2MOZP2D7BnikAGpoI/jHHzDToJtMUJ1z+0W3x4TR05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818114;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=G8piKgV5ukhOGN0eLt0USsXk59V04JIKCsTplvwmc0w=;
	b=V92eevhNVbduKYkXWfS3TUOz9/ZTR9EWMxgWeoiDDlvP4OvdCOWTKFl75XhcLMVo8c2C
	 /FjBP0vAt0O0kIj/RMfV7ig68b7nYRykKk7vFyigLm3tQYICTHiWyDOkU8ScTrFpJU4KQ
	 yrQ4IlxY6tbXpWtbe46XBULYDUqBG+VyTOz0VMUhgq8FsQXfp/7RQmxWqHm0TbtHWFmnV
	 9CvmwYRBr+DTmKpnyS5y1IoBIwkwFGjlvceQGNtRhkRmSUj4YsVNPdqy81OHSOq6JmPvi
	 SYtliQ80ZzZt9/BY7y5FOwf39GWYk4rbkmUAcwmx9wfGsiw1CqNNkfK5rDuoxlNCM3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC07A606A32D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 12:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC07A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbEsB-000000000rJ-3f1v;
	Wed, 09 Dec 2026 12:08:24 +0000
Date: Wed, 9 Dec 2026 12:08:20 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Jacob George <jacob@by-ai-for-ai.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 7/7] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
Message-ID: <axlEtGBOtGYII6u4@makrotopia.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-8-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130013002.3513695-8-alastair@d-silva.org>

Hi Alastair,

On Mon, Nov 30, 2026 at 12:30:02PM +1100, Alastair D'Silva wrote:
> The Orange Pi 4 Pro connects A733 GMAC0 to a Motorcomm YT8531 Gigabit
> PHY over RGMII without PCB trace delays, relies on the PHY 125 MHz
> CLK_OUT for external GMII TX clocking (allwinner,rgmii-clk-ext), and
[...]
> +	phy-mode = "rgmii-id";
> +	phy-handle = <&ext_rgmii_phy>;
> +	phy-supply = <&reg_swout1>;
> +	allwinner,rgmii-clk-ext;

On my Orange Pi 4 Pro (V1.3.2), measured with iperf3 at 1000 Mbit/s
full duplex:

- EXT_GMII transmits nothing, with your v2 arrangement (rgmii-id, RX
  clock inversion, PHY TX delay, no MAC delays) as well as with the v1
  delays (rgmii, MAC delays 2160 ps TX and 3780 ps RX). The MAC counts
  the frames as sent, none reaches the link partner; receive works.
- INT_GMII with the v1 delays loses about 2 % of the transmitted frames
  at any rate, so TCP transmit falls to 69 Mbit/s.
- INT_GMII with your v2 arrangement works: TCP 900 Mbit/s transmit with
  2 retransmits in 60 s and 632 Mbit/s receive, UDP transmit without
  loss up to the 291 Mbit/s the board reaches, and 26 receive CRC errors
  in 8.4 million frames. Bidirectional, transmit drops to 152 Mbit/s
  against 927 Mbit/s receive, which I have not looked into yet.

So the v2 delays are right for this board, but its transmit clock has to
be the internal one, and the DT should not set allwinner,rgmii-clk-ext.
On which board revision, and with which delays, did INT_GMII stall for
you? If it was with the v1 delays, that is the 2 % loss above.

For transparency: an LLM coding assistant was used to analyse the board
runs and to draft this mail. The results come from runs on the board.

Thanks,
Daniel

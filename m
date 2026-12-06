Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592801;
	b=Mge9Te4xamb00724iPM3DVMNUVFe3dLwEsxe+uwWExKgXsqMSpkz9Sv40mJy7Qe/lfdO
	 5rbujOsA5G+idRMKwbrEC0DQtqUBWWiNwVlauZL74eyNHGsfJLRM0leh/K2Z2eIsmB2QC
	 qFyidhZTWS3K3nSVtx0bKIMQ8LKw7FV3vLoMq4kdOzliao7LPw5cyLfdkPc524cTCfUwX
	 5h9w+mzYrzNavPYZ2HrFJTHVA/7x2QDHHlxEL84A0IM16J+lw1qL4UPCPHKbelzIWpwhv
	 LhuVeI75aoVi96KbFEAjHqlOfiXE6R+I9zAvciAorGhTZjX9IKY1cNMDflrUH0E7B9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592801;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LtL5BByDScshuZ1WSKHQvvfP6rWfUGRj/zQEBt0vmE0=;
	b=LYp/DhtDxk92vDwM6bG8RpDnJIcdAaK0FSVM4ZWJjKJWOhS6DD11z5Ik+pyC29Wkj4Jo
	 O2f2qjGry/SAx+O4AfMk8kPmtndWDp+L2uvMxu7CSjA+un/ykfPTApfvrb7nu09LGMq+q
	 XkqgHT7VzW2bqVNeQuHm6NHMGwXL+fcvSEAD9CcEYycKlcQkF8YZUs503g4B3wra7a1LE
	 EwW8s02r23HEIUiXi3LVmxcF/qWJtRq8SafwKVEbzsR/tzAZ+/t15E05rXqjblwF/arQn
	 ho9RuoRJOh1tuYu6cnCiZrRiwj0CqK4hB6SMYRNPMFQUrUx2alWGpmC8kiVH9rqSosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ti+FWGTx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02CE606A332
	for <linux-sunxi@lists.linux.dev>; Sun,  6 Dec 2026 21:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ti+FWGTx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C623E4E418E7;
	Sun,  6 Dec 2026 21:33:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C345601DE;
	Sun,  6 Dec 2026 21:33:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ACEF111EA1A86;
	Sun, 06 Dec 2026 22:33:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796592795; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LtL5BByDScshuZ1WSKHQvvfP6rWfUGRj/zQEBt0vmE0=;
	b=ti+FWGTxHK43RY8UENj92ANflbaQEauPyB437G9aIc0xvuswaJwqR3M/Cds58lyZThUNjc
	i5L96Qtal2+8TFbcxqG0uNrIHIXrYLQlp22Rur2RGyx3TfwCQYHQH92zZ3M/Efhly/LMcE
	eofuwDp9wlc9JbfhRyMknrA61a8iagAN5JULb2tMzyrEoZR85o3Z84WLAAQYFhz+IIif9C
	bsqEQHwHsgUwLecMqr3R0gV7TXlQ+XcxSFnEcpRq9hqtI8XHZNHAbhkOCFa5sHtnFC04Lk
	YXA6UenxEEKtXG9iKlaNK62Q7Im+bMH9qXyALBw8tZyerrdvJnHMModv5U6sLA==
Message-ID: <1eecfe24-5778-408d-b8c6-54d5e53e3a4f@bootlin.com>
Date: Sun, 6 Dec 2026 22:33:06 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: service DMA channel status from the MAC
 IRQ in multi-MSI mode
To: =?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>,
 netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev
References: <20261206201447.29596-1-paulojjj@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261206201447.29596-1-paulojjj@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Paulo,

On 12/6/26 21:14, Paulo José Rolim Braga Filho wrote:
> In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
> events are signalled on the per-channel interrupts, but abnormal DMA
> channel events can be signalled on the common MAC interrupt. This was
> measured here for RBU; the other abnormal events (RPS, FBE, ...) are
> expected to use the same line. stmmac_mac_interrupt() only handles the
> common MAC events: it neither reads nor clears the DMA channel status, and
> it always returns IRQ_HANDLED. Once such an event is raised, the
> level-triggered MAC interrupt therefore stays asserted and the CPU taking
> it is stuck in an endless interrupt storm.
> 
> Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
> this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
> Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
> the board within about a minute: right before the hang the eth0:mac count
> jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
> reads 0x44c5 (AIS and RBU set).
> 
> Service the DMA channel status from the MAC interrupt handler too, as the
> shared interrupt handler does. With this change the same test runs for
> 600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
> rx_buf_unav_irq counter, about one per second.
> 
> Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
> Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
> Assisted-by: Claude:claude-opus-5-5 [Claude Code]
> ---
> Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
> also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
> dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
> would be welcome.

I'm not sure what kernel you're basing this on, but this should already be
fixed on the net tree :

https://lore.kernel.org/netdev/20261113103236.2184751-1-maxime.chevallier@bootlin.com/

Can you give this a try, see if it solves your problem ?

Thanks,

Maxime


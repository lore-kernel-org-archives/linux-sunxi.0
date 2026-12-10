Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891310;
	b=V6ioQRCMHzNULyoE8+rCEPuVVZcQijjYMEjCUcwaoFO+k5r7hhNgnLt/tqerzSvBtU//
	 Y7nU3VoITM9OGIW3IWgIbMj0DrF0HZFQm6HWy5rNcOWWI8IGxKq1wY3jQ4KysV8H/p5Mf
	 fR77yjIpXAY2s7Cu7P8powLoov1lcfF+iWbrHwbrql1NhxR8UCY6SxpSUxvHCdDRlAQo8
	 ctI+B/SmiFPuqj7ruMr3b2MwHkOTAWN7DhRw2RB4u4lQzecQbOVV3Rmb/mGYlbNjXxgCP
	 /lNw3zkcwzmx3T9K2/bvVX7Fj4r8MbHB48Un5qiTKhQVjEnFb9fVetwKa654jpdcEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891310;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=;
	b=dpUAeagCfTn8WuQ7fsr5ihrRaih1V4GmEvD0Nh7JOfWnkUrCGfF8FSsic/jv/hB+qb9u
	 9HrWtoQj5mXo3U3muAR50ENUN3HH5oz9ymLFtQMunUhKdHuEZFm+AZbQdPnYveURd2V11
	 4Z6CC/ejNdvw+4/vqU1oEbrqHgDUdjWoHRSRSsbc7DTs2WPyEnQqCFRd58Rm66ENdkiGa
	 tjO6+U55V1TfZgpYTQk2evsbzg6Ufuutpbt41TImZzL/O9S0nduT3ZblWbYP5AETqEN2p
	 rd5KKipiaybhiEnHberKePz48sQYyAcDunH5kn8CRSKbi/XdsQIM3blky5wBlyBv4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mKzlNkHw;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F71606A323
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 08:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F71606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mKzlNkHw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9FB40C08CB6;
	Thu, 10 Dec 2026 08:28:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E6A3604ED;
	Thu, 10 Dec 2026 08:28:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B5EB11ED18CA;
	Thu, 10 Dec 2026 09:28:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891306; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=C5WvOqSafh5AFj1BfynCaFxFeDg7ToJD6yg14+kbggA=;
	b=mKzlNkHwZZJaWcN0807K3x4QKtgt1XeVdvmdInzVS0qzxs2rVlkIcRA+mbeLvgUUDBGzuE
	XQXbToYDEUdA7In+pKMVSXKlzB51Kp3bTMz2ERXbBxdyH4prCKEsl5sSZCkm5DRTLM19s+
	wO3X7BOheF4otBllQpgeYjMSq5IjfFHdWXYaj6aZlqL5ZqSWtg2GIY20fv4q+OdcXobHou
	PxBt2617Ei6PbR6MrSN0c9UMPlFQs8PQwOv29qNwf5K9Y7zpys7P3AzlVNMQh1LYruTPzA
	Hfli3aPituS4DUEvPLALJZpceJN+jzHeuEuAccbvmtlSO2ZQgHOcclzMCkprhw==
Message-ID: <f9738396-9933-4df9-8f9b-95e79b84430d@bootlin.com>
Date: Thu, 10 Dec 2026 09:28:16 +0100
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
Subject: Re: [PATCH net-next 1/2] net: stmmac: implement ndo_set_rx_mode_async
 callback
To: netdev-bot+sashiko@kernel.org, lorenzo.bianconi@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mcoquelin.stm32@gmail.com,
 alexandre.torgue@foss.st.com, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org, rmk+kernel@armlinux.org.uk, jacob.e.keller@intel.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
References: <20261207-stmmac-rxc-clock-fix-p0-v1-1-9ae54485710b@oss.qualcomm.com>
 <179686467423.3148.4449783753922969804@kernel.org>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <179686467423.3148.4449783753922969804@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/10/26 02:04, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Four stmmac ethtool self-tests now fail every time:
>   stmmac_test_hfilt, stmmac_test_pfilt, stmmac_test_mcfilt and…

> [Severity: Medium]
> Does this break the filter tests in stmmac_selftests.c?

Yes it does :

https://minimaxwell.github.io/stmmac-ci/days/2026-12-08/series.html#s-30e572aea5dc-stmmac-selftests

But, that's not a reason to reject this work though. If there's any
issue here, it's the selftests.

[cl|s]ashiko says to use netif_rx_mode_sync() in the selftests, so far
it doesn't seem to be a function used in drivers, but for selftests I'd
say this could be acceptable ?

Lorenzo, can you add a fix for the selftests in this series ?

Maxime


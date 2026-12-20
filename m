Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729649;
	b=Af7UEuVgZei3mC7V/e8jDR7HGIlBXcyeZ6v++RM1ETVnyambqWkgGWm89wOcDKHStwLb
	 5xH0Oob9b+gUdIWNp0hzmY7zrGUR9ni14iJngqwMv9KYwTNcTICjv0bV+2hHKIhGrJZoM
	 LQCaTV1pYHEp3w+HmqhXHdIV/I16n4NgKV0WQo4uVDOCiijjPHA3K/YVMGRbvuMr2Emm8
	 I/L5+HjCx56zhcbnhT0jsEiDb3hHgWn7R7tDo884ByM4Wd5qOg45D8oJRTdhr8yTaR3IW
	 rkWjZnro/LIw/ijmcGM1JUzoPXctyM8kIMCKMOfRAfutGHW9uJaVLxZpmGTMrEfFYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CIWIhD/CrH8mzoYd+15eG/QxJLBaqCl9zu3SjUuzcVY=;
	b=ZgxzZW365RQGcMFXddD/c/uLd9dwZVT0+atqANkb0fbd0mfCreXXbHP4ibsJNVFZzOhD
	 wwnh5I0i98brVN77a8xfcVgXT6tNONKI8eQz6+mx7tV99xUFwiuuhMNbiNM6wRN29AYOg
	 i5nB8nAs0zeAR6lMFGpEi0Yol9tvO+CsGOqHKrZ+YIwl1yWpCWeSRScS3vTUHuq/a8kyg
	 hl5u5Pok2JXEKMZ/19LaBXfYfv+yhM7yDinYxRn6N4u9NWuGDk8YlPj7GNbUUQNUDlRnZ
	 E+cGSZk5FaECFOJHxmHJw1npnDbEzsudGRrOV/dIeaiBnhiDvxZTa86o68iZ0ZPLe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUpONN2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F88D606A332;
	Sun, 20 Dec 2026 01:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUpONN2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825D61F000DC;
	Sun, 20 Dec 2026 01:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729649;
	bh=CIWIhD/CrH8mzoYd+15eG/QxJLBaqCl9zu3SjUuzcVY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iUpONN2fgr26NVzV0ZFEkN6vnCptpP8YzLZ+BVwxxxMSk5lqptuCKWsC3QdTITxGA
	 00YMkhuPL2iXG64oM3uTuBhwxXzaocZ0qoh1BIPAHqa9oFqKsiQRw2bFVuoRIypH5m
	 nzRJquGO3a9QziZnE4jRnK7JX6Pd877tJWfm9M6nTs4Wxmn0KwSU83Oubf+qIUtcqV
	 WtRF0QZWSmaWBR6w4+pFCZj5dYZSC6QMHsf1Os/yQmPEidVCvMLSwd6P7xSMjckrkj
	 1Dhwmd4yLUNMGTQgW9a6JARrb/AwrT74jxSoNHbIi0TNQjHmYcdGQt0CBba1zQNx/r
	 Wl4Nfv8ueH9iA==
Date: Sat, 19 Dec 2026 17:20:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn
 <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, Ong Boon Leong
 <boon.leong.ong@intel.com>, Sam Edwards <cfsworks@gmail.com>, Oleksij
 Rempel <o.rempel@pengutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v6 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
Message-ID: <20261219172047.118f9377@kernel.org>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
	<20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 12:04:30 -0700 James Hilliard wrote:
>  struct mac_device_info {
>  	const struct stmmac_ops *mac;
>  	const struct stmmac_desc_ops *desc;
> +	/* Defaults to the descriptor format's decoder unless the MAC overrides it. */
> +	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
>  	const struct stmmac_dma_ops *dma;
>  	const struct stmmac_mode_ops *mode;
>  	const struct stmmac_hwtimestamp *ptp;

Could you double check this is the right place to stick a callback in?
I noticed there's no existing callback here but when trying to
investigate if there's a more usual place i realized series no longer
applies..

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729581;
	b=HCgeAaq8PxRdlsX5N4eTHsaCrKlJiYnVPL8NlFxnJ4Vij2jz3NWTHWgpzWGETqc+DM+I
	 rnScW1DQHO9iZDShFs/tMeE7iqDBMmV/OsfIZ5vEWzvmJATpsYDvoCOMEMGGAfI8ibhro
	 Z/ePShaiWLNDimH/DbK5uAdsgNj7rI3sPmQwQoliRzTzgbhWuO00aRZbY2HKgH/wICKsi
	 UaGBlgrbvS99f8by8HOf450SdIxaVCB6hKUSh+RSlDm/g/1AB5X6J+VxvgRImrNJjOhIy
	 03VKWqqKRW/Aituo6FYJQzSRrxkxznL4XWa/nstMLzkKhzAEVNMgQJc8sdZfzZC8MIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W7INL1IsGuVyx8f7rmJOEqurpRQVcyrIEn/bqVv5sj4=;
	b=ZTUrViJ3lrwQpUnjswq4KQXlSwYjJ5irPDb/U5Msr6obEXWhHPvEmxsI2lny20oo9ffO
	 O3hZ0OgZpe6uFIzf+NmnZVNBxfdqLnUj5NfWM5+sFy8ibzMRuvaJqjEdWt4i8rh+ohe4h
	 RRL5PJegSGj3M64UyCW+a6vg6+38oW15kZBFOKk515Wa4hTpmOxTWXt4z1yXf/XDvF3fu
	 kavRUQni8FgMvrhIAdr4RcIj6O2i86W9+JmEINT3pzR5Q5xRcluvAwDddLX1Mhnn2nb7T
	 sjJmLCWneHmGQ7Epf8cGTX8j71NEJBtm+bNOnOAjp48QRueTyp2a+onrdo0bCNREoHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A8Rq/1V4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AE5606A32F;
	Sun, 20 Dec 2026 01:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8Rq/1V4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D48B1F000D9;
	Sun, 20 Dec 2026 01:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729581;
	bh=W7INL1IsGuVyx8f7rmJOEqurpRQVcyrIEn/bqVv5sj4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A8Rq/1V42Ffc1IKFJmXQhMvK/PmSBFrVRDXRavqbB3BWPrlfI03GqP/xD3qNndkM+
	 QGCkhP2jZPl8e6kFO9ZTsQpLXuAig4pbVQC7C9jkyiXMbijBJf3lWqlWVxyzyylE6/
	 kUVCk8Q087YkCFwS7RBSef4p3J6ZLHC6akgcBmfPryksWIjT4IogcB8/iAzzCzFEB9
	 2OrZRiy/hi1VsAaQL2V2w31phFlO1SKPZNpy9JvbU88LeTFXuPh2uhxBiPncxssdHp
	 zDZRU3UcFK7HBqKMkvQRs26kFpkV0AKayNZHLEg87+vr2W0P3hEsiJ2DwuO2YcAuX1
	 kIGDDPu+WhAnw==
Date: Sat, 19 Dec 2026 17:19:39 -0800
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
Subject: Re: [PATCH net-next v6 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Message-ID: <20261219171939.11b329c3@kernel.org>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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

On Tue, 15 Dec 2026 12:04:28 -0700 James Hilliard wrote:
> On H616 the PHY can count a bad-FCS frame even when it does not appear
> in a packet capture. Enabling rx-all lets a capture see the complete
> errored frames the MAC can forward. On this hardware, a 64-byte frame
> with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
> forwarding enabled. Both lengths include the FCS.

No longer applies :(
-- 
pw-bot: cr

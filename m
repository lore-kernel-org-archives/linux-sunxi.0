Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999017;
	b=oo+WCCU3a90kkcPC0DRP5w+DwVBXEwPII5f1UGCIsV0B3k9bqloF9F2dTvxqYNWUiijU
	 +WEU/Lx3I+0c3t/Yh6B69ifuvl+L2gvQHwx/O7OLmoANW5dS56zkH6wtykSWVEK5bljKc
	 ucLjqfZzOl/QRorYydTVV2nklRQZQitTdUMeJvvCplmmQP+W6mM07oOpgc+cGFpYxZWSZ
	 wk8WIyi9a7XSHjyFMhX+9nXHRCbCWtLcaSMiXcmCKZec+BqtkmTepyhv3qBxmrmUcLt8l
	 iXJbQERbK5kZ1OwgBsgVyQUSBlpNfsMPB085Odo2+ty9Ebcruf7sa11HdOLRfXQv3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999017;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Wqpqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=;
	b=tpQGvr6qReDhKJVztR0+vURvPUI/APNgfZOHTU5JYIEEAtb8dZcrNhFWLHvoezAJiIGa
	 CNdv7B2UW8H2ETb1+ZPH0pX6VBLZ2DFlZwi9nOBRjAyhDZ4qYPvReweBAf1vUY1i9i2dD
	 ynB1XrM+pr3iT6CuJLjdVyKsR5+QMri5lsmf/PVrSzgxmKaMKNyyVJ715L7nAwXI0jd1q
	 9TuPYtQUjEy5A0EYkHMUnde+AhHqwo3SNhbvmGavlNeep82UhT/hPYKXJUw3+rYm+S0yi
	 qdTEo3X6i0FlEwOx4YsLlxvIqOAhVHcMYzUFTMOLphL9I/s6CSV4st1jrOg+N6xqLbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qCbyd+ZL;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E0B606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 00:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E0B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qCbyd+ZL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wq
	pqvoiua2DKdfaQqeLtmpKx8caYTPZmgNgxL+E9yEo=; b=qCbyd+ZLy2qDWotqhj
	1IkhRoaugUIcM03Avkiur/Jy/8TdA1K/wbauMSAFVKqDOe1/ybm64SES1Cfc5WOu
	dHPypPp++pLrN3P05HUYUDHudJwxoC6N7/r9a7YEMPi7c30zNrWcEOd/X1//LNq/
	Jx3X0PK55sqZ+qVlYu1u5R+rE=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3t+gMxQxrEcbCKw--.30875S2;
	Mon, 30 Nov 2026 08:36:29 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
Date: Mon, 30 Nov 2026 08:35:41 +0800
Message-ID: <20261130003541.2938773-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
References: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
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
X-CM-TRANSID:_____wD3t+gMxQxrEcbCKw--.30875S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4kGF1UXFW5Wr4DZr4fZrb_yoW8ZF18pr
	ZxJ3ZxGr97AFyxWw4kuw1xt34F9r18Jw13Cr95Jr45Gw1fGF1ayr4Syw15Ca4xAwn7Jr4q
	9ryqya4xCFn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRwXocUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7Q1ShmsMxQ2IpAAA33

Hi Linus,

thanks for the review.

> > +	/*
> > +	 * Use the OF-only lookup: regulator_get_optional() also falls back to
> > +	 * a global regulator-name lookup and could bind a same-named
> > +	 * regulator that is not the supply of this bank.
> > +	 */
>
> Is that a real problem or a theoretical one?

It is a real code path, and the concrete failure is a refcount imbalance
rather than just picking the wrong rail.

regulator_dev_lookup() falls back to regulator_lookup_by_name() only when
the DT lookup fails, i.e. exactly when vcc-pX-supply is absent.  With
regulator_get_optional() "this bank has no supply" is not a permanent
answer: if a regulator named "vcc-pX" is registered later (deferred probe
of a provider, module load), pin requests made before that point return
early, while later ones acquire the regulator and start the bank refcount
at 1.  sunxi_pmx_free() then disables the rail when the last counted pin
is freed, although the pins requested earlier are still active.

With the OF-only lookup an absent supply property stays absent, so the
refcount is consistent for the lifetime of the bank.
of_regulator_get_optional() was added by Chen-Yu in 5441b6975adc
("regulator: Add of_regulator_get_optional() for pure DT regulator
lookup") and is already used by i2c-core-of-prober, mtk-pm-domains and
tcpm.

One caveat I found while checking: a few DTS files name a regulator
"vcc-pX" without wiring it as vcc-pX-supply on the pinctrl node.  On
sun7i-a20-olimex-som204-evb.dts for example &reg_ldo4 is named "vcc-pg",
the &pio node has no vcc-pg-supply, and UART3 (Bluetooth) uses PG pins,
so today that rail is enabled through the name match.  With the OF-only
lookup it would not be.  I see that as a DT description gap, but if you
would rather keep the existing behaviour, a v5 can use
regulator_get_optional() (with the absent result remembered, so the
refcount problem above cannot happen).

Mark, are you happy with the OF-only lookup here?

Thanks,
Yang


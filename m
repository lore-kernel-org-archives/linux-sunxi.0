Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797730922;
	b=28jlDjoeG4gLaiLI2+JySdATmuVH01nwMA6ihnF/yF8MrMqVrvyCzOlIxFKExW2LIYcx
	 AVms+XdnYI7qTejYFmj9O1PQ629YJkJugHBfz5/zUR2AbYVIde0VSa6ldKDaToB+KF3JQ
	 riDQ72b0S24cXm0p8yHUoXYcRdLNdsO/9gH/60HUw/hgeDnRYk94RHInGqwtKO7i8F2Vb
	 nPLqMojyMOzLbJ4JaGrnN1zMOvwzO2qxMmQYHBb9SWiU0bKttD93O6ta/6XFK+J2CLENZ
	 4qtHVBZ0uW7W8+LmoDmdHBBAwOHAiLjSrHIKHnrLua+3CxvJY6Wr+enn+ufIUyCMCuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730922;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4L0rDuQAfHi5K7zNxM3stHUEL4Urm/XlpLvRLw3JjwM=;
	b=jM2CKu5Lu0mjCMnjMLzxjiDT23FIDmsgiH/0eshkv0KL1YQIgVL4kD+dONmzpPR03YYr
	 y4AgXTz8ySjPG5B1CwoTJxVeJ+LKTJbFGEIML2yyo31qCH+a9Heep/LaBjnDENMFlPBsv
	 IpT+TO5iA94jjoqP4G33W9HQZYSiovOfRhZT0nnNMBGTFRYlOiNLi3WkJUaMXmevXr5rE
	 pi7KKLv7yq4pY/FpD05isVc0kNtaFdihI6s9wJnv4EIc0GfgNZp6wp4qCEQgmxcfT4Rdi
	 /NvHfRJDzGKY3/GGFyc7diFT7ZFVrrRLnp6vLZrtOKm7dv05Jnbhora70/SUQSbbDzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QKQ74voi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026C5606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QKQ74voi
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0DC9F2016D9;
	Sun, 20 Dec 2026 02:41:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797730915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4L0rDuQAfHi5K7zNxM3stHUEL4Urm/XlpLvRLw3JjwM=;
	b=QKQ74voic0ld49BIqjmttpYP1kqpVCyMJ/tLQ8WoiImKCQ8AXQX9iaFfXPOLveoqvlVkS5
	jOGCuUwB9Omnv8g9dYZWUZhHf+y5/AYHlZy1FdTtY8GH6BTJ73TxXZgz3saEp6kRpTKfD2
	D1sM2ALrq+UxqoB+slKrDDiljfeo+cvrkWQDxx6lnZ7BUH6wsM+Kaz/q1gawUaHvNzAK29
	ARXIEVbX0MbGHigexfaHKl1K8xibMnO0FUIiGlD7dWjiznHsQlw7TRNBmylb+Pz2LSvMFH
	H5RnxlljSY6jlyUE0RZEnbz3RugMH+y7MnSzH5Cq9A0QPpwtA8Ncd5+ZTqEajg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797730915; a=rsa-sha256;
	cv=none;
	b=AtqdlSh4kOjM3UColV9dADWf1Bj91zFHFC0hRo/oN+WEuR7/qRm65jB3CbuqRbIMj8Yq6v
	o6k2xv7VcLLgPrsN1oeMpwgFiYl3sRXEWJfBdm2YutghNm06wAfk+PRpDhqcUwGcN01moe
	S/52OJyFdbT2YZkRB4mRjzDjSjCgZapVrM4R8/biL3e7lW5aXD37TUrzU9ofBEVMcIAhjq
	fJqC5u26LAQEAo7+fBOOMnxxiJ4OO+Br23T/PSxWyPNZ48dzsCxTOE9U9hroTjdBFQYph6
	6AiGBsLsHX5Bb/QXbQ74lhSwi3Gnpq/Nh3Wlscznmu7Lkfny4D/uT886DihLcA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797730915;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4L0rDuQAfHi5K7zNxM3stHUEL4Urm/XlpLvRLw3JjwM=;
	b=SY8/xCQG+sdkzCNw6yQm4H++UJKKKDYBa9m1srP710/RwVNwmvPN21Zkes++qAqM7fSAO+
	m6AN4gDCTMLKxMVg3ZZMqmOcgt4QpMyFFF+A4rCKxov/Y1FBsDDcv4U4XHUN1MRc09RirR
	SCW4PCAcVo2eDB1Qgq5zqvsZVUQqhz1PHkg/InQTmMWW1fZG8fzOye9RRDWabfAixrC/Y7
	jSFYEg/st2K3fxbyNrkL9mjqsPK3ZexptOJW+/VBTgDRGC4MswVQ36b6iRCNiE0yEVZFp2
	HiNQEaXniXJ6TUQEpMO07uGylayr2JFKWfdumuDUhc5qVjxnuFBnNOPhuzfeDg==
Date: Sun, 20 Dec 2026 02:41:54 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, linux-can@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Message-ID: <20261220-horned-durable-cassowary-58b049-mkl@pengutronix.de>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com>
 <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
 <20261219173924.1383605-1-angelo.compagnucci@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hk572u37u6226bnh"
Content-Disposition: inline
In-Reply-To: <20261219173924.1383605-1-angelo.compagnucci@gmail.com>


--hk572u37u6226bnh
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
MIME-Version: 1.0

On 19.12.2026 18:39:24, Angelo Compagnucci wrote:
> On 19.12.2026 18:23, Marc Kleine-Budde wrote:
> > Can you tell us, how you've tested the patch?
>
> On an Allwinner T113-S3 board, with a USBtin (MCP2515) on a PC as the
> other node, at 500 kbit/s. The kernel is v7.4-rc7 with this patch. The
> board only has s2idle, and the SoC RTC alarm wakes it after 8 s.
>
> - Frames in both directions before and after resume. After resume the
>   controller is ERROR-ACTIVE with both error counters at 0.
> - I wrote 0 to the interrupt enable register before suspend. After
>   resume it reads 0x7f, so resume ran sun4i_can_start().
> - A frame sent by the PC while the board sleeps is received after
>   resume: the PC retransmits it until the controller ACKs it again.
> - With the interface down, suspend and resume leave it down, and it
>   comes up and works afterwards.
> - Suspend and resume also work with a flooded bus (about 1900 frames/s
>   and 120 errors/s, from a missing termination).
>
> I didn't test suspend with a frame waiting in the TX buffer.
>
> >> +	/* A frame still in the TX buffer is lost */
> >> +	can_free_echo_skb(dev, 0, NULL);
> >
> > Can you use can_flush_echo_skb()?
>
> Yes, it fits better: it also counts the frame as dropped. It isn't
> exported, though: only the CAN core uses it. Is it OK to export it in
> a first patch, and use it here?

Yes. A separate patch is the way to go here!

> The Sashiko review also points at races with the IRQ handler,
> restart_work and a running xmit. I'd cover them the way close does:
> disable the IRQ, cancel restart_work and use netif_tx_disable(). Is
> that the right approach?

Probably yes. I haven't done any suspend/resume handlers since sashiko
finds all the races :/

FYI:
The bus-off restart handler races with the close callback, too. It
probably needs rework in the CAN framework and in all drivers, too.
That's on my todo list.

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--hk572u37u6226bnh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaycyXgAKCRDMOmT6rpmt
0o3vAP0ZhwyIXbMFe3tlUk9yOSr8ylKTPVdrz+z6Uh4AfuId2AD/SQbnAWr4D3qZ
3t8fsf0MS5F5CPnd+qdRL80yTL2YCgg=
=VZyp
-----END PGP SIGNATURE-----

--hk572u37u6226bnh--

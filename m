Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005702;
	b=pxOAUi7F3SHM7RZK7NIgTYmpvA4uXMXWjKncmIYh9ZK6xi+ov8C0JtFZyZcpAs8pi1Pp
	 JAFgHOXEMtUha05MJ62ROH+HnFwbHbGtkq4rxEJT6pPMaaS9JkuranD0zZL9tmIn1ZcVu
	 b8V+ZxEoFwRwLKfu4yV5+2HLgWoLCTWw8T1R6CTE2HHDbyhZDXimpdl+uSDS/wrqCV8xF
	 6qu4gIEJDr3fToRB9MaXzEmPjwb/j6lnL+XKwYc61hhLYQonplbJd60BvXnXazVgf4oqJ
	 X/UhdDMAN0CFqNZEld0grTfV9XsJ6X0Q2wp7owa8cmVPu+XKIwEtN7tHlLj8HwrKVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005702;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cB5sH5GL2LNFaHHZpcLxhfUelW9TVtIHH9DIS+glvQY=;
	b=VHuNekGgyNPpryq7Lwew+Y1/BbJlvOLfbGElXJ9C0npmIe0f/Z6wOpEXZ/Z64eD2NNOH
	 2LjCRO0NqXD/LGo6Kbsu/sSMS3vG+Vzud6HNbdBgMOLh/WyHmEpZUDX9BdJvOI+yz4A4Y
	 Pm2PyoJOdPpRMCKrho31dM0cIi49DFrGnrkATq6sWD9MfUKV8ww36mVA3TfPsAd9nwqfZ
	 YCt7LbrxRPxWSYlyTKRh/EM4dRYJ6pTt9LlNeN49jGLz7aqt0HiayLYaZDr6UMw+RfrXs
	 yp7cbkbEZxiyU3klTiKoNTeZPH4XYwD84n4R2BOieiDq57XNKfPkcYzkkJ+u4YS/BPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D8E606A31D
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id C63EB37002A7
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:14:57 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id 732DEB8B738; Fri, 11 Dec 2026 15:50:24 +0000 (UTC)
X-Spam-Level: 
Received: from collins (box [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id B9C08B8B738;
	Fri, 11 Dec 2026 15:50:21 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:50:19 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
Message-ID: <axwXHTn5nmJQOASj@collins>
References: <20261210142101.2525555-1-lee@kernel.org>
 <20261210142101.2525555-8-lee@kernel.org>
 <axsLDCcI4i5oijLs@shepard>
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
	protocol="application/pgp-signature"; boundary="N98Zn9oxbvrY3XSv"
Content-Disposition: inline
In-Reply-To: <axsLDCcI4i5oijLs@shepard>

--N98Zn9oxbvrY3XSv
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

Le Thu 10 Dec 26, 21:26, Paul Kocialkowski a =C3=A9crit :
> Hi Lee,
>=20
> On Thu 10 Dec 26, 14:20, Lee Jones wrote:
> > sun6i_msgbox_shutdown() disables the channel receive interrupt and
> > immediately flushes the receive FIFO and returns to mbox_free_channel()
> > without waiting for an already-executing sun6i_msgbox_irq() on another
> > CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> > the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> > client is torn down.
> >=20
> > Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> > synchronize_irq(mbox->irq) after disabling the channel receive
> > interrupt and before flushing the FIFO.
> >=20
> > Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> > Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1=
fd2f9
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> >=20
> > v1 =3D> v2:
> >  - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the pos=
ted
> >    MMIO write before calling synchronize_irq()
>=20
> Maybe this would deserve a quick comment in the code, the corner case of
> synchronize_irq being called before the write is flushed due to
> reordering seems legit but not particularly obvious.

On second thoughts, I'm not even sure the read really helps.
As far as I understand we are guaranteed that the read takes place
after the write, but there is no particular guarantee that the
"write+read" takes place before synchronize_irq, which is essentially
the same issue as the write on its own.

Unless I misunderstood what this is trying to fix? "Flushing" the write
sounds like cache management, but I don't think the mmio region is
cached-enabled.

All the best,

Paul

> >  - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
> >  drivers/mailbox/sun6i-msgbox.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >=20
> > diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msg=
box.c
> > index 4c5669035420..3d88b779d59f 100644
> > --- a/drivers/mailbox/sun6i-msgbox.c
> > +++ b/drivers/mailbox/sun6i-msgbox.c
> > @@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan=
 *chan)
> >  		spin_lock(&mbox->lock);
> >  		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
> >  		       mbox->regs + LOCAL_IRQ_EN_REG);
> > +		readl(mbox->regs + LOCAL_IRQ_EN_REG);
> >  		spin_unlock(&mbox->lock);
> > =20
> > +		/* Wait for any in-flight ISR to finish before flushing. */
> > +		synchronize_irq(mbox->irq);
> > +
> >  		/* Attempt to flush the FIFO until the IRQ is cleared. */
> >  		do {
> >  			while (sun6i_msgbox_peek_data(chan))
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog
> >=20
> >=20
>=20
> --=20
> Paul Kocialkowski,
>=20
> Independent contractor - sys-base - https://www.sys-base.io/
> Free software developer - https://www.paulk.fr/
>=20
> Expert in multimedia, graphics and embedded hardware support with Linux.



--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--N98Zn9oxbvrY3XSv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmscG7sACgkQhP3B6o/u
lQwuGg/+Iw33z3RFyJe5m2v0bemKu3TTRcTr1UJ3Kc0mvp4mFkQNxRgPKTM9RJel
/rNvEcv0Mv16NFZgRULaIof8J7BGfa2GkRaE1ASQyjtTbc7vJV9nRFDZb0gWt50G
v2ypwRBSOA9Nktq2Dto0bpcNYM1bqmnHwz7ivbN3tVtt+sJer1UnLl/6qsIdGfqG
wGEuo4x9TqniCDStG5dnLuj1BedOoJS+y4DCi2sGeP4CMnQ0cJAV4IYBg93KqCIu
zC0rWjyMwfyIuUyRV5Fw4xk22/Hd3f7VfROaaAIYWZJ1mCag4/3uxccZD2zCMlBX
ZZ9nkswmtwXA/ev+PduwZZNUFaytiOfGwnHOQsgGf7mQCtyZJyELUXzEuS5U0f1f
YkIKqCYsDwLqS1OrSTS8YlFCRvyXvJBEEHJQHkgZCK4ICZ2wGu8oGsBUwMEKQYCs
5BP9yUtX2slO9fNbhgZqXiQY4i7KjMtBp1q7GkimfvX/kNhpp7LHKq/LtxoMzdFP
l1nnfR7/xker8Y6X3N20vfhBNKhZO1HARxdbXvTTP3JaaCwDY0UKHZVZ4fsbp1Bs
htukHMj2t/YpGe8pOQUzAJvVo63WhRwHjpG12Oger1dAQTvbJflBX2Pn7dd7fM5h
sVcbZEpLknplp98zqrT5/L54DNVMoPQfbJYg2DUhpa2V1M/BkP0=
=5q02
-----END PGP SIGNATURE-----

--N98Zn9oxbvrY3XSv--

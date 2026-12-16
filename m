Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450354;
	b=zetDWGM3Bz7ifuyq+3PeSkOhbw975U+8Cc1J73+5+kM1mYbRRaWIYRrAL+XhrKgT8tQn
	 rbijtw5uYUqDRIh2XH0kLX/y/pfugZDFPV5HIV0nNyIt2mKhSVcrrHJHC39OYPQac5y/d
	 LhvmPb62PgW8mCB0dpn2POQaYaG2ocM6hGFWhShNqfBUEYav+J7RrFZugH448EeRIC3RS
	 KV4eqSl4zBPEDfgKAOw0oUUIazOKffZkqPTYAa5De2xNy0aI1IlKYHersdSKuaqM0VSGE
	 m+IIn6Hi8OKWEzztO0UIRO/u5yzgACLkINIs2G1MPZsiKT6OFB/KRgzofikLNw2/S8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
	b=dwaXXys6O3gYsQv4Hp5Ih4ez9sb30CPann+XQ/8NIx6DuqYTty9lAcNuRckzqsHu3+5k
	 AlCGEeuVsnlcFd9Edzlq+VufbPqYOmaqubim0mJBFBLr+e+Hy9w9FC0TP+CNmPLmTHY4X
	 8obR0W3hOLeVPu5WawnBu94W8MPAbQE7T9jq0VBxxWAbDn2m/4cwvBoPlCYpZxi0tbM51
	 yqnIpNBgjYFztj1BjhsbFc+nISjYgPVenCElAgGw6ActkHDioDWfO6v4QhLUYgDjXvEUA
	 laRtmbi+XhzmSlPnbGvkN7/FeYRcmDMsJAK5gL6h9+1Gryft6wTdoNjlGGjgro4UIyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYQJtwOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAA5606A321
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 19:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAA5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYQJtwOz
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so1449113e0c.3
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 11:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450353; cv=none;
        d=google.com; s=arc-20260327;
        b=mbwuYCtMlV/gDbLKHBx91yMLkdrrBgsGVyEn0IE+bT7zUBMwluUslxPS5nYSUX/j06
         7t8kXGT2EgVWCbahQa1Ht7xWBopphWr9ZGWI3w7awqH1ewsL6prexi8UJef9Z7P7X9Un
         v1KAbFxRl5tmszjfVIU0HjVOpUIDjFECbfjvWHG1s2yQdByPTTD+28r+tkJEbT5yLhbb
         /B0TzCX3xXepJCaMyRMyJiyUEo1rV1qGj021fPP3NkTZLCJtY1GaAAAiCWvXfZZuo/mm
         9bskBBmnx0DovMG+soboMOahEG//u6DkGYfvMKZtiDWLiG4wU+7FM2DS1QMjrs1bTiiA
         /LJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        fh=8WZ9BzLwyJ54hb3GBoW3OYLKhpmzswJ3nrGO0YxvTi4=;
        b=ayPGcxqvoKRUgsqDy4SSb1zrmtl+7DLMORxZp5edOImUaAGFbSqgO3A01dHvx2lwFF
         gdrLvmC2+j3rBeWJ1pQBczq9swpKaZbbRem+H6AeQVyoItAd9+J/Zndh5a0iXaJlPwYd
         LIJDE+QT6pwy3dbi/MFWFtrhJSeDhm2pLGvY2CK3WOqKHw1+3sWrwrmqbUhYXEp8ajb9
         wVQkNV/el9hxlFJDG2+n7jsill5LqOpmFvcfbyA3PfvVwm5wWn/xlloNjvEF7amhzcTL
         UJhnd4sRwbEavcmZwbPwPBeuFen7GWawkkgZ3AZLSb5GX2lsoxeRLr7ceatI27tuejr7
         eM0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450353; x=1798055153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=rYQJtwOzpbM5Rp66wHA/CN8UzewgsmSXfd6LJ4saPUiaWU0KosmpEn4ZIiigAfP4AZ
         OxvMCB+oDTQS1998cZPoZxPCo5ouPdEUtW+U+aKjRpEgxkLDGEUilNbApY4WN5BNndx6
         FfNzlp8cKtrZtVTrQmt5fTl25fTdDgGRpDEvgptdGHBSG4QQE/UVgHpyxdUCnGIlWBci
         FvTXXsR7p1tYU9KpBLnQDGMMYBzIF/Tbe7iyb684HpHD0ZdYE8dh9s2JhZnTPTMnAIBZ
         Nm7zATR0RVTxCGejfYgbU1K5pTSPHmAK1Y9z8e7osk1WJ/k41O7Ryu5rwcfcZLGWjIom
         OtBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450353; x=1798055153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=C68QfO1KYm3/FkI1VcxGDEzFeEcS+REFRv+I2zCswpchgITXonHEM2rESS4wyWCX6L
         yodrUvBZHSWnPlE5u5UoHVS6YwiX4Rf3dEQJF0J0365agyyJphv2mJxYfBNapbJAhri9
         TXtdDBbu/yCRMbLee2mcVMxqIuhmVH3QNI4SYnwftNaBoKjINWGsbzNjU2+ScIApgGOX
         st7mHNFzPZXP2ggYTma0q6CORYpQb1Ms2gF3ML57bQNgypprQX/48BUK67SHga7I/C38
         f5VZ6B5iYBrtceXvkuyZW5MYN/4grVTdRk7XVppWau4wXXsj530hGStPMtCAR9x4YAjD
         ZwYw==
X-Forwarded-Encrypted: i=1; AL+hErEkGbgwqDdb2GDMFqNQXmf2F8XS1igiqRWpnd/qJ/m31DYB2AJotqx4fr70st79uncz0nBfA1TOBJFCdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9dQbkM0D7BdH2pU0y3auiNAdfqNdw/7uX1ozaLr3Wwq50nq08
	IFfTbuct6ykSvLk9uxW4Mte0r9vhoG3s62m5gnJUH88nH65K98IlpnfC/iXGVoplWfey6xRjrvD
	359J/HU5uLcsOzcK7JhRZ4GXwRLP4h0c=
X-Gm-Gg: AZFdTZcjqhxoc/tkYP2rWHODbQ85LjcBdvVu+coFD0g+lhX4/tdKBWZiQOI6wuPSHK0
	4d+9qFk5hdiyavqFLGRALrHWrhK2HUw2BCBE6yRdmQ9cL+MTVa0RNwnNnhbPKKy2lth56e64JQd
	13x26jnsDbRU4aDBQcOOiNQv5axTIz6JqKC0P9ZIdDUwRhUkJY0ZjeV7kGsOrGMqLLalr4H9aIs
	uyPDVHMuRdmRcbdlX2qSUAJilDeoJYXAz668SYHiYks3+L3ULaMCVDVaXdwUJDkX6ypuWifM6+U
	7vUspOLlFsRFSmfgNDs/X4HZQWyjzoNr2kBkAVXBMWnhNSoKiBag3B6PbD/CSvkGTIWdwvjEHmq
	mUyujPDfWSDMaTTqkrG9qhSvHvw9Zq1dhyfdJn89jsNBKpKHnkbadg+vZRHtpEJld1ENTgGqJxi
	Q293tm1CBNrq3QFsfLm4TAMcSFyxdPKhhBM41KVFIko+7khEHHrefP0x+o+EUIzZ7lmKMTxgdsC
	0dTS9bKTEb7ne2gIIwv/Q0LdaRITLAO/sHsGFWm963oUj5BUl4S
X-Received: by 2002:a05:6122:488d:b0:5f0:42af:3378 with SMTP id
 71dfb90a1353d-5f1adcd2059mr1822718e0c.18.1797450352656; Wed, 16 Dec 2026
 11:45:52 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com> <ayLot2aaYbwy5kYF@SMW015318>
In-Reply-To: <ayLot2aaYbwy5kYF@SMW015318>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 12:45:41 -0700
X-Gm-Features: Aa3M54rT84e6sWL896tyPsMEiryobyzRTUOglm3o--DeP1ZngafJdXdAe4u5AtY
Message-ID: <CADvTj4qx1jdrUbRXdgyqAEbqbWTagT9vQ7WEL9=g27XxhCsRFg@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, Maxime Ripard <mripard@kernel.org>, 
	Jens Kuske <jenskuske@gmail.com>, Jean-Francois Moine <moinejf@free.fr>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Hongling Zeng <zenghongling@kylinos.cn>, 
	Chengfeng Ye <cyeaa@connect.ust.hk>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:38=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wr=
ote:
>
> On Tue, Dec 15, 2026 at 05:03:15PM -0700, James Hilliard wrote:
> > Polling a long scatterlist can delay interrupt handling and starts
> > on unrelated physical channels while the driver retries the register
> > snapshot or walks the link chain under the controller lock.
> >
> > Assignment, completion and termination already take both the device
> > and virtual channel locks. Take the virtual channel lock when pausing
> > as well, in the same order as resume. Holding that lock alone then
> > keeps the physical channel and descriptor stable throughout a status
> > query and serializes the query with pause and resume.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/sun6i-dma.c | 13 +++++++------
> >  1 file changed, 7 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> > index 0f71bba0cc4a..bac82b2bc527 100644
> > --- a/drivers/dma/sun6i-dma.c
> > +++ b/drivers/dma/sun6i-dma.c
> > @@ -219,7 +219,9 @@ struct sun6i_dma_dev {
> >       struct clk              *clk_mbus;
> >       int                     irq;
> >       /*
> > -      * Physical channels, pending list and registers; nests outside v=
c.lock.
> > +      * Physical channel assignment, pending list and shared registers=
.
> > +      * Nest outside vc.lock when changing ownership or pause state so
> > +      * tx_status can sample its own channel under vc.lock alone.
> >        * virt-dma also takes vc.lock independently for its lists and co=
okies.
> >        */
> >       spinlock_t              lock;
> > @@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc=
);
> >
> >       spin_lock_irqsave(&sdev->lock, flags);
> > +     spin_lock(&vchan->vc.lock);
> >       vchan->paused =3D true;
> >       pchan =3D vchan->phy;
> >       if (pchan) {
> > @@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       } else {
> >               list_del_init(&vchan->node);
> >       }
> > +     spin_unlock(&vchan->vc.lock);
> >       spin_unlock_irqrestore(&sdev->lock, flags);
> >
> >       return 0;
> > @@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(stru=
ct dma_chan *chan,
> >                                          dma_cookie_t cookie,
> >                                          struct dma_tx_state *state)
> >  {
> > -     struct sun6i_dma_dev *sdev =3D to_sun6i_dma_dev(chan->device);
> >       struct sun6i_vchan *vchan =3D to_sun6i_vchan(chan);
> >       struct sun6i_pchan *pchan;
> >       enum dma_status ret;
> >       unsigned long flags;
> >       size_t bytes;
> >
> > -     spin_lock_irqsave(&sdev->lock, flags);
>
> why it is safe to drop this lock?

sun6i_dma_tx_status() takes vchan->vc.lock before reading vchan->phy
and holds it until it finishes calculating the residue. Before it can
reassign that physical channel, sun6i_dma_service_pchan() has to take
the current owner's vc.lock to clear vchan->phy.

Starting a transfer, completing it in the IRQ handler and terminating
it all update pchan->desc under the same lock. The IRQ handler clears
pchan->desc before calling vchan_cookie_complete().

The one exception was sun6i_dma_pause(), which set vchan->paused under
sdev->lock alone. That's why this patch takes vc.lock there too, in the
same order as resume.

The cookies and descriptor lists are already protected by vc.lock, and
the only registers the query reads are per-channel. It doesn't need
sdev->lock to walk the descriptor chain.

>
> Frank
>
> > -     spin_lock(&vchan->vc.lock);
> > +     spin_lock_irqsave(&vchan->vc.lock, flags);
> >       ret =3D dma_cookie_status(chan, cookie, state);
> >       if (ret =3D=3D DMA_IN_PROGRESS && vchan->paused)
> >               ret =3D DMA_PAUSED;
> > @@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct=
 dma_chan *chan,
> >
> >       dma_set_residue(state, bytes);
> >  out:
> > -     spin_unlock(&vchan->vc.lock);
> > -     spin_unlock_irqrestore(&sdev->lock, flags);
> > +     spin_unlock_irqrestore(&vchan->vc.lock, flags);
> >
> >       return ret;
> >  }
> >
> > --
> > 2.53.0
> >

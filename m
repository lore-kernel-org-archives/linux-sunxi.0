Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798736647;
	b=lq4pIBN8hqT7U4eZ/CEtIkH4BtAYevjt3HUzTctSX2esMVoYhQZgTaHVJZcqyVX2u9vl
	 x9EIcvZog6rGdX6gptXqIyYE3n3l5BkJicAqxYIvxjVLrJoVQfsXw3yDdinXqdsZ+BueW
	 NyRYWdJ+JMaYa/B2hCLDoiNoqaMM0lb8Kd8ykl4ZdBpLO0ZJYK8FMTe8p981d/PIV6oKk
	 xoPrgE5Ed527C/PGfnkCtSVIg+gqRSvYv3h6vk5GqOIprKliQzNtIu9hjHYpSaJvXgnv2
	 HaB/TeM5RyA+QDpX55SQuki2LdrzUH5MMi/k1cs5wCWnusELf+a9pFZJu5RVxUt1ixQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
	b=eAcoK/jnIK8XptwIKaaSyUpyNUrUOmMtvtrXk+9f2TYMUBjgn38mw90I0uM0FSetIG1P
	 jzC8+6QLUphluJNaFYhrzcg7esrk4PuUWfa+wXdnLCK9oXXowZ1capQX2g2m7dtqBGDjv
	 ps4VYGvHiALhxw/oQn5ncXbV67yoBOt3DCLd9qkVyor8J80I5aBd6nCRLGz1+Q2MX0luU
	 BAf8Ii3EZ3c/iMsktjUAZTs2UgwVSTsyQNmwYlDtRe27gPSt4D0/oed5ivKa+uWhuic3+
	 be+Tnq+tTAeXWJEJZCFKcKJEcMPQ9+ABkEazexTT+t/8i3KemseC/7x6SS9Kd1SeyLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEhotMTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EE3606A31F
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 17:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEhotMTe
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-77bf892b496so2064275137.0
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 09:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798736646; cv=none;
        d=google.com; s=arc-20260327;
        b=YQqHXp1NGI8BBI1/Hc+BU6HWYDufSUpBL/0T/9gd5eCvCUloWGpa+ZwIRLUQY8uu4v
         Q56GF+MH8jzfAJPbAdGqjwXxcrCRRgGP8GjfT3HLXbgWLZyXWHFGGfWL7ir55DE0bfoV
         32ygs5Tvc1YBKtiPCYKIHgH77n2Ued/kO2CwdzFf7YmS7EBG1YGvsSOVM/TPSXyWsvpw
         oFNzbtYVHmFqlSU29wZVjDDpuSTnhBSEHRCeUoDob1ggBdU7oMPyN2jzFHzIR4ntG6R0
         CAeKmbjGA9fuhOHoCIQYl9TrxXrxKXPwCrFvb2Ur4G/VDLc/GM6cWkGTWHlmH1bsedVq
         tf6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        fh=U+Z7zkDwgqoFFFrAj8ZYpAYBMVK6p3Ewst4sXOJ8o+w=;
        b=P9od5PDjhXbdgopOHjJF+fDZYPxZMQ5deTWPdRglpgqYs7NgIShhdJ6Z085lSTpYGY
         sYzBvaIykXD/u5P+JZnTni2GiFPRg0OEDd2n7YNebMPQKpoMPWAGVCSsS8KTY4Pj2v32
         a/YX/p4B9nX6JnYzNNG59+BZiSqmjB15z1PyOKbM91H0ldHNOUZ3qxfhFk1mnYizHC7Z
         3301GJQ5Wtyt8edV0JiZiM/SLHVA0sd3tR9H0ADaGWw472PjM9JD0K4km8RStZJLEL6W
         rCTzklgXOKC7lXjnMByW0XZyLHZd3tmWwA+uiARG2Mvj39oJmLbnFTpbkfiqGFKSbDjY
         tNbQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736646; x=1799341446; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=bEhotMTeWkgTxLB42mJWlHmFAD3+31wcAEulatl5Eu50WUQeJwV6xiHSOi25g2e7SX
         Sid8jfSndAGVASkVGMrHTpj4WVN8DuE3m4tCt3EJHb9puis3qBzam7XgMxXVmPliIOSz
         +Qgokl4O1aWGNdp20aVVXxNIT+NBZO2qSh+IXQZrWnDwfGYe2amw3zc/8aV5TWOFuyp5
         AIVTT9DJ7CDF98DKi7yX+R3TX/FA5lJLma/kQWYHPLmeKrmCVVMx+WhGIxyu+/ryPAui
         hSQCIiaRXqDF4KT9KI3a6fg3wgwd9FN76a8A/RvO20zw62C9Cs6T+Nw1wHCWZsJLcSdF
         CVzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736646; x=1799341446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6sySLWIMj9Te7qvj22U+7Hc0Bzd0wLZV8LVieXf4Fo=;
        b=MeMm54QN9uXGAjhI7fkJKCHkclR5z3V2m65UXjSRaNOIlgeSI6uWMOVTK2AMr8Mev7
         69Gbqkch0yeLpCMkU23mYPLIJKRmGguNv6/M7LQbiQ3SMIfzaXnY4LOfwN+RRZDQ2tpo
         Dnhy7Lt+2/rUhzDGjZAmWZV+IAaUHerKQPpVB3jGcRa31yRr14uGPY//I2gLSmRvXMRi
         CTvOjQCU5+EL7eIUf2bJ9gHVomt3nQwb4eaHJXMS9wn+rolqqRnD9wCH3Ds/iZ8unUrR
         V+Acssmc2K+AIJHhaOuYpHDshkdQsavTgp7xZo7m6f+lLbSYpp72r+gEGodfPzBOAd5s
         nkiA==
X-Forwarded-Encrypted: i=1; AL+hErHNAzu6GHC419SZ/Xlai1XXCF3vemektI2h2GeJofUVYmaQAnXBTDgwLxsGFgB7nrFlPQ0WD4f0hXJOLw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGeKpsYiWJA405qUEHOBFCjokq86NGMU6ZkboVbuo4CuYLc9KtI
	K0fUV0TANH1qbbE7hUc5El5a3nkNwGWywmafUrE9lALkpFeTPgkF+w+tVn4hcaclsyVytUUaXne
	cKRdW/s5XujFXoJDpX9Wbsbafa4KLIFI=
X-Gm-Gg: AZFdTZf7iHWC6IS+2SP9MwKmH4p88GX25rhb9b+XF170Zl/S0jNyXIxfNw8vl6KBt3H
	5mOX/9+TA1jn4vdoJzEIC+BmoLzU+fCfhNPxXH2EUFBZcfq/evu7XH46uf1r/vkoJMYCGS8x6XU
	D9ld/ZKCrnbYa9tGnENM+FbR8zFFpnLchlVoBMxPpIYi5tLbJjICUOaCnrsdpvegQaM1DCZDmvF
	KckBCqCnKQXBsQGt3d5IO5XH8Yha0DqpIW2w2NLPbX3L/nHRTRyvbB08y7fck5bR7+pL3SNsA9A
	MC+VymLDtmmNQ3uzsk1pptGRKiYJwC6Rx4vesbxmtZOOyx4ZXoLY0hg74VBV+URPw9f+ArxMU5A
	fhIq8ODnx+3df6Hl/F8hxLdOIPVvQL2BGzA73zf9pZXRibWD4Y7fCL5WSd4ZQ4iD7jIEbh2Qbp+
	3b4zsaPWNAfZZNotd79zH9a5SOZTdAB3Q47Xi/zRPRjWlujpt+Ut04qrMoMGFRwFHw8JvFqGYmD
	Mh50LVxWoDBT9Hbdm4la4yfywe/Oh4pPOiqa3ybavnn+kStBeSS
X-Received: by 2002:a05:6102:2b82:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7ddbff8d27dmr7962238137.8.1798736645702; Thu, 31 Dec 2026
 09:04:05 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
 <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com> <sashiko-outbox-294097@kernel.org>
In-Reply-To: <sashiko-outbox-294097@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 10:03:53 -0700
X-Gm-Features: Aa3M54qBKRMtSVczVGIRPAPzFhBLa9TlD9dD16DREtvXrpSAZc8aTiWM6lEBK5o
Message-ID: <CADvTj4pZJqmPxVxLBR9PMYAUwA=tLvdpAKxLcCAe436c6ANMig@mail.gmail.com>
Subject: Re: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, 
	Frank.Li@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 9:29=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: virt-dma: new terminate helper leaks prepared
>   descriptors
> --
>
> commit 3917e90cec7de32cf35f91b67f729ca38498dd90
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> dmaengine: virt-dma: share callback-safe descriptor retirement
>
> This commit adds vchan_terminate_engine_owned_descriptors() to clear
> vc->cyclic and collect submitted, issued, and completed descriptors for
> reclamation while leaving desc_allocated and desc_terminated untouched.
>
> > diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> > index abf2ae737c30c..41d7ab557f5ce 100644
> > --- a/drivers/dma/virt-dma.h
> > +++ b/drivers/dma/virt-dma.h
> > @@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct vi=
rt_dma_desc *vd)
> >               vc->cyclic =3D NULL;
> >  }
> >
> > +/**
> > + * vchan_terminate_engine_owned_descriptors - retire work until callba=
cks drain
> > + * @vc: virtual channel to terminate
> > + * @head: receives descriptors which can be freed immediately
> > + *
> > + * The caller must hold vc.lock and prevent further callback publicati=
on.
> > + * Before calling, detach any descriptors still needed by callbacks an=
d retain
> > + * them with vchan_terminate_vdesc(). They stay on desc_terminated unt=
il
> > + * vchan_synchronize() drains callbacks.
> > + *
> > + * Clear any pending cyclic callback and move submitted, issued and co=
mpleted
> > + * descriptors to @head. The caller may free @head after dropping vc.l=
ock.
> > + * Prepared descriptors remain available for submission. The completio=
n tasklet
> > + * owns descriptors it already detached.
> > + */
> > +static inline void vchan_terminate_engine_owned_descriptors(struct vir=
t_dma_chan *vc,
> > +             struct list_head *head)
> > +{
> > +     lockdep_assert_held(&vc->lock);
> > +
> > +     vc->cyclic =3D NULL;
> > +     list_splice_tail_init(&vc->desc_submitted, head);
> > +     list_splice_tail_init(&vc->desc_issued, head);
> > +     list_splice_tail_init(&vc->desc_completed, head);
> > +}
>
> [Severity: Medium]
> Can omitting vc->desc_allocated leak prepared, unsubmitted non-reusable
> descriptors?

Keeping desc_allocated is intentional and follows Frank's earlier
review [0]. Before submission, the descriptor belongs to the consumer.
Terminating previously submitted work must not invalidate a prepared
descriptor that the consumer still intends to submit.

DMA_CTRL_REUSE does not identify whether an unsubmitted descriptor has
been abandoned, so freeing every non-reusable descriptor on that list
would also free descriptors still held by the consumer.

> dmaengine_desc_free() returns -EPERM unless DMA_CTRL_REUSE is set, so
> clients rely on channel termination to free abandoned non-reusable
> descriptors.  For example, sun6i_spi_prepare_dma() calls
> dmaengine_terminate_sync() on host->dma_rx if txdesc preparation fails.
>
> Leaving vc->desc_allocated untouched strands those descriptors until
> channel release.

Channel resource cleanup still collects desc_allocated through
vchan_free_chan_resources(). This helper deliberately separates that
cleanup from termination of engine-owned work.

The dmaengine_desc_free() restriction is real. The sun6i SPI example
raises a separate question about disposing of abandoned, unsubmitted
descriptors, but does not justify reclaiming all consumer-owned
descriptors during termination. This series does not change
sun6i_dma_terminate_all().

[0] https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/

> Splicing vc->desc_allocated onto head lets
> vchan_dma_desc_free_list() -> vchan_vdesc_fini() free non-reusable
> descriptors while returning DMA_CTRL_REUSE ones to vc->desc_allocated.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-submit-s=
un4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com?part=3D1

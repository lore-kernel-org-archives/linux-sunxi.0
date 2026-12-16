Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453415;
	b=JRoVF5zXK5sQ76/b6EDK2k6Fwlex8dW/xnM+fddlH2hz7Fiu274nyFrybhCc1opz4/nt
	 8JNAypWgXkCPFORB870juoA6blVVrBWWvIayppE+Y/z9he1h6bZQ0sNWZ6m4OS/BywRhQ
	 AtlKiUBS6YRFJbUGrvrLnm6kqqEhRIqGNX/2+4Ly6rQOHumDyiY9tsAfwc8jiPbR+YUH0
	 2G/7BWPI/guQKdqu51celNTGnHuPPY6F3vlyQWGVa6DaET02DEtYE5M5KdvCiJyZatF/T
	 89efGuQFNjRQzAzHrKbJD48u7+kZeQnU6QUhFSq92EwrVXnpJWJCgrZiJtWIwhNpqIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
	b=LO9zk59EKSdnkGbG4rMNjOf5/LOeiTum9o5/uh0EDkEfUvMUaz3jfcGV7nhrvzJuYApa
	 UGZSAbbyb3o/XOZwNQHiC/b1NkISSmRiyO/YwRAIbgvaQXbxWJ1khhimCd4POML2jqQ+S
	 gRZOsLmJwIbcizeOj4y0XNntaUqYOy0AY/kaa509jFeeo75Ou2VsAmrESrkaT2uoYupoo
	 olavFfmvp2LS5qOuUVIjir7RgIntPkW8mdZieB5uBgdMc4UGKdMAMSzhQadIRdBJ5hU4N
	 q2NoEFYg34yRI70fI5CkRat25Dvi9NXOWeR1KaQjBuqTjBJOp0HrYn4pCtPZIjXS0Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQKhdHx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F14F606A698
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 20:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F14F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQKhdHx4
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so595061241.1
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 12:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453414; cv=none;
        d=google.com; s=arc-20260327;
        b=khOjhxRiLBGRZFD1sxytPEywcf0BjJQHYnLSDqXNJVpo5bZDtY4Q9LjDRNweMFNpx3
         WZpPcpMj5I0VtlkAsMSlPoArbR6PkIGS/fjL5wq7X3gajXBUPCJVhsnCnvdSMlivnrTU
         drxC0/TYgGrPz/geTF0LEsmtsK/MEEJ3nS5tHCI3+h961PxV8Dz6lkb+gOLpApqbSYfJ
         qX2dcDOPRyvNp7ooXXJYUvXPfogSzWQsmDVj6UZ/NqW1ny8u7PnfiF304YUrX6uGMVGq
         4BdJ2ruIhiIPEXGQ1zYP5oWTK1E4dVTkH72zz8HVD/Tza561/aosm/Eq+6e/dhkYORv9
         JBJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        fh=DHjdiazyXdowSKc8QFJ0cQPiw6JytCzKGsbsz5/ouWo=;
        b=aMu0nKFvAEDvwDrQFJCsxvr1rwgAdjCQTfmLWplsGIMbS7g44ou8M1lDo7btS0J9iN
         vYNdQkiqDoVPzAlEWhhTB2kkR8Sv8Escc2xiybaLYXmNFmh/P3974l5R+QPxrRIVr7m4
         woeVsK/OiXrzOvG3aE8lF+CLKZC03jMMAwJRXfgfw0EUPrt35Nncyw5xyjVPbeUYeAXH
         VLzvjU0vTnjFXdyH5DewXSKJGy0pyrOoMpBbUX3VPAx6La+NgOpXco6RIgrGVDCv0/+B
         72GcYZIK4YpafT93KR2UgpUFALQMbzcc1lvM6aTMoMd6spQJEVSVLbMdHYXQqov1cNID
         ZH0Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453414; x=1798058214; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        b=CQKhdHx4ySPNhnxNtjAjPBXgfQIvYF4iplqLHj1KyiBjLAclN0dw9/V9D3ybjfwzbN
         lq+fhPto6jhc4e1zm8aSwpUqTaQe9F+43ZtuwK/WsNSIvD94r1UjXdQJUuhK69qefCJZ
         5L7LhiijMENoPm3NTFkJAoSFKfLhOZij783aA3buqlZ6e9+qlk5juRlZoTMymTYbikMi
         9s6wy003hkhiRdLOw+3shEW+jfgLAMOqtnNV7fm2/6E2nhNvD5IAPWdGedGRqQK+JAxI
         Lfhy2yq4BsSLkDowIVXzlOcAK/MWxrqGiYF5uRQmTNCrHyJjXk0fhn1BCPuy3zSiYyM1
         2dAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453414; x=1798058214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysHqMnSYwnTl8W0aMCm8QP6Ghcr3iIe9HZf3Zq3Fg5U=;
        b=RRSfX7zOAY/Gmy5CG7SOjZ63oK9npp/D7PFRTb8t1yJWEdwX7LwtW7ReDSiPFChexa
         rJtLwBMKVAWbCwm1oPdJyxCS7iXNsATdZIqXYQnI66mXMT/jAc62jI8Kll+Xq86jvaf4
         QF39HUcktod0XFSnLEmZZJfvWi/D3B0ZiSLPdmbN4UGh28qmi0cXnkua0baHETBiyv36
         g8139IIVkowvHL9Pbwe/If2ESwd34FBXrP9Ii/iyZXCsz61rqB77LoFBa1i9Uwg07zLo
         BWplP0J6gD3VKGOjupYMhH5UcXSjOv7AxD++hkWRP7hOjb3zrY0rRm/yf8dt0iYvNQox
         3NLw==
X-Gm-Message-State: AB4q+uH91YxdFxGTmXM+h4tyPMgV4RTWXGmNp9uOiieSiWE8Ou2/wKA6
	kWIXsMRjdgG9Sp0K1+n5P54IXiX6mMg1DSSHk68V93pl3jLdsTxhAZuuKhj9Na6OEeKPVZdCgb1
	KA2stV88zmIro6KCkBmZe1rKo1ywuFx8=
X-Gm-Gg: AZFdTZfhRGdh12RLDTehpA7TS4FdMaS/xeZgx1KuYJ2DdAgCww0jtv3Y/zduh8Cvvjd
	VT0iPuthTkx3jMNobRi+EdFH6QIeLraP3VNYrORqcO3WLmFn7jZod0SCI+Bkyfke5E/LzND3mqJ
	fPHz/9/yOCFalZqy/Woe5fiwehO8Jj0soxQEMtoEUCkFStpQqAD/pdRPhOrBi3YETLYgQKZ7z2L
	k1EA5sVxK8ZCxuQLoUCPbRjXW5jiPbF7AuLvCtQ6dwDzKTTqGl1hUiI+Ezjv7n2kfqZIkvKxhK3
	b2L7WaIkuHSVt6msC/NQkOiR0aOLTk61jBtYfVh5xR5QaA3v73dIFNZh1yt919Q5T5Lwjl6zjOX
	I4QrFuUPCyEjFiJ3YfEpYkajaqpYrW9V+nSZ7VEnqHvleYG35pNjYORGJUqmYyeTRr15YOh2W2c
	aDj952vztIUfewOiAJpGPQw0wOD5Y8cyU+2TDud85irxsnUhHOwRn1D6oxKi0OyFfTw9g8TlIWB
	HaddrnrHEYsB3EJtc5zQJ5aeHmpRzh0wC+psiig/CAhg4zDwwni
X-Received: by 2002:a05:6102:418e:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7dbd2521ca5mr1631653137.10.1797453414392; Wed, 16 Dec 2026
 12:36:54 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
 <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com> <sashiko-outbox-273692@kernel.org>
In-Reply-To: <sashiko-outbox-273692@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 13:36:42 -0700
X-Gm-Features: Aa3M54rkIFzmApGfcyOuZVkiSeZYQ9NPTW3nj86H-h9Z7I83UoNnEq9YlAkQcVo
Message-ID: <CADvTj4p1ShYbO=+G=gXf4qmT7Er0McYEiPTaOzy2sJ=K-_4XPA@mail.gmail.com>
Subject: Re: [PATCH net-next v6 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
To: sashiko-reviews@lists.linux.dev
Cc: linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: stmmac: sun8i_dwmac_rx_status() fails to discard
>   RDES0_SA_FILTER_FAIL
> --
>
> commit b089b8c61ae82996e7a720e7ed61adb9e2f2f270
> Author: James Hilliard <james.hilliard1@gmail.com>
>
> net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
>
> This commit enables RX error forwarding on dwmac-sun8i and adds a per-MAC
> RX status decoder so frames with IP or transport checksum errors are
> delivered to the stack with CHECKSUM_NONE instead of being dropped.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/driver=
s/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > index fdd0f53b41232..90acbec394d4b 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
>
> [ ... ]
>
> > @@ -1086,6 +1083,83 @@ static const struct stmmac_ops sun8i_dwmac_ops =
=3D {
> >       .set_mac_loopback =3D sun8i_dwmac_set_mac_loopback,
> >  };
> >
> > +static void sun8i_dwmac_rx_error_stats(struct stmmac_extra_stats *x, u=
32 status)
> > +{
>
> [ ... ]
>
> > +     if (status & RDES0_SA_FILTER_FAIL)
> > +             x->sa_filter_fail++;
>
> [ ... ]
>
> > +}
> > +
> > +static int sun8i_dwmac_rx_status(struct stmmac_extra_stats *x, struct =
dma_desc *p)
> > +{
> > +     const u32 csum_mask =3D RDES0_IPC_CSUM_ERROR | RDES0_PAYLOAD_CSUM=
_ERR;
> > +     const u32 dma_errors =3D RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_=
ERROR;
> > +     const u32 wire_errors =3D RDES0_CRC_ERROR | RDES0_MII_ERROR |
> > +                             RDES0_RECEIVE_WATCHDOG | RDES0_COLLISION =
|
> > +                             RDES0_LENGTH_ERROR;
>
> [ ... ]
>
> > +     if (unlikely(status & (RDES0_ERROR_SUMMARY | wire_errors | dma_er=
rors))) {
> > +             sun8i_dwmac_rx_error_stats(x, status);
> > +             if (status & dma_errors)
> > +                     return discard_frame;
> > +             /* An unexplained error summary is not a checksum verdict=
. */
> > +             if (!(status & wire_errors) &&
> > +                 (!(status & RDES0_FRAME_TYPE) || !(status & csum_mask=
)))
> > +                     return discard_frame;
> > +     }
>
> [Severity: Low]
> Should sun8i_dwmac_rx_status() discard frames when RDES0_SA_FILTER_FAIL
> is set?
>
> sun8i_dwmac_rx_error_stats() counts RDES0_SA_FILTER_FAIL in
> x->sa_filter_fail, but RDES0_SA_FILTER_FAIL is omitted from dma_errors
> and wire_errors.

AFAICT we don't actually enable source address filtering on sun8i.

sun8i_dwmac_set_filter() programs the unicast and multicast address
lists using sun8i_dwmac_set_umac_addr(), which sets MAC_ADDR_TYPE_DST
for the additional address slots. I don't see anywhere that we
configure these slots for source address filtering.

> When RDES0_SA_FILTER_FAIL is set alongside RDES0_FRAME_TYPE and a bit in
> csum_mask, sun8i_dwmac_rx_status() increments x->sa_filter_fail and
> falls through to return csum_none, delivering the frame to the stack
> instead of returning discard_frame.

That is what the decoder would do given that combination of status
bits, but I'm not aware of a configuration in which the sun8i hardware
would actually report that combination.

> If hardware sets RDES0_SA_FILTER_FAIL without RDES0_ERROR_SUMMARY, the
> error block is skipped altogether, bypassing both x->sa_filter_fail
> accounting and frame discard.

The existing ndesc_get_rx_status() decoder also only accounts for
RDES0_SA_FILTER_FAIL when RDES0_ERROR_SUMMARY is set and doesn't
independently discard frames based on RDES0_SA_FILTER_FAIL.

An address filter indication by itself isn't evidence of a malformed
frame or a checksum error.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-s=
un8i-rxall-v1-v6-0-784f50f01fcb@gmail.com?part=3D2

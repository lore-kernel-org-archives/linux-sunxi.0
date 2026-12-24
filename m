Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132579;
	b=Z7E8DR9bs4uupwGft7wTwSIVh6VhimDaEpIozYqe5wKGQpgx4yzRmAysvbqKebQG4Ruz
	 0RWknW/hophDi1/EfyiMG12rb8tS4v95Rhiy4ALBKXcq9Zold0q2Hkqsn4SW2av53QvkG
	 GuDrUHG5pFrrTuhZpygP49X8oOOh0sMohGPIWMEUmz+BGoYOYY4AWmoXTwNayBHmdf4Bz
	 Ku6i0lTnQnZc33OBczYB3N2qBmZfIeLGXKwtE5V4WM4BFyTlNNuUgS8M7MeYbASZDBgV/
	 ZxNuUoMU0mbgusgg03H8UJhEol2tMv7lsR8w7Ok5a5j0hs+CbCgoBxAuY/BreZvQl3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
	b=ciz4HpJNHOFqyiq8Wf2iQ2/xGv0fA/AnKmFioYaaynNYXeiaw8d4tzRn+UGPQTfNlm17
	 57V8NdYZE4NxmFVW00unVw+fGYc9AFSLoXDUFJOvSIRoDTT6cLTBDn0GLNmLSfR9wbWd1
	 vHRVEZEJr2CclBqekaaLOjKGY8AVAJX2Hv7HONA+mgoQBF+qkOelmxGSDTKtvAqEmVb2f
	 1SpFGFHH6xj1mriFqxhJ01kgFVI9e9gzRDGOyQJ89C9jPPzUyust/SUQEEwY+tqb+VxOj
	 mRjkicfPiEuELXx97mlMQ7Dwa8PHiU73emtsbnPBjf0Rzdy3HvXlD0GsTXFt9o+E5nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Po/y+FFm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2A9606A337
	for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2A9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Po/y+FFm
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1803605a91.3
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 09:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132579; cv=none;
        d=google.com; s=arc-20260327;
        b=pfcl0lLvsd0eNJQ+U39FAPahQsrC5xHORlmN7fNoohbMVSKmr+olFbOsE2Cja8WZuP
         Ra9epXDe44Axguzc56a3q2gRPVV5bdvZ/J3kn62nAsAGCzLFEc2UCAq3ERuXqqLa7LUy
         HyPRGt2r6mE/yfK9IQ1aNAWRiMIyrf9gWpumijyaK9Cg60hMfXWrJfp+OiVVRKUpS+IS
         1pHtk1H4rabRtluswTW7OwfC72x1e+V1NH9VNtxinnL7SehSNTJIddZbYEu/STLa3Rn2
         M9NAligKUrGfZPJiTz+oDj//0V+Otf1khATCkzQUTOJ4ySzQ1iHQyJF6PYYJXvFLPjnJ
         dWaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        fh=EEAoOP4aST+YWJsGvMLkEBDn/ZfnDZ8vdC7aVojPrqA=;
        b=sTevwD9Dw38TWK/k+YFxrX2qw8UHgH5B//KKWoFW9SluJnwftSKOJpGZxKt/vRhghL
         Ede4Ki/XQA8bVUypa7adpnwVPnJ3X6ixVxVXCBnaLvetmLkSUWdMjrAfrosUELfh9HS4
         xed9xWYN+AdkLJp0Kg54xM3xoGUz0WEkDHSUQzIEYGSbf1niCFxGkbDqakiS/7ZvfEdi
         JcMgjZ0oV1x5SOd7wJUZaeCO1Liyf7stc+lWWRMuCGWhLUO0Gj8F7vNa9QPtxUaFD1bi
         5dajHZWqSZt7x/hnzTCgE+hGwSFQWj1VIInXAtZQmjK3umYc9oof1wCEMSPc8kZB6S51
         eu7Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132579; x=1798737379; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=Po/y+FFmz8l1OndFq5DFM0W2OLyOieDG8nQmCFBKrk9A1VBfZRdcK3ux6vIOXYRFPX
         xKISy+aAOk9e1yhi9g0X3+HjroA3nX9qaLuF2gy+6YSqoEQBD1elmsqNOq1wsVELeO4c
         1rLcUsy7Dvc/c3chpR6ZpLy08Gae+sT9ttv3bDy4hU3AIVV3+bf/v04SkAnk4PLrRR5v
         er4MMRnC1KN07MHtmz2pMTx9mvBg3BCwhicUrznYalIO4iT26MFCpP6qsbnAel153WXt
         Sv6pqY1tkw8wUQbxYs4QJ7ZSa8Vu1aJaIRudgwHnehTnfOzGoBgHSoAE+mfR3LZEyTLR
         L2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132579; x=1798737379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=h8wvwvN3Fo80yylab8XptaqVVpcpOb9cOxU9J2wKZcDrsSyZeQDFJ90gyNr4al2i3f
         rvY9PA0OWbdoWmtjE5Ck2PYf8ZZn8egcrBaFXSJwIBr3NL2k7ikvmbUZ8K0VEoKJsZK5
         29AdXN1l+E5cL+VUptbSzz3qFGfBzL2M/XAiP9CAB/UA8zvIS2HmcMJHu6a9JGokOGgA
         D6OPy9ZICsHbi/edm0+Uw4INcR8l+QbwEJ3ZYCLH5PMYQlF+gUrnhJ3HBI78RlVW7kHH
         vfdWuZWCzpobbRIccFnOPQP7hwUDi2YZqHDZTvdKmYuRhOIHC+NXssY+0du7NIrBmpOM
         zBOA==
X-Forwarded-Encrypted: i=1; AL+hErFm0+XNgECnAEMcQOo2M5+pyH1y8/Uqp4+G60aXg/XT6OTDFJdWd1CWICLWoX3hOS09Ou7fOZZGkLet9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGv2Hgd7e9dPE9lkcAs6mJ/EO6ouL4QfUk+rWNMm279iEPBw9qH
	YJHmSCn0Q3ISFKuClzXwdYDaFM9Kko7BbjSTl8rEtEXx27tUpxJdF3TZzSGfPxa2CNSUddYVG3l
	SKKGUF7DAlTgCWojDTBX0uPFiv4p5jvM=
X-Gm-Gg: AZFdTZeqye8fRBDYRCnWmHopn0cIOwiv5Afk1OpXBUZWfyp+aZgArllXgoHs1Ncuy6t
	+qDclHTEHkMEZBqNTKfiKpjkCXWuX3C4d9kXvWHozEVWkC/6VaQSzL5veEQF2bhGUprbOa+MSfm
	SITTLvFXFpbuI3pc0pK/A6ooLo+hsMPy5p/VCfGaE4cncmbn8/cONU+Oz4oqoIvum+rXNpBrIHU
	nTjCQWU1VlVsHrfNHCI3QmVA0n8DNzdwVI7kdjybYLIPoguj4fRP5leq+brN7IoWPCKzKTheCyb
	BYCanZ8X1dUPa3GgRPBa7vU2Wx4DIrygERYl4+1YFaZtOR9JV3x/Peyu/pK32393SQ5KE4MgRXg
	2TvN+GiZogXnfesNFqm+whPFwO80xjwj0OlXakXpyG6cXtDen1nVJXHDtfb9Kpn1QjobKDZyA9f
	vm76JhiopAGSN0ydtbfQVY0apeAhKtklJfNBk=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id
 98e67ed59e1d1-3bbbb44e530mr9448083a91.11.1798132578682; Thu, 24 Dec 2026
 09:16:18 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
In-Reply-To: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Thu, 24 Dec 2026 17:15:50 +0000
X-Gm-Features: Aa3M54rjM0FH9d6pBKpupYO2_r_4sKchJMFpRlUjemk_oymFSNVMVB3YVA3BRfc
Message-ID: <CAAxh=js=o_fA7PaOoxkW+w9VwRtv34gRL05N1QorKbJbPh8obw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Rob Herring <robh@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Rob,

On Thu, Dec 24, 2026 at 1:39 PM Rob Herring <robh@kernel.org> wrote:
> There's warnings in linux-next related to this or something else that went in:
> [... quoted warnings ...]
> Please investigate and fix.

This is a merge problem in the pinctrl tree, not the patches. The
current for-next merge, 0ddc3f619a63, resolved the conflict between this
series (fixes) and the V861 binding (devel) with the old file, dropping
both changes.

Linus, the file from your earlier for-next, 38ba73aad949, is right; with
it, dtbs_check is clean.

Thanks,
Pablo

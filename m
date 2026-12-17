Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530279;
	b=10Xs4Yf5oZll5TOGgg7QPqSg32obfGUdtgCTYxGqM7l4oapH+C5buUneHQYQ+H3U2LXX
	 A6zOOaE10xzsVK9mveb8f+sqkuuyIX6m2oApTAWPo9PreCawlq4rdRPfGHbxMgdH9rYmJ
	 pNEeYcKS3WQ5zsyKlGUu28auEVSuJcwNrsxvRWUtxwN3GOfikEEyM0JZRcirzPrESxL+6
	 i0QvM5h+u5xEoveOQHnDZd3cTEDmluxcCl0E0oDR22kPVhUqLtzr8snGAQWpqR/0KipZd
	 fKl4G5LB+cqd/lDEdXB44luydgX+JlAk5xJ8ZxXyDdFPDmD0y2eicXJ3h85to35vF4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
	b=YgoWvCQgmwnb6S3wofnBtUEmb4AHDkkdGcvgWmxrhpE/5M2Sulje13NQxoY5ABWVG0ns
	 8bCKVc9y5MyEan5b0akpU4VnIZnpRZFO0xauc74vKgpB0x6r+0mpHwYhM5wad6cEID+lj
	 T5hFtYgOKLJ/NFRxknLjtiVYC7flMs7vJ1Pz3N3k18f0OflbYkrimD0juz7fJKLMQXPjO
	 pJlJWF1p0yHe8mYBcMHvnq4wDI9oFRRXuss0jcP9gEC7qYKxaISxZKYcGmfSGhTGHhtKe
	 vVXlEJRx8mBASJjdDcih1z2TzaW1WJmOJwLVninunCCfPaoY/CBZc87MsEy9N1sHR3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKEMcr7E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C92606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 17:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C92606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKEMcr7E
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso706007e0c.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 09:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530278; cv=none;
        d=google.com; s=arc-20260327;
        b=qijQGMnA4o5tzVBa1L9O6xqvwefX01CHmlSdN3YJU5P9270T1hC0lw5Uf0H9m36fcC
         C31rhJGePqG0y/UxfGQ0LXa+Be38FO9N1AnkNezWI51P49OvJu1c8D4BZefzn78cvA/u
         CX7h4a6CjfpwMLTjlvMIi5YS4XXunmg/mtoI8mI2FNFvkD0AVHkbIxV+ZXGWRbiiU5C7
         XLIMruSKJwK3nJhDiQpHPMV2YN1iuDqt9kK2OgHpiHCY2oXuszyqNYwNg6N0277oYb7M
         8gFklm0QFCj5+7z1GqNP3THkYsp84yg90xFBqeVVqaTUkdINw0KXWEiMNkLM/Id0wDg2
         5SPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        fh=99Ogvb4mmqO630yeAreUAAWNymyMVgkunRKbpn3T8lQ=;
        b=nB8pU2TovBrFL8NJqpRNOQcxczTXdP0BOTOpdPf1KDDAgKRJPAcE21BBYI88OZ1ZHV
         5lZaeL1TA1M0a0YlVN3q1m4/YS3uB7bY1YI9+Kr7udRKdi0ez5CpJB+ANghjJtBSuwSp
         JMTeziigwwrZn29/hyU2DsFQeA+dJoMNEFljxBRLtpS5kEu7oG+Fev9iBoIZjDyYHE3z
         //Ohz+YbmXbZxD5rJA6U2d6nlGtdmldvMCrGrU6neF1UvekRTpCIydQLkBpytndzYzXu
         qbg4QDMhmTJ+OM7AC4EYDi9imR1geYAawiyaCD0Q75ezVsOh8hskXD+HpNLb5wAm0bl6
         znLg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530278; x=1798135078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=HKEMcr7EPfX18+Ar/Il1SqcIWeSZVz+1MjW22+fygWm26SiZPq87nm2p7NrT/3azLr
         r4u6LkKjGBMejoTwqJfimj4v9jN/coMqvDlG8nUBNHOrHCtiDpZxIDIfHM0RYESfXXVz
         5KQGuyzqWlKHfwYO8fqKMYkHkTY3GpTizd6aPtoTWlfB8ULe81sF9xZUj0FqzcRCoKxb
         Y2/NDp9f89SzJqiJlkan7UevvdvtvF/wY+nE/4Vfx8o8JbUjZWGpxVyZdns75dAYomD9
         trlahh844Xy/C4LcfAvxUjCVYcgViKbfjM+8Eak5hqthSNsBhWDrbnH/LqwpkPL3dnoo
         RKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530278; x=1798135078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+qinrOyk2YdiRvVBmR20iAyTAXdLiQ/zQ1n5vt9ZQ=;
        b=nfYgelJ3urdWO/bo2FBKCYRgx/z5YU7Yp+97ZBR/0TvQEXttvEGntjdTk5n0wqyUC2
         7LQYb040KTb/f7+ACUVQmyjD9yLC9L4qLdDNrIXrp7DBV8xxolShLt1m/Fe1t869hgEH
         AmKp+1vPGswCN9iardBrqYNgimunhLyELu/bqf8IXroq/lBXQ/5OjDvhet12NnrrA/2p
         BM8lDsQbaFKA2BAxqM/jEkrHEvockzHxR+bCwoJeCmGobhBwppmSK4xtz9486tqoc8wF
         FwwLWkDC8izUXlV4LjgvUJOGpNNiiOhU9JX0af7e5bIWOMX3fkoYYtCjcLOhGhX4+uj8
         qmwQ==
X-Forwarded-Encrypted: i=1; AL+hErE66smiPf5MO7IoZdTQPntXQuKKPp3UneuDPPVcPjlAkYvL1ouISSXb5eHbSdw1IM5JQqXyovjEwYFUAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGdXf399vOEfufwkIGGS1iz+Me7ikMHDHTmSl5ElZIVWZ+BZRJ2
	xK6DFzlV2TI4WcwdYd9gCvZYwdbZXLb5g3YotgZxYs3rtUMeB9VHdyYdP6O/sQKfJxNfu/h9JaS
	EovwSx13qMXqhRFSiXJ3TlnegA9Ky4M4=
X-Gm-Gg: AZFdTZd73LiXWo721XqyIgdUAeogoF7aFvtGwYj6TWZ0cqx4MWEOnqNa6ggPEQaLV8Z
	hkC/6vdfeNVsadU4TOz8ASUfnYSMITrtQzUFCk3shy5iB8di8lyysRnDuVvGg0rCUWGaEFvJNgv
	2Pi//l3o8TrgPbgqb62+OeSBsHklCCVa0/1n0vzsfVNvT5SiJTjQXNtokzKYObQCrj4ybWkHypj
	zhUkeRVv27gLfSGnU44wes9XkXVBqNTixcvgLad0aQjSj/+HpPi/002oisuw1gv1HTEXaP5liSi
	vw1gr+m+fEOEpSZbDbOPl7jW/pT9zJePwSS6WLBmxNO81ZBm4eQyzsUuvAD/O8hVYzjG95DlE/v
	YTvJxr/O9sFgUBgQ8xis1T568YXsC+Hqkis+l853L+yvxowv9C9hB9Dg8G2lh0w2UlMLK5DjIF4
	aJvOmx8/dbsHJ0UjL91laHm6uUwib5IqRQsqIa8G5ppio5eD/y/rP2qTv91gD/qXrHJb7YfTipE
	VpiCwD4A2J9Gcv3i8ZIxwlOEFVuJ8IgmLXdTaj8ce8l88K+PHQLIl0pZRYYXeutlFRyZqEWpQ==
X-Received: by 2002:ac5:c910:0:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1c7d9b422mr426801e0c.2.1797530277751; Thu, 17 Dec 2026
 09:57:57 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 10:57:46 -0700
X-Gm-Features: Aa3M54pSiIgMnWS20eapquljBlhshlGv0ltwlN65erVv2cF4kdDarTkZdlouGNM
Message-ID: <CADvTj4p9_wJG9N3x6sJ0MAcPawo76uZMtXu-XYMimEbHvxW=FQ@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

I can add it to my series.

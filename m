Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251229;
	b=YacQoYBONR8knJz704zN0B1lBBTh25N24tNzV2/cWLqaxZOUD/GwQU/t96KdtbjyUbSB
	 W6yyYEAdr083AsJsK+Oua7LuG1pHk4EBvvLMYOJyB/BnfMW1CFy1gQsPBSZTfnJPEBSH7
	 f6BoqADZbrlRyZHlLbtHZ9w9j66YoGS8RgRi1aG0s3k9k3HIYIZoqdZyBFB3m4e+JxveR
	 xuZGVbLi8S8OZ0Neq+wQ5JH7KNVPk158PImAKLOUVVDvleqEOAkrI+i2F3YKZWF+2Wkty
	 c6mqZKbGL430vjigcII8JEb+AUdnZIneTJZKcXrs5GJ+VkEO0Cxig3WdxDJzIAv/CdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
	b=WdKRqLWb5yW2b8RWSmI9vCE4+t5klT47K2TNS8ZV9xk5d5HtMyh2zFZ+xFmemrbVc7WA
	 +a7XXYwhF7Nxs5qMLPQ7PUel6kiGxUDu4eVEvb/8/F3huleuTvSbsvj9FYun1VN3kbhqt
	 I+7bzZcghSiHp8T5kz/EAxHgccTHVQuCwsiN0OteraZXWcAj6e0fh3sKYCE0TBIogvd5E
	 lIoCAHtu8p9cpQGlDh/Wm5HmppUZNEiifnCQ0uXxjYom/7PIUk7W4yOSdhFolVjxl6kEE
	 T3k6/Fsd5dMe/JHe1Ehi9v43WdfhTTi1i2eiX2H7/h9aisvIoLPehSePGq3ulyfw51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddjIjMjq;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425DE606A32C
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 22:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddjIjMjq
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so13007468f8f.3
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 14:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251227; x=1796856027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=ddjIjMjqw0SXPDQkjpqNrp2r61B3l/Yz7Fe8H1t8+FYySrak1VutuphM0JynuR63B6
         BRrhnan68EfUKf8PMR/4YuZjLQ2vb1nK2NQuikRRn1Uwh011rCwme/tvuvBekcIAFvXr
         d3czNsdvKSErFvSV21qpHeF59tkE3eeA3cRomi3krNJz/qXaA+vgRzKo0o72q6VpvmV4
         gPSif3PBKiZd/KEbwM5frPEw2pQUbpHVkAEw/gl/er8GZI3Z56od+ZDW5dAqoaeSvdMc
         aZbsdTfba9z+HhgyLJxf2G9eSYG+O2sPYueHWUyHXVkCgSrNHzs7KK4QQuuMy5KsLNlk
         GQ2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251227; x=1796856027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr+m8ppx1lUvxJlBk4iEgfCib2YDmQIBDdEBk1wwWv4=;
        b=t2jDD3eWh5eeq9KYg/IdhaSYzw/HoIObmMyX5WuOVhE/hC/v4FoihHj+jka2UUMIYx
         AibeSyN8qTZ0epPkkiCiDyUk0hoHwU4xb4vQWeA78Ex1xyfX/kl66HqocjYTy5zu7a9P
         hIoMcctqd0PpSLKDSmxwmRswfOoW0ChvKhLhu/dvmzLftJUk7okk2tfXzJIpp4gyFIbX
         fgnZ5oFfHXakduVn76l3xGhTu1hTMZwLajDdlbq/XqD1p6fgzqehfUwDsovsh6nVTeUa
         046nYybClTriVRU7eKVtukKYtqKebJJS4eMRI2B3cZfnBTocquR7DNaq9nYcVAjJu7fg
         E0MA==
X-Forwarded-Encrypted: i=1; AL+hErE5pOudYM1xZPv2DaLisM7fr1aHwLpM1kaQ4G0SmRJH/vBxvmJneNXFYjYoz4kNMVGT0P4hfT82VBA/Tg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9u4EuhvzTWpkhOuR9OwUuSYl4+rgOefS4RaGXXjJPmGF7BUAuK
	tyLA8bA24cR3B4YU1iB+EvMSQvEyKGhg+kUhhl321U545bk9xNzwV/Xb
X-Gm-Gg: AZFdTZeTM1xIRzPhLTNNc3/0whwgajLGW1B69E8WVN0yuslNPoDc3QswlajSO+1ZcEp
	cOjvc+DNnVkzzdH8VeTPwmzz9bz0ZuHaWFvCiRrGZvRoxdveLsWJOiD+w5Ujq2ROZ2i4H4Gkgi3
	Zf0kBsGoPtm873cR3NOgmo8JYrZu/Q03VmtqVecKignE3Oq++0JsZbo7WNWjLpGKS/bPghCiBOi
	cf5L0ng8p/GF0ZEybz6nqdiMXbb6lLmu8XSfLOBuuCL6sdxfhTirP8O3GHz+ngP0MACZu/W7V90
	C4wLdszqjxjTHS6TRD6IMs1+40HADhLJaMGtmTmsOVZtI8KrxkqO4I83qsdshCxm18HMkNh+rkh
	TgiNXUB/yicpi4D8RoRriCuYYPOFiT3nmh+CxUPklYuAW9UhX8Cs3nEHfJmnoXBjqmPIIwglHdu
	Doxov+lpo47R4Kgrm61Brne71+GpMu+3AJYIUw2rRxv02vVfai4p175Y7RqFNCjBYiknGfW4wQh
	UsuuPhthjMYTEeKDDD7e9exqzzdvP1BcYunSWtHJajSqxCgDknO+BG1JhPui+fj4+d9+YvyQ7hO
	8et9SqeDtGlLkeFs02KTYXtWx6UdQ6JGH1UuI3SmVqbEgygG5S7MxKa6+bD1l/hJ
X-Received: by 2002:a05:600c:3509:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bb88814d16mr852652075e9.21.1796251226530;
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm23486525e9.0.2026.12.02.14.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:40:26 -0800 (PST)
Date: Wed, 2 Dec 2026 22:40:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261202224025.07df2dd1@pumpkin>
In-Reply-To: <20261118162237.1664352-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Wed, 18 Nov 2026 17:22:37 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> ccu_nkm_calc_rate() and ccu_nkm_calc_parent_rate() divide their 64-bit
> products by an unsigned long (m, n * k) with do_div(), whose divisor is
> 32 bits: on 64-bit it would be truncated. The N, K and M factors keep
> it far below 2^32, so the results do not change, but use div64_ul(),
> which takes an unsigned long divisor, as coccinelle suggests. On 32-bit
> it is the same do_div() as before.

Exactly when does the truncation happen?
That is what actual values cause a truncation?
And if there is one, why does it only happen on 64bit.

David

> 
> Fixes: e9d9dae0d248 ("clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202611151822.QXTOs54d-lkp@intel.com/
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
> Notes:
> - Follow-up to e9d9dae0d248 in sunxi/clk-for-7.5, for the coccinelle
>   report of the kernel test robot (do_div() with an unsigned long
>   divisor); squash it into that commit if you prefer.
> - No functional change: m and n * k stay far below 2^32 for every NKM
>   clock, so do_div() never saw a truncated divisor.
> - Testing: built with W=1 for arm (multi_v7_defconfig with the A31 and
>   A33 CCUs) and arm64 (defconfig), no warnings; on arm the divisions
>   still go through __do_div64 (no __aeabi_uldivmod). Not run on
>   hardware: the generated code for the rates the hardware uses is the
>   same division as before.
> - Tool disclosure: prepared with Claude Opus 5.5 (Anthropic) as a coding
>   assistant, from the robot report; I reviewed and understand the change.
> 
>  drivers/clk/sunxi-ng/ccu_nkm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/clk/sunxi-ng/ccu_nkm.c b/drivers/clk/sunxi-ng/ccu_nkm.c
> index e5a8f22d50f5..a11d51dd0f2a 100644
> --- a/drivers/clk/sunxi-ng/ccu_nkm.c
> +++ b/drivers/clk/sunxi-ng/ccu_nkm.c
> @@ -35,9 +35,8 @@ static unsigned long ccu_nkm_calc_rate(unsigned long parent,
>  				       unsigned long n, unsigned long k,
>  				       unsigned long m)
>  {
> -	u64 rate = (u64)parent * n * k;
> +	u64 rate = div64_ul((u64)parent * n * k, m);
>  
> -	do_div(rate, m);
>  	return min_t(u64, rate, ULONG_MAX);
>  }
>  
> @@ -45,9 +44,8 @@ static unsigned long ccu_nkm_calc_parent_rate(unsigned long rate,
>  					      unsigned long n, unsigned long k,
>  					      unsigned long m)
>  {
> -	u64 parent = (u64)rate * m;
> +	u64 parent = div64_ul((u64)rate * m, n * k);
>  
> -	do_div(parent, n * k);
>  	return min_t(u64, parent, ULONG_MAX);
>  }
>  
> 
> base-commit: 3f8438336a3b340ffbda9e89480630436423782d


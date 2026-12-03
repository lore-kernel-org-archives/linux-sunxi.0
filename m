Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289349;
	b=mGplwq3hgpFB6ESH/nhbOdHDnwRX2IPqaOqlo+Zzehpj/1rzS69oUbglSs/GrqgpYSrr
	 T785ZP+fOVmairV1VwEV4WcUCbtscgijPAkjGNsSIiILa6fYUsg5tooWHIM+ZRWjwMwlY
	 m20G3Es/JgAARVJXNuTn+sNj77ahQPldUfzBWqgJCbwmeJRAdZdUr2hJgZUdT7kDjb1te
	 wZa7dAMqTLp32oFw+Do/CIR+Z4waap8rzKSfgNfQO3Znt++MztkB9/U5LdLtXAxb6y7+J
	 qyLnbj1iTNFdJVeiS3STtBKYujwvxiiJ1vED18G0tuBsg6e8OzDksP6u1NRdvGZgd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
	b=UKrW47JKg942wcm11Fvyl+BGhg5EOnWbGhG1H5aPyg/vExIqkciFxEVaEfGH+tQ2+JLj
	 3P04vxp3/mZRZle5lDTHQmijHyl4EU9uYrF04l/hF++1iwzxwli1VYkLHx2ft3khj8kch
	 nodPvlYyEyZDL7L9PbktJ7D1bfw/HRi+ExGUxHX1JbiMzUAFh98g8asATAY09u+9LAEcb
	 CngRjqV+0WntX+b35+naaOpMa7UfKL7tI3tXWvjvoQhqq6b5VhJH0EnvkZE1hvpfI+6wr
	 T2E4DskoEpBC3jFa9ji7ReqvUGsVqw9ZP780luHmNCayi+bV9TjrlwJEPzH0MPym66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzPpuWyA;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286CF606A68A
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286CF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LzPpuWyA
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so112202735e9.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 01:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289347; x=1796894147; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=LzPpuWyAiDHv4OJXM7ANcrkhIj+PT+H0411K1Aj+uFLe/CIKLiofOrijJhqY56Ke7t
         uN8nGn7b/KD9IOmSmmqBqIN6hNHn9DAzJrEQomu66PX3sp4aGxL+PbedCiKI4h5tc+cT
         rvymCsgfXVyZ39215YfPkyHnnXxjB1sKimb4rIOoNkQUA47/GXuMiMcO9TavObKQwo1U
         OjxbcMOdQ1A/ZXlqrPuwLH+sZRc1CKvDq8kKs9yPsNhmW2RvI0GSQPHvu1Z0GXvfCVnk
         +XIUV6k5gvadO57viglGJJsQ+n4SAwkANqO39w4CLCM5vuFubi1aCC0wxnegy53t8aho
         7ZiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289347; x=1796894147;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CxACTwRGNdSHKQLsBOJtdmNmvedi450YuzlwPjVEzo=;
        b=xF5H2oRbX/uaQikSOA6jLFsqs04j6xVDBQ4vdJOGNN7udCl46VXnhFzFhOmVoxYrLB
         dKPNbsQUz7KgD7hkV9zldD0w83YdHHeM8UQVTCcpirljBAntyIcut5dLwTf1ML3MAguB
         VhEjODVgQEQDnmk50qHKHjNTexdhOQ1LLKdf0saxfjVfd6h91k3wmcXVcjNn7U/vHWdh
         QLWmnyCLzStqKUgnMdICboqP8gVs0L/rSQC4XLDJ/6Zf5F6xGdAgc5L0Qqeb8NYvR6sz
         AxmRjc3RsjJ0pfPaNtClQNVoeZnxtUC9hBlPHoW/4NJjVHz+JorQplaZxOo7E7Mom1ga
         1j6g==
X-Forwarded-Encrypted: i=1; AL+hErFj03ZlkgVVPZ/cRcr05HqhV8aKPbOjqYwFcdoN4gIcie2GKu8fxnNkBGfgmCECuapfdMHCDCb/zN2hXg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8tDkJwGl+wY37JTo2dXiKhVMmmXgubk3nnhGrjO4hHFbkkJUCT
	sqQ/3AhXO2Y9hPlN5XiAMal1SM40rJVWs+bxWoO7fndZdqUbLKGans5P
X-Gm-Gg: AZFdTZd+sch2yZo9g0+3U+c3HwuTHTwvGDN92nOB5xd81OMDar/JI6b7rdXP+K7ytkp
	GNeWoL29x3Sy89E2WoFHB7R9PgGRAjAdtg/tMdS3suyGiq5mTgXGohF+P/OzO9+CVa9nliqafhO
	+MwXyCV0rUxUzu95Yo0Cv4WZ0LjqBX+XJZfoMrVTt/u+G7w/GIdozhZc6Sew5OgaRUjHlPJxljE
	Fup1q0Jt8Bbtn8Ine6i/yE/FSr3PWQ4dOJ5I7Y2lO16bvip9h9E6WTJp29LkA17p80wz99FYpwB
	ZdYcQktW+VlmgPbsK40PnGN333b+Ij4Jr5d8J80l1wBrMjYJFwnTMoivD5ddzNvZLYcK0gioA2c
	epualXiLhKq1fXuiJorEosxFTRes9lr68vlDCp56Nw39IiEwBe7191/im9w8V5XFQqb5B2Q1lCh
	cYsuBWDM040yEqwpIMr/VjV72rC2Bg7TPrK9K3w0/wbNed51cE+4Re0pR7m0qme9i0MDUMSt6FZ
	BuoC0NbGgcU8oKtKc8z67GcdPVOKkHlx3zACFsWAmmzEwSssKVXp9zAu2o+zNX8T7RvRtzXpRi4
	ItLYNDmUJMqVOS3NDIwI6GvwPzj0RQwLDQ79mS1zN983Sj2zHE0nVzspZ34ppTiM
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr829517555e9.22.1796289347352;
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm115688155e9.4.2026.12.03.01.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:15:47 -0800 (PST)
Date: Thu, 3 Dec 2026 09:15:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome
 Brunet <jbrunet+clk@baylibre.com>, Maxime Ripard <mripard@kernel.org>,
 Frank Oltmanns <frank@oltmanns.dev>, linux-clk@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate
 divisions
Message-ID: <20261203091546.00a01892@pumpkin>
In-Reply-To: <20261203073646.3099665-1-romain.tisserand@gmail.com>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com>
	<20261202224025.07df2dd1@pumpkin>
	<20261203073646.3099665-1-romain.tisserand@gmail.com>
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

On Thu,  3 Dec 2026 08:36:45 +0100
Romain TISSERAND <romain.tisserand@gmail.com> wrote:

> Hi David,
> 
> On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> > Exactly when does the truncation happen?
> > That is what actual values cause a truncation?  
> 
> None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
> n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
> do_div() gives the exact result today.
> 
> > And if there is one, why does it only happen on 64bit.  
> 
> Only in the sense that the divisor is an unsigned long: on 64-bit it is
> 64 bits wide and do_div() takes a u32, so the conversion could in
> theory drop high bits; on 32-bit unsigned long is already 32 bits, so
> there is nothing to drop. With the real factor ranges it never happens
> on either.
> 
> So "on 64-bit it would be truncated" overstates it, sorry for the
> misleading wording and for the Fixes: tag: there is no bug to fix. The
> patch only quiets the coccinelle do_div() check the robot reported,
> with no functional change. If the maintainers want it, I will send a v2
> whose commit message says just that, without the Fixes: tag; otherwise
> it can simply be dropped.

Coccinelle just needs ignoring (again).
Type based bound checking ends up requiring something that supports
indefinite length numbers.

David

> 
> Thanks,
> Romain


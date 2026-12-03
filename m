Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283410;
	b=GAmBWey5NQ+5h9/pfx2rNylG/cJOd0GULcbmOkm3H9GSDUAZ+sWUOSRiymaBOgUxPAWp
	 bgqa/6HBvuq5MQtbmWa741w9vpPKYL1AT0CtcRniJZ/xnZN9j/hfqW9xFYuMzn5+hAg4t
	 Q61jLASkjP0dRkKc2jv2aulKK7Wl0ykKeaprmSaPYfo+t+n+ixtit0YT4hZdfseyKZhNw
	 Ivl8li48ZeOnW2UBh8iBujpLx4Lb3kB7uQMgVE+cUESRqFb8u9v1e75cg/X9wB0JgY9Nk
	 plMXt5TsH6mpMkhHeo1TELBBCNNrQepxMEdGv/4wFP9vYdAR420sGzrRw2a09k6PYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
	b=dhWJiWQFbNQwdRMXdSqXmpDiJ6qWnfyg1NKxf4bsKJ0sVpQnGKboIoyJhHgH5gyfImLy
	 VxKUa8Vrn8Nix8GjjM9T8SWJQL2BajFcqLgEOq7vabflKaZFNL0HOxNyWK4+bu+8FHVqY
	 7y/PIYfov4gR1XO8zweCDgcCLnHPq9vnw42/B9nlOk09VLcMctfjk/as/rQE8fYpUcFIu
	 BBpgcbwM+wt3hjLgL/fe0fBd+WWFI7aWJ3HPwVJl4EdmBrk3EzdD39u2GoJyO/PvHOqYH
	 QMEI+l4dxLCvDEceOqJqgiubXhv3VvnpIUYYtUZvQEoFWghIce+5r3SOLpJKnJfvC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfQ5tR9Y;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEA7606A32C
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 07:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEA7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfQ5tR9Y
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso12175910f8f.3
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 23:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283409; x=1796888209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=OfQ5tR9YgLDtsDMlZmry94/ZgYfxGD1rMt8NyfzewLzI/JKPbIaIWVO3OAMkMqZ9gQ
         JvHAj79RcHEfoXKFUEIuPSyl4YFurRMKgPNd5217DjRvZwfUWncG7ayiXajBK+xlGayD
         OswZZEmbRMF4zXSLO9zvCVqYPTI5lIdBDnKE+tsv6RUgxHzwBtsdOXD2BkeTR2TPMkMV
         TDkZE0z5OTGBHlqatfi1YxYWQAFXCEJ+cExWUQ1R1fTR78RSHnr0pcHeRt0JlNah2ztX
         bY2rf+jYH6OrnJB4p7dY8P5ZGLCdbPzRExBCCQXH6RIOlq5Y0hPBMEqXdX7ne3jgzSFY
         NZYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283409; x=1796888209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=Z+LLIPAfmKVmO8oT0+d6tLoeh7mPBr+N2EPkiGFKE6A6Ev/aDHtR6YF4zjwPwe4GMK
         7CGl9xvRZk8fg+sdI1V+qg9SIGlvyhH88gVCX61oUepTtCR5N3/m8oTBI8YUGmPOPBfN
         ioIlSQHe8xW/ODMmv+LsFr+txcR43DGkE8oxu24H8dg3709wNKoxGSM4rgFLPspgnlq9
         BOAs5GFHQ4wveSwCX5Tegqr/3UdvByPL+fg2DhK/pNnYJ9tHzAJQgiD9pupO4rqfXDE7
         ZwLnyHvVS6qVGyQHxTnGirFliLizsUThvQfKK7VnojZ1FRou770zSt7vBdJpubtcgXOd
         2F9g==
X-Forwarded-Encrypted: i=1; AL+hErFBTMJJeyCIriMlLjcTY8q1UU3FBPR/5AKBWIIUk5ibJbFPP4id6u68BQ8pEbl/yDYlG1A1jQluqTIH0A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rmEc+tLtc3nWxeLvSUurzTJgR8EVxTgHlAfZQrSlQAFqq04H8
	3MvOI3q5J/93FFPolisR23HaS1IfKNcb/9HDlAM2/JHRWgR//hLgvLoZjKnbezh6
X-Gm-Gg: AZFdTZcHlb24KoFi7H/NgQgevIPTs4VOPYemtZVcL8bYPAbpcFDden1bZm2781Cx19d
	1sKJu4ZUAjeMJ36KVzgEmBGk4zMV7R/rpox08mYFuKTXAb2fY0Dg/h96Ky1bzp2zo8Z+6BWvY7Z
	eK1gKZIukujSdsMwq4z6i+XTQ9udtbPcH0rXEp9KvAGdVDWu56YxcsVy24QGBw5MZE6JRFAWBgW
	GWC306KeWA+SfNDOUr/z5od0mtjPlVC0Y11R77tqE4GScd//IKYewODtmyWtAeD0FerPcbEneAt
	Gx6NbGZ34J1F8VEMAaxw49Ke/hi4H/Xv8QketB8gNzFQLodvSbup0s2VyKLf39PL1jNuV+LBb/9
	H+9q+tPWqzRRDbpFWh8xwwzKX/fkoBny10pxln431IAHhAFIXrLHt/9VXg7oG3gn1H19azFrfvX
	vXJrheFePPCxcA/Xdv6i+242NAPQgW4BKszpuHPLNovwbG9UfnGYjD7t6Lg7BUy4ikcTkb6TSI+
	KSfYBL7CEODsh/4mlXntmpDDWAr62mTpVl9OXnwpDr165DpcRtcF4Vs/aMs3UjUQ5tSWJZWSkCx
	LHD5CrNzhCy/vq/dWYgTyHSEQsCcdv2kYLcMdjuqwsjrK56D4X/0LfvcEkZa/m1wdAljEb3UGnp
	Dihyl5lVP7WzxW0oTQwD5z11kQmMviw==
X-Received: by 2002:a5d:6f07:0:b0:48f:fcac:a5e2 with SMTP id ffacd0b85a97d-4abb47b243dmr78359489f8f.38.1796283408695;
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.home ([2a01:cb11:543:b100:337d:192a:5086:8974])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm87716493f8f.39.2026.12.02.23.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Thu,  3 Dec 2026 08:36:45 +0100
Message-ID: <20261203073646.3099665-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202224025.07df2dd1@pumpkin>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com> <20261202224025.07df2dd1@pumpkin>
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

Hi David,

On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> Exactly when does the truncation happen?
> That is what actual values cause a truncation?

None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
do_div() gives the exact result today.

> And if there is one, why does it only happen on 64bit.

Only in the sense that the divisor is an unsigned long: on 64-bit it is
64 bits wide and do_div() takes a u32, so the conversion could in
theory drop high bits; on 32-bit unsigned long is already 32 bits, so
there is nothing to drop. With the real factor ranges it never happens
on either.

So "on 64-bit it would be truncated" overstates it, sorry for the
misleading wording and for the Fixes: tag: there is no bug to fix. The
patch only quiets the coccinelle do_div() check the robot reported,
with no functional change. If the maintainers want it, I will send a v2
whose commit message says just that, without the Fixes: tag; otherwise
it can simply be dropped.

Thanks,
Romain

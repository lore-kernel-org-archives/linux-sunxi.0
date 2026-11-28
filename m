Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795883355;
	b=iKqIb9hqjT8s0nNACNLa66eP3JdPpQ0u5UxflQ79cgpVI9HJGejElAsddVk9tEzW8nlA
	 AlyQMjwpHK7LGkHRKL9h4KolNKvEkV3Cz0ubN5RMOO+EK9UxYr8GLodKw6kjpGmIPUeQl
	 68fbg2MyGlr/bUlFixmcQUWw3HkD1g5xRllARQ+Jm/tLsYOdSnTsKLs5g/FzQS60wEfAY
	 8NuDeDK24AMU0wZ2jurP8aq6urMdd14Xypt4lf59nRlEp1CfLyVxeSn2kZumIf4+Br+u2
	 Id1jW7qXGO/7IS7tmlvbVJ7JVzbQ/jV7oIhAnEv6kLOCzEXA1w40H9YWNzdRNk2TkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795883355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
	b=1mWf3uLeBIl7dMUurIvA1/d4vtnOTvynP+Lpkh9FLypLNPfIjAU8x4xkasA8OPgUHzKz
	 ha73tsXxIcU2ZzTkUjAWAl1Ij2TBeZMq6g4lpEjoP9MbSBGcn4E5VQpHndNeWNBUpLolI
	 YPHGEkxqf9anscmhdwRyqPnfxZjL/flX5cacy5iZ2EvRV1EFvfQNunO+xdFSvIOBPaTUe
	 HvUUQdHnIBQiD5CoALyFWxnLdEWHfmTq5JwG5WvXWQ3eCfMRb1yqYdL7hYDnx22yG6uRb
	 4pyZBNp4W46wZPCoKTLqUtBusMz72tedoufekgOPwo6qSMyPC2HNQyp3hT0U3vFl1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9RGgMNi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B570D606A335
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 16:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B570D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b9RGgMNi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so115288925e9.1
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 08:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795883353; x=1796488153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=b9RGgMNi3OebcWRaz3BvyBvK7AIcv0NLn88n2QYICb4m8KrFa9WXHcMkKxWYKeRWcj
         VKi9URVhLvJIoGXEMIQvIhMqDEeq0FHIwiLmeAyiY7mw3ZUGBcPobhS+6pg65cQEXqbW
         j296IcsZO2Jyjq9s9raWDo4OTvuZST9Cw7PXpDQGguc4ynPIrH4y4YHc5vFHr+86GaIa
         y0RlxrcptMroVte2KhqXY5q5/bgMwGCn4dO2Ii79aFis7SdLIPEViX/c/acP/USSfn/T
         WGaxoIhuOXFYNcqqkuKSdsU1eJK+Thd2/62ii2zab1dGUMF5n6ZkLqNkZYyIHYOWNdLr
         /82A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795883353; x=1796488153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LFJzERN2VLt9fPmk1K7aSoPfto3qxkknuNn2tRoxvfc=;
        b=U+/neB5y6KCahdqIhrPfhGl10F31VvkdOsQBqRkdwfpkqQTMhfklGLF2bSANeOmL6L
         dSQlCQtGnclW5G2isIaa2QDrsNDeLgfdW1oDYr0kkDja0t27cfoOQJxYTBhUWhVQCwGq
         ncDq/3gq/LjQn9CsTFX57nmUoAlszIB+5QVgCc8pxf/I+wRW+qSFEjvV41UibrVNQiNO
         zHacV1eWXJ9I9eVneG1pJwctYqf8Yq1udwrptDbqN6/OF2wXtIwBeb0Yis2bvMxdSAi8
         v0QbgSbJWLbRn8+e7rMXLX4YQXYexJn+SEnEWAzWZBbIwxGtAtCyXCUgQl4Muyuadp9D
         4xwg==
X-Forwarded-Encrypted: i=1; AL+hErGtazSXjsJmD0EXO+nKpbOf2Yuo7Hc0+OG1dpkr7vdeubew+XhM54f5H9v+9C5t6MDtMpy1T62kshFAMA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ptuj0Pke5yCPxry4OgsQ4hHECuSn3g5DSX5BqmZCY6Jkwzsd7
	Z2zVxZSHUTJSWmrK7DRgqGdsAFESKPnm2lXbYB47bd7MhFjQz0PsOp1G
X-Gm-Gg: AZFdTZfIn6r7vsUJeFhjIvuvCaf7K2Ch6EpE6rdBhisllIOFFVOoVuc6gdRcjhvenr7
	nQT3mpzArZutJKTWraUKdzkxJ8SjVtToZyAJC852zYjbVz9S6qJo0eQjQYZWpu+a+50hZivEauH
	15wkT3E10bE8YhdzcZMFuCAj7cy9PUdElS7FKo/79vNvcfU/1RUVfXP2vpMU+bAIuR2V6agEJvJ
	rUcqBhAHQtesJuLnzoQCLY/gXRTOohfwGjLlODV8Ure6WowVZXYgHlidrEAlYmAxStrJTdqthhh
	vWS5r0iDViEpmDQcw2qJ+BU7g6lXoOBxNg9rTOMDkZBeurk+4S20zCuX6kYLpQsqTO0bi2C6h7l
	eQsFF/qbr9gN0T/TAtunx2Sh7quVKpv1HyyRqsA52+qqhJUw1T48yC8mEi/w0NIAIgn9KbDN5AT
	mGYsI7q8sw5snlyAi9CWMkXnDWjUHB4Kv3i4oKBZgNu198bitDfTQBSw4Y+InbwiFvgo/mjvLOM
	NTXErbGL1L3UyPl+5NPsGfjQ9xLR95CnJ2KSLHEWroFPlXmTX+zrksNT8VIlibITdugvsFWIgIG
	HhgtMRAiBm79qMGc6hh7IPbJcz/1UOS/QbNY35tvGaryi/Q+ApOIkSYrGafj5gV4p/A8zKMyIIr
	ipEjao9QTi/CveETf4cVnMp/iea4+7FTjfixYiDxl39Dgig==
X-Received: by 2002:a05:600c:154c:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bb887c3428mr561273925e9.1.1795883353086;
        Sat, 28 Nov 2026 08:29:13 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm781525525e9.10.2026.11.28.08.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:29:12 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 4/4] iio: adc: Add the PocketGo S30 analog stick MCU
Date: Sat, 28 Nov 2026 17:29:11 +0100
Message-ID: <20261128162911.2534778-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128023333.5873929d@jic23-hlaptop>
References: <20261127012612.1589039-1-romain.tisserand@gmail.com> <20261127012612.1589039-5-romain.tisserand@gmail.com> <20261128023333.5873929d@jic23-hlaptop>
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

Hi Jonathan,

> I'd guess this is swapping ends of the pot to detect shorts or broken
> connections? That has to be on consecutive samples.

Most likely a transfer check: the MCU sends each value followed by its
one's complement. They come from consecutive samples, as you say: they
differ by a count or two at rest and more while the stick moves fast.
The comment says so; I'll make it clearer in v2.

> Does this actually happen?   It is fairly unusual for a recv to fail.

I have not seen a short read in testing; the retry exists for the
complement mismatch. In v2 a short read will be a plain error, no
retry.

The rest (loop variables, state in iio_priv() instead of drvdata,
named initializer) will be in v2, whichever subsystem it ends up in
(see my answer on the cover letter).

Thanks,
Romain

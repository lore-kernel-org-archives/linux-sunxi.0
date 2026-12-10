Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900901;
	b=MeY5eHxyRGEmXOVUIRY0EuO8F1gPKazR+EFwFKGoqevzPU5M2W6k9m47rzzsYH0mP3gj
	 aeuAko+0RMBFmJM8O1xpR3FOK7+CrdimeGbVxZsggtoX51NZxwR+LweJxIsPyoZiV3EJA
	 +ERJh3hqqJ9lnNTIE/6mqL/85d7+xvntog/rdnMqGaxGCYSPY+k+XqnKPp417WQtSFE6N
	 SYVFnMtarxg8jI2sThPM5wnB+d/bP0SJwwVAh3W8jPaqKnAZQAdV2SITiP954W1TF8HVW
	 /ge4G4VpbpNHfWWAC5yX2aLOggEs4m4auj2syA5C7yd0udCemrxXjFzarthWoAaWRAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
	b=DC0xjuATA6qu3BT6KVSibEj8brYtbS04j2NJCKCGdmkXq5BuBLWsFO9vrxsiXKQnS3qG
	 cO1LCmrwl+sxtlx022cwNWhOn7zFvBOBKzXrROuRoWMsRR9i6awWtTJqgDdrjRSqgjtuV
	 OL2dm1fnp0GnwnZqyPFZ64cPfciXE7ooOI64cWbPrn+jg8bta6TH3VgTMquKDIil9juvv
	 PQGrI2qw9BwgiXcXBQqv6eJ7/zl8cgSDIdxfVt4xD1qc2Bx481sy8Iorc/2w96Lwhk9ic
	 WwDaAA967hc8fG8Pvd8ZmzJafVucs2JskeTibURiZ1hp6SA9c/7U/kbTVqNPTGquvEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2wO375X;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678BF606A681
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678BF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2wO375X
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1592856c88.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900900; x=1797505700; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=V2wO375XsPKSlTLScKFMwx3Tz9ypAnuO9ZKCTkX31QSVFW5VA7CokleXK2lNKE/BSd
         pG2KUNljEVd6GSO+G752iERcAuUpjAlfK0PYNPb8UPTXzT1z0+QgoZL3M84Ph5bOtNFB
         TJ+qjA5Z8GMiDHhM4ONCcUUiiF8ddeC+uaCXTvX0cmI162A0mvYlgWO7GfuNVTsm2+/g
         /9/518xrCDDRDEOvh1ke0x5YEADAFcFm7CeNfS99mbQ1BFWzDKlmGmLREMQhBaA8Ue5r
         3IzztkowIJpTe2o2LJA6RlVKlL5sKRJKggZaUtemWTn0CWu6elFsU2SmrG8dPr1pzruC
         wMGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900900; x=1797505700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7wJrCK2jE+IahX8tdshkQFrQwZAKWvFzxEt/RVxyA1o=;
        b=o1W80F+bMxvOsKH3ry7kJsZCSfCmq5cknWsDQKcANl24eTTEiN3G/TvNt/S5wbk0Zs
         L44qPIYMXHR0sWTjoyY3zVzjqD+lwPD6A5DFUqJsXQM7A8nhkX6Xjd4Qn5iUZFHs7lfg
         SAK9sRfcJwDN2lDTP5J6gCkGEgwZE5xXKLAk4xlOfYH9cv7fsAQYT+ZJB3/7vYBV+xEy
         s5P2kJldvcZoVpyJDFW3nAA0d1qjh89ITPe6s3TkwAiVhU1qcskprdEtXndqNKuDtOr6
         NYpzV3aY3UmUCGbjcq2JIFY31/qezp3oZH8UVSehU5zBT+qrucUzuPlB3dlPAK6eJyVa
         PjAA==
X-Forwarded-Encrypted: i=1; AL+hErGIj5jDFa3KVBLidJdcaR4e5QQuP/bVDWG0RXJUnKj0QeAehwIHMIc4LSICGPh+v4yxQrf8DdPvo2jCtQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9o1djJNbP/QkY83R94P2fOpiGveucfiNT+SFq6C3vbijemOLj8
	PVp9ChcOhNYhVM6jdBu38i+ZYhUq90aLU9ewyUpb9W+M97fn2QBOdb6G
X-Gm-Gg: AZFdTZeNckylvj31UdDGA+yLHpEPwQrR4waLlcfEFbI2f+I4pq2uag7rrF3SDeAk+tz
	BHVxLB2UQw9J0L9O2uacHahlh+CKssyyVY+4EmmEHRJ9hmEdDa0DxRFixrffWzpHpN3kSX4Yud8
	RqCUZXVxvxDHh9sUYmPOGjIg/aR93y5v7UzaT9Ef0iBk4W1MRDtpd5p0UOK737ZPBKgigcua6u1
	DneeM7iS4xTCGKuQd3FVGacWApWVsmJ7CZgA1CbRjs6+KBsKrmBONHbDMoxEZJR9BurMJiQRn3I
	eizdJQLgLbj2MpVeNhDUkpSOsVEWsf/+eP6CY/Av128HfIsYdnspM6MjG9ZNvOttak/Rwfp3osY
	xJeZ8w1Rq2rSx9JtgrqCYvyRffVa2cIlMXsPs9CuxE/ffv4LEJoKso6svtx93NGCgosdB3qkZQw
	m+CocXZpqM8x4w3q7X3y0GPBhNd3Kny18Nj+b7YsgKHd6RFW25XlLz94NZjwdSjsvkz82Ggri3n
	xmIPgRWaIUamRJlQCJBCAdfReT8LYr1y0fSm0hJwdCSA7ylWVkBo/w2A4B85JmJrzyeCHGjfOK6
	py87oB/HRP6ubyDVYFhj9Rwkjf+Q6f0T/qk9pUJVQbCzDyTnknERhW/gFhpZ00NxPCHIgv/2faR
	BeBT/uVXdnLezb/AR21NAyxrcue+fPMapkpl+SXMedg/W2Cth
X-Received: by 2002:a05:7022:ed07:b0:1a9:cad6:5b58 with SMTP id a92af1059eb24-1b5fe88cc4fmr4965925c88.39.1796900900445;
        Thu, 10 Dec 2026 03:08:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm16197035c88.12.2026.12.10.03.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:08:19 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:07:57 -0300
Message-ID: <20261210110758.24517-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com> <20261209104025.84201-2-vinicius.eduardo.pedrosa@gmail.com> <20261210-gleeful-cockatrice-from-sirius-cc326a@quoll>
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

Hi Krzysztof,

> So are they compatible or not? Does the device work correctly, when
> bound by d1 fallback compatible?

Not reliably. I originally kept the D1 fallback because the A733
shares its register layout and basic PHY configuration.

On closer review, the intermittent USB1 enumeration failures with
the D1 SIDDQ/reset ordering and the need for the OTG bus clock on
PHY0 make the fallback unjustified.

I've prepared v4 without it and will coordinate the DTSI change
with Alastair.

Thanks,
Vinicius

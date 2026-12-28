Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492687;
	b=OwqWUPiG8PIkOnM0RmuJUfndwabwNzQYn/fS1jihFZWAEOMNNa3kbtIV4KvPAEWAJKgG
	 +2h4BOg0ACXQLeAfAkpTpjIcfqJlzv8ernQrxPa+kHbmVeAy1AftJn1Uz6bkKqX2p5mGp
	 gaPY3IHSb6NWq+u0CPyEEdA82vSr6EjHOXXjBo51LyXIkPf/ZdOtjAdAbYrUNrLCNHU/d
	 lbGY9Ku5/PYumDhE1dNazSReKLmhXqGO/YICVNjNdr6TjlGfhgiW1sUvXmjkuRYKCEfGp
	 QHioCCTQjSQrPc1jWYMaj8+mLKdWkb777edH2PjM1saXDhoqLVbXeZemN8dJm9TWHlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
	b=DPU9hV2QN137VDwQfWm5ufBzOLUX0sjsUWgQuo48Z88cinz03rLegFOjAdu12Jk2d0GS
	 HqsM2e5r/P6QgJhB6oteAw6vZXidDEMNl/QVJzKX2TXLBOlt/yxHFMrZsAUZyCOoNGBP6
	 5fJyNQNUSIO75UovNDHZYch6GqPLb4/omaMVTCReRlrTeBwN+n+yNCh6r+2npd4W95nAe
	 7p1DHi8NHgmzN8DP7CaY6jUhOiypGYSzTocwLLe/TN+c7iyS4mNSXGawyQ4/tWGc6dqG9
	 yqC2HWW/MRtFbZP7R3tQkvgVg/8a3hipO4BNvjOpEMHBPbxSBM6O+NG8uYTPLzT3EYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7h+cc7o;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B42606A696
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B42606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7h+cc7o
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so10430825e9.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=a7h+cc7oMjQQLW+yCjeRT7+T1F9kXgBhyR1gYcy0pI3NGI9OBVkbDnHPiSa1bfwjEI
         2lUYh9mH5JEI1z9oQ4wQ3cV1TE6xtWseuRe3jrioIuK8oOTThGWgImt+mxecLEyoaVUh
         fnKxvx+CclmBJIqF0xWBeHqACuZSuXI6jri+YihdmsFRzucznIp0rWQ6H0SJvT/ABBuq
         2Dgnl3+wrZFSKJuIA/6BmgJJ41rIgOfL9d+87UXUOLuGm0zt4lOvQfUVoqO8VF07kW1v
         yDJPRLdtTHOa+fy23DvmCaK5ji5bCaTV4hxCfkzq4vxyPPs5h0d50KYlpRQHijfPhbEJ
         AKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=v1Zz4GxCs5JGsXdp7Xz/BskV8h5nqFBuwPtOm9oJBSuL9DHDuNQsAqnPCeyxm9F+FU
         u3RvqpUcIXLn8UDzD1NOAM/1n6yAUccVflesNGyIrpFBBcz37XvvdP7UE0J+iCZWMdiz
         BEf170Pp5xHA+KuEyDwrmBMLTt5IyY/Y7fhZbIH+qfSGPEQlQKkU4KFTfpD1faqtyyEV
         tKY9ehzzarxkMq8EXlH9lwISOqngVUTF4vTWda46AsDJ6r2dXUU32SpKlgKILQmu1rkD
         wcl7sIdsKyFfSu5j23XcCzZJ0kvMteEaV51eDxa6eVp9XZZZ1Ud5bn2cjyFxcGA3yXWd
         391w==
X-Forwarded-Encrypted: i=1; AL+hErHjfl8+HRGSS0cYRrLAUUGMAXhU+cFsAI7cAErV5jeY37WJUTU5TiiYQ+LyVrXTcyy6rI4HonGL7i1q2A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFX8sdDsrswa1lsEV7DtVGLZVdCN3g6umIl5gfLYz9xx8DfEWkt
	L5UpBGzHlSCqAmslS7k7d5jpeHhmhm0HS2YeYjWuRotGZACnQXWyCTge
X-Gm-Gg: AZFdTZc+tMhhp8hAghYux18H3ZdZd+5boA2AfEQSS/HMcjcPGotL8KAXeoCV27bJ84j
	5DDlAnjW7KXFkaDmhNfM3yQDa4JDntqk54NrKB24KZ5iVGCNqA1QABo4ZV9SKgaKlrnjzD9C3mT
	BYNW2Dir0m9psBBWUc85BoVNK9KE6Avuqt0/zTj5MYxyg7rb0z8EASDe894wIWiFwMjQSWGVcbC
	XApcIzczUVPUwkNm+FRvjVO8mEt8Mo3GhTywV9mIkJk0S8r3SaqvJfR4mWuZHxoFikKHGojHXej
	E2afu+LZC1Y+wgFihEu7vi+pUJs6xLW6bXafu0jw3HsYCZk9NpOD5AQZSSZbHIp1Huzk0c591QF
	B+scTBchaQ3BeZvmQAi3KLQm39k1Y8147a5DoGACoHIQQmE349pDTEfJ+Z4+V9D7CcWL0+2s5kX
	etBklZ47UtG4mNwTxR5mBZSaxAV5DiKZMqVRlpcI4UmHYCiIYOLZJxE6bciNwN4lcmHjQXDViPf
	X58MDYXr8wSneJ/BhXRg53bNXMvAH5mAmJrZvEXBFdNiPfYCexU7Kmdas4UXMFbX9a4q5DKGSTE
	p/ZwV6J+/hgPg7QK1vwvOLfrhvrZzZoagHaYCll8wjlSRbyi2fPB4YFGMI6tYZVedK6l2r7tPFp
	+Heu3vrL+lqvgOFDKrMn/dE4q3sbjUUn1kom36lqFLnPXkePpLlhUnQ==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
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

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander

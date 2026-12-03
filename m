Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267053;
	b=ffm3PJ4OPicZrvqcyPGRcrMmauMZd1p3lg3nBUl7gEy1U+QmhDqm8EpIdKFT9n+vqD9q
	 uDvDaqOwM2wi07KgrVcQWjk+NbctKgNHSUjPdW2PS2ECCMUBxcIWd7tn322NUlUCIx4v1
	 DjZgvW3KtKTqmTvzf/kR0QDGQbFCP4hUC4GCgxeURbtcfEoVFIA1QNLHCiw5NOxKp61bd
	 BCPMiJeS5Uy/YWs3NB0WIdj/fW9SiNXEyNhutEChxn3aVmcmG15THA0aBxR8BB7fzj+tM
	 ELWYHZNsTR1LB3IDaQfKQSc8vdXPEfNNBRv+vqNBncM0JpXZUnOiKhos42wRkgnNNig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
	b=EZE203GPHO5yGPKbeLzz/IDTd9xhMc+Kx9/Db1Zpo79TBbsUp8VzsryO25cv3Dj06VOv
	 1SWFr/YqpGNxeFU+LVZOekRQ4QPvwOwr8bsdT2P9sQQcwYnWvZuk7QSftnOUWk6LgWIhx
	 TFj60pey47CJGSVzAxLlfiTLFqHJ72SpqpMG1ZTG7rhgBHXsvLsHaU36UHTORgeuxMaM6
	 N0jxzmeqpx8Miz7jiSHMaiYJS8N/rdfj5QyL1LEuItqxrDOjnJiSD+9gKnbEgfISs8TWo
	 zskM8OklcRymOhcbalcAPiKsEV2/Dk/bHL5BQcpsHZSTxVQGwb8NYakbmAPxS/8H/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKvbN9+A;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7029606A6A0
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 03:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7029606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKvbN9+A
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so4474434eec.0
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 19:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267052; x=1796871852; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=TKvbN9+ASm5AG0B4NpK7+bJe3C2VN+Y8DzK03WVeQl1UzcayywMSFkWUcwxOU4d9No
         448RjeU8jZsj2e/bZmhhM4cjFAYUPl8d/qOgiV9pwNeM68iQZNYD+NqY6I6eGWS70fOi
         SNjSgPVj+OhebMPDOenfMcfqPVD9l5/OC7aJcOSm2xktQLaFYzVEJK5HB30bhlW3qyti
         Xc7nWYhsohzS5FI3xIoWfv5t9aCJEBvFb+ACk0RVjX+w8MiESwD0SlaLKPj/+cNGPevG
         JokFabaFLRU+uk4fkNJaJaqrPOG7P2fXCDSKW+lOJ4RbErE/rdXFAyA+1Ua36q/m+QrM
         hD6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267052; x=1796871852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=H7kTrf0aRkRooHwUPNDwoYHh2LZfzQxYV11v5zRzwEPxvuTzQV4e4S0QjivEP7VEsY
         M0pZahJahbMrde6+9y5//rJzPN+hg38ySzr+p/9lZqtOLr+TdLARUHj5lV5daIcgHdqw
         DjZ1I/upgi1fIgTvAuSFyH17w/jNVtW+dSlrs7/OfE3+Z7s/6hK1J1Ln6mr2q4nMCF3i
         oc3NAv2TY5ZunhKA9m1AAVh4Fgu1X2+wRp3s1OzaHTkqECUzoEKxLbB5exINScQdq1xC
         +XPpLI63HvTTIMgHwQa9he+YyglRtL7haTWw+0a7NHPmPmDI6R7rvcTwjmGA1FykT20v
         zLqQ==
X-Forwarded-Encrypted: i=1; AL+hErHBU5xrmUdKVTrVyeqD1nKLjFFOVdjE32MWlGMKvQqO1b8tG4Ya7/RX0zynJ5tMgW9v1IKbSF4YeL5r4w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zCHN30kr0oW7/k2bKxop9u72Dpw2uyYoPxUOCP2wLeOAP0UnE
	YJi9I8DHCtbWHencYcbYXZchy7geI87MarYxAfGlHw+4jnI9GTczEEp6
X-Gm-Gg: AZFdTZcJrV7AbCGUSJYpXjIn1l6kKX5klUHw/iMlrPq2vE/lRid2jCp80ou2Gc5MJDd
	50CoJvggAKUr/tPDyjTxd5EbutTrvkMn4jOnoDbQ/k54KNTInQfLNECyRLR8etVTPy7k725R3eh
	HbxFg1ZfToCY6PU09WX9atO5rrLXEAeJoQ+4TY2lDNsfKDt64btWT3nCl3HW/MHzj3vEZJLMBrC
	ipNK9qlIEpgeFtx0a2FQ/VO2rjdxKMEKDak7XUIUJUBfj+gAWH2VBN1fBFyeIg+UPOvQ4CFvx5K
	s1R8t4AvKFGdmysSm3wBqJ2NL/WbKgdNZO1z9ilR52NyXajGmIqAD5YuqtLbvH9WSsU1VngE/hu
	I+bDsKiW4BvNICaWjzwLVKfw1b7Ab+4GOa8N/vCfJ8KWn3h2cm5ngV7ZVZuvOrQDb6k61b2lfCo
	MF7TK9XO789qv2SXGFISTFc6ktsGHYiaJl2TsDWJShQW7b+6SD2rCIXVOTjapB2govcb6IADK7p
	k4NN3CE82x3ni5FBqgeviOoYyciY82D/ECn7nA2/yLpK0lcZ2oIOI13wiVczmVHXwbkdibx8iqG
	WE2AwmPQNruoxSzTI2E+BbIOawEkmwMSoiIyl2h5TdAYBPIJ8PLcwVo=
X-Received: by 2002:a05:7301:d805:b0:387:4455:b38f with SMTP id 5a478bee46e88-3874455b9b8mr424602eec.32.1796267051577;
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm108654618eec.19.2026.12.02.19.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 03:03:08 +0000
Message-ID: <20261203030308.17770-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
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

As Sashiko pointed out, this is missing:

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")

Thanks,
Pablo

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701968;
	b=rHkqWb0k0ivC6d6v2pGJ8bR6bPlW0ixADSaugyCNSZY7Vc2Y4n8LHIy/8itVd7yie0+K
	 BKgA68ogPpNsq6Iob6oFmV0NXTbAb1TcTdZY54iXUo/cRgvOZqkNj2nrKysjGrJtafeN7
	 rYU2jBcWVe7TAO3d1Qj5NbTltV6la97PoVeFK+QKORFYkrnN3B9ybVt8q1eQDXnSq5AOE
	 f5Q48RiZzLNFk/j0FiuupHWQJfI3L2Lgu5yL7YS7CerBoLFlcybxYVcyF13fNFcIsROC0
	 JARLzSz/4DN2dHbFiHNe+zKjb45cVYvE2076q6fSpQMTO2qHEV9dSvgRpN3A8Uu0DaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
	b=DyTLW1hgmO3Y1Zx87FmXU9DeRSpOZ58iBRxPFQxgEjP087TyrdwRzevWPef4+8sl1Dzy
	 gLUE4KFrLLUGDFvUCbzjk62dAa259A5QhoaJhLZ+dhImzhJMTe2R6As7VmvbwF0Ftybq9
	 4yAQ44r1zqiqegjY6YB4fb5ZdFnGXtmAkVICBMwI7apFEdIF2+0DVo9iklURC9M5kq0Dm
	 Q9t/aKiGrtxnelE+IAdfSA771/DiTmw0UH/5E4MmN/22LT8yE/NYjwN9kfS7zpJP/H0+A
	 kqLQaHDIvjjp3P0MO/vdCBN9sCL+FtNdImpx939ksFcct/1Q4N7gfelSSH5UYqKmV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlOl67q0;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795C6606A32F
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlOl67q0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24776135e9.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 09:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701967; x=1798306767; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=YlOl67q04ZQ2EXQ/+Pt+GfefQTdYaGZnRidQAtg+nLZYhr6rSZ0mljaFBjwYlPd2wx
         ZJs0IF17UwHKBnYd/bJkNQNYVrPjhbUL73Lvbpt7T3hVlahdtn62MJN2JEq5WfWb6j10
         kq98v4kApKEJSFSd3Wxg/NLdDyZxdxY9No5O7R2BESOW842kQVZL27vcO0TBTnQ6UkV4
         lB1GfNe1fm/4nXrJOntuEkCe4hYl8aFN6FYV+unm7k9NovNrxUfF66ihyS5HMlaCNspm
         2klTHIAzax/ARPedA7O09pUpxVIlH3hQBnIU4d3q5lsDGF8Gs8nScLZAdoyFYHsOk+bJ
         el6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701967; x=1798306767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oY/ieVe6rllMtB/GQ3VGIpTJmiYDGGyazYf3Hrxc7Mc=;
        b=s6uMEodZj8Jc6XYyfKsok9ifZSTrMz4LneG1o1pn/febLas0FpNrbKAIS4VjHp0Uk5
         gGT3lshqEY8lcQdHu1FQaawlHaXwebBw9Zo8ENWYkVHdiEE/jnnyqoAJjqfNg05jJdLq
         AQo56j1tv6Xm8t0nGbE1YJtL5gcgmywxkPftyz1OaOqNVa/+HOxuLcMLYEV4fs2SlEDR
         ajxwmTOVNLI3CucwcV7wJiTvLPHJTqb2vDDM36HB3tZn2WEqJ/8mAvc9xP1Us6+Sehyl
         HrVqQbWPHb7AvaX4RmoD7jZ18Wj7oWEmWiylKNiHA1+WIQMNTmq9QFdTDAAw3noYnq+O
         NgBQ==
X-Forwarded-Encrypted: i=1; AL+hErHKNpBFEFb/hVLybwL9x+lOEF7ooCIDtdaHlekTrpw5f0NOWI65Db1vKC5HqJFCAQ0N50m7RI6kc6NWcA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGeQeOxK/RwCSJO8npSof5QbS6ZZ7Y+y0964SFsOa0q8sqMpIbP
	o4pGqUADRO6eyUs6wdmO9cQb/iYIFmWkmbtQbTxzgWHQO+y+Y3mHok92
X-Gm-Gg: AZFdTZfC70fWJLhG6t+sBT4f4w+oyToGIgR5zsNstRgUBshyYZQ3widG1r58l0DsAs+
	QgcRi0Hbd2LhE5Q2zblMTRCFtBCdZAVjAtlb+Is+iiSlp1Zl7/92VUAXAIhJgbniNUOGBnL7my0
	qxdULTjkbhy4gWczswgmZdzLa1sgDhWJzZ8UglMMHoOCgGIogqNxfMlCYbWDN+bAFTIThkuiIyE
	vMKgi0TUxcpNRLFfSoX595l1riQ8uk6gbgyxuJ9AOiqH8M5pM3xyfAhz75bj408IjLVTWZUfKZ/
	1wxJbFnzNgm8t+3YXaJXgp9Kr3dNMj8R3vCCNbDTCsV5KPverexm6WuQnWUOlVwz1cl4wUU9Wr4
	FLRXzTm2DDmipYzqiWAB4E7mvGWr1RJLpueVzFaDZBcp86ap1PKqRgeHM6pH8myMRhkwKZ4ktcm
	4c43FpMOWULITYvQna3sHWCC+EENm1AlI9a1sGBbsO3LMbmS9T0qKCe4j6Pm9haLRZe9FzlqMcc
	mRf8TxSxYhXzjOW0jAi2ve27QVBLfqEN8qEVZ3j79VOlUrXBS5Epnom+XajFYCVPdga9nf17sKD
	d/JHxysfrus5p8LZ15/4bVGSHaDmhzeoa63zEa5l4eC+7mVR786fKmsn0iW9ZP+3ppwZ7EM8Lwh
	KK0fjADB2RHD1PxrV6g==
X-Received: by 2002:a05:600c:4f12:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bdb25746d1mr42467485e9.31.1797701966824;
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm98656735e9.1.2026.12.19.09.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:39:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH can-next] can: sun4i_can: add system suspend and resume
Date: Sat, 19 Dec 2026 18:39:24 +0100
Message-ID: <20261219173924.1383605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
References: <20261219171547.1341911-1-angelo.compagnucci@gmail.com> <20261219-satisfied-wolf-of-popularity-9b3b94-mkl@pengutronix.de>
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

On 19.12.2026 18:23, Marc Kleine-Budde wrote:
> Can you tell us, how you've tested the patch?

On an Allwinner T113-S3 board, with a USBtin (MCP2515) on a PC as the
other node, at 500 kbit/s. The kernel is v7.4-rc7 with this patch. The
board only has s2idle, and the SoC RTC alarm wakes it after 8 s.

- Frames in both directions before and after resume. After resume the
  controller is ERROR-ACTIVE with both error counters at 0.
- I wrote 0 to the interrupt enable register before suspend. After
  resume it reads 0x7f, so resume ran sun4i_can_start().
- A frame sent by the PC while the board sleeps is received after
  resume: the PC retransmits it until the controller ACKs it again.
- With the interface down, suspend and resume leave it down, and it
  comes up and works afterwards.
- Suspend and resume also work with a flooded bus (about 1900 frames/s
  and 120 errors/s, from a missing termination).

I didn't test suspend with a frame waiting in the TX buffer.

>> +	/* A frame still in the TX buffer is lost */
>> +	can_free_echo_skb(dev, 0, NULL);
>
> Can you use can_flush_echo_skb()?

Yes, it fits better: it also counts the frame as dropped. It isn't
exported, though: only the CAN core uses it. Is it OK to export it in
a first patch, and use it here?

The Sashiko review also points at races with the IRQ handler,
restart_work and a running xmit. I'd cover them the way close does:
disable the IRQ, cancel restart_work and use netif_tx_disable(). Is
that the right approach?

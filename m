Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756272;
	b=GeyrQQMhIikKItmEPSGOvtm2WtHFpM33AXdO3QfFBaxqlSYFgpYCnNdK09OkgycDkDAR
	 JB+Wtyn6CxUCFyoXKbHkSpBC5Cflk/F4elV6RM3PP8nYQJwmfB/uouq7bmxk6nz3YQ8qh
	 X+NeBx+ByMps/lzaTVMlGBw3P1z9KyNRbWMYH7+vuPb4bZP0UBarAgGxY2Cm5d9yR0g5A
	 DRXPnaJxzgalckW+guNKF8Z/Z9/7ceKspFmUH7sVfHKuUvnKNxElqMR2UQaBsdYiKi8k2
	 BO5y0x1kySQrOGXwkbvTeUOxHCtJaE3n00z5K1YHoe8b8vWNmjpqPRlNluLfwPqmjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
	b=jkabtYMNK0JlwumvcPIWvMX1nKwpqi8RaGnlVKhHENfge1tyxAiVBawPJMjyM/OxgMK9
	 V5+djw+FnC7UtOpKJ/Bw+yKQijbJWtSyGngoksOvu6in0A5J2445/m2+PDm6F+VF23JZt
	 uSynoEfQulwJHLyDSWHBylxsz48/pnW7/qasX8pGLrkT2qFcY8aO0GElazadeNK23X9uN
	 FOK/3ehTAab1gEcOb0/Y3X10JpoY2AhB7hks75rvMoYqe8Mw6iNk0VM6sDTs5cAjViPK+
	 Up6SMCFrpS/UW13J0ivpFlgPTZwbWY5s0yEDQhHQq+RCR6PbHEyM7PYwbkTarah+G6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSI3pp7N;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A63606A32F
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 08:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSI3pp7N
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1227963f8f.2
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 00:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756270; x=1798361070; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=jSI3pp7NJiPnWh1up/6y87VJnK5EPApjm50y5OOI8p6wBG8jgo1anFK40R5YvFaZoy
         QgZTYxh4EUr6tACIC9rw1OQjC4oB34Fdj3mjGvbLDV0VGoAWq5AnN7V0iUUXYoxjSosX
         /6RZQbPrUbJ5pXenpBQIXb3M/WDa9iBH1y1rJ1yS/mZFk2fJYn5d6CRF9Gb3+QihfCXK
         Oe50yp8l/ZEyXFayKso22cd9r3akXjogCJTHtGx6nB7+zkir1DcEn3V6PnyI1/57y9LS
         GR8vd6VdKPa0EH/LWnYxZhJVn3xUYykgOVgvcqBER63G3/EOrANSlGBwphds/gGrbbuV
         8qxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756270; x=1798361070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=Tk7WH6Qgj/GdAGqRRLFu+3K+AU7rcgcFznLjTFoD4B70sspNJDGa/FB7R0+AfpU8V7
         tqwZ4hTQPqZQHJhGEy3AnhouoxEgVmJP0Z0GXULRxdOMjuHsUPvZZrIa3NLLA72mFFVx
         8IuHeN28fkPI4tV7UVZgzC+qW7Di2sxYd70oYOEkRK+ex5on8n7FAMOOnwZssvIOwfFd
         YCzr/0ImeHZp6n+T1ebvz4KoC3tdhaNMebFvwBe9nLxuPLfpAFe4hZhONeqFPOHQ1BUh
         crf+MkOv4/H4hJriEpLvp5M/decERaE6yqTWsyRNnKTFpzMoIW8R+2UR4E7CWPptK9RH
         sEEw==
X-Forwarded-Encrypted: i=1; AL+hErFE/rxH/8XP/oMZxvdTesQkWuggH2iKDudoSopOUG2GXR1gR5R/3rigej21eqJJlznyObsP1wkealoiXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEUvbo6tXlbqreabJXv6QlItDLz7xsL9Uf8fv9ijrR8e6M92TB8
	+VwQJtua/2MgHaFoeoNzxFnsdsSJShgqsOkIYjdOVDwWvXL0NjKlxzWq
X-Gm-Gg: AZFdTZe22wkqUxNzk0FQh1LigcO7Ad5f6ZPvhcSuDdorBOrRjQTgzOJfIvBSOC+ysuC
	jeW7MG9KpWJNbVLUrieVNdzf1tewBVtLeByrKWJDNryAwBg4nKmm4P2zhnkJTPZG6p2DnaaalY5
	HPaBK3obnlP8RXA6I1760OKAQn/aaqg9WSgzOM4CoNREJTgGV9VoD1K1kT2XTCVIR20owRaROpn
	S0Uhoc3JQ9+0t4tL1Ioy3oMzk3buSk6ij390dbPOchG/LwgS7w4JXb8y2iNHhUJpgbd3WxX3kIv
	iosiJIOQnQRu7b9HVcXzUTdfaEzbl0Ac6JvhYs+wryEkmXSLUogrWK2OOF8fjTinFA0PKv0lSJh
	oDDs+/xhGSJFKMRJbHmhM/sbsFgo+Um3ZbmAz2U+7HHR7XTRIxPmtgRjJfVyYXPFIEfCJxsnGfp
	DcS5ipexVO/sebth8QrBEfMZocNFLKXjLWRS8AR8pAvhM5l0vsgATUGO4aY5SpD71R5eEd1xiP9
	hIdumPg+kO7tr50d6pSx2OECa+9+kk+uyMIcqPE0oTw6NXi6r/4oD5lfr3Eh6t/km7CA1CC+cfS
	K0cj312YL7j6CDeSYpPImROICEsfSxJwx7hqX+W70DW46QXVM30Q14+qSKdO8Z9TQx8dQsl7
X-Received: by 2002:a05:6000:4304:b0:4ef:6d76:b6a with SMTP id ffacd0b85a97d-4ef6d76156fmr4904826f8f.27.1797756269948;
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v2 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 09:44:25 +0100
Message-ID: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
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

can_flush_echo_skb() frees all the echo skbs and counts them as
dropped. Only the CAN core uses it now.

Export it, so a driver can use it too. The next user is the sun4i_can
driver: on suspend, it drops the frame still waiting in its TX buffer.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..382ca332b51b1 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0


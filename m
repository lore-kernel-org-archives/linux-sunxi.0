Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764106;
	b=e90c8ypnj/sGWYTavCSlhLKM0lKIh/aglq81YP8O11MFqL5akpzzaJhLQKkSVlLk11Ew
	 vBaaXYBGzwaQtviAZuqL/9n48nNM9rR2Vp8uwfiatsZnokDAB/Pu26hcQyZXtYpWDtsCr
	 0u8B8jiV4ZcOGI+ctXF9qnBLlXvtIbhe1VQlGhiG9+tYhTt9sv2lrYqgD5iqx6X7eUWrt
	 DofoP5IVxIQqEWgcluFe/JpG2FcXsE79lK7Vtnx08bIbneJjrMVKf5yLLzQfa2DOlLEti
	 i/g1+q1h3mdjBhvqFRq8aX0+vCl5Hh06Km3oF1VieCr2fjk4OKRFP2AxWjoxaeMmYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
	b=5obOxWBkncExGe/zNwdY9DuUEil7vS02UV6VG/hrW+RI+i6qLWJwFQhBviGaxmGZDiAE
	 60PGF0KE44BlaSY3UQYyR731/c04GZSywhlvLLxeu+LpOpuSJmhMD0DNmU7J0SZPl5/u4
	 9q09oSFxuzL84M+hUKiXS8YVJCDFifK8UC2smcGieyHhSZF8X1AAGfEJQqvMa8owMCgek
	 Xazi/UDrkyD1/WQW8UGKrY02qbxw3B+yBX2f66DF0NLdsHiwBgejMnJENH9lrG1KmzbCC
	 hTh/wAW1grIy3ExvO4cNmmUMuBx1R1pf5Hx1h4mm4I6EEyEclOV5+XYJpZ4qiPhV5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBsx0pJA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8329A606A325
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 10:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8329A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBsx0pJA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so32792715e9.1
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764105; x=1798368905; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=aBsx0pJARiWIQBTFS0MXb5771KGHGyRcpjoDnkNcgkl4u10DsWZXTjLmMiX4ZzYMsD
         pDIyKgGgQRWlcIqlffp93PfMnpMRi7nvdIGRcSwUB5MHNev6RjjiydJ8bUEpTRex6Lqz
         Ek4vkjvw5Zwb3n25NuucJ21/DTLuVZBiLYNxEVKMTXMXcrHbCmWzf2jHF+2hODyfKs1U
         RWp962LifZSDp0Fnz4RA5eyAomL35vBODV7r5kBaL0jZ5PY661O6JsWlZjNBAxph7PlN
         Fm33KbVHr03cSwGJm7VkQ1viJZOFKkswyFCCQozmnSJ5E5M7hWsNQ/kIrHXhaHbweQap
         chIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764105; x=1798368905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=C4MFrSgNlHP92bDlyrEEEKq9YykE5h5bkvg5GI7t6+pcPtSbLmE4q9jd1o2wnINnD6
         qPxmJAe/rreJdOm129/63NJxd7wXetg6dTQX5rJON7O7aHjITxyaKItG/F3lEgRactBO
         f1X2G7rqh8T8bQktC8bBxeBQd302gsLuezuYp1gRvwn5aAUDo+M4ORfHrBtaGj2J5six
         4zbmZapYJQs1NTX7iOeiaDmPh/+W+PkYzArLpa96yXrs9qUzOdu446nGHMwGin42u7rp
         k0rnmVOOeVrw6+49Kt8Wd81NOM9Wd+ndvXfArO5vDbAnaZGWt2N5HbtsKydba6J4SL3A
         49EA==
X-Forwarded-Encrypted: i=1; AL+hErHU+8UNX3lo4yH6WamMkNMI6qAzVtoDunucwIJrSJ/stfBOWJNfk9jkjAtRdJhMAOEJYjYUa14gBChQFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEj4PM/fTB4mUITJu3SaH7fTO9+B+IVJbYdMwAhax/lfV4IoeFD
	MoouGqzu4CwJeXxJUWK79vZOuCRKXI+5BbBX0Uo2L58zRd5VKCJ9w+qR
X-Gm-Gg: AZFdTZepwuXtbawcUyxg5dKwsBAkB25uJ5sWarQcbQy1TXkf00SaAzksPbYPXF4ktEE
	adYS3hJy7BKyT6UN/sd96h3z6TwUO8pMa08eOxs/sgsOhOZ4LmrlH2Pv3V4RCIWADIkFJy69xmF
	O7h73n6ONUaPceQ3xYnXyKi3AhANSh8HFNzSgLa6qkLqNP1cN8OnpLeSQinqkpF1nBNehm6tghD
	5RvTa7si+ZwSZlaAUA0VpAHnqrG5h4+rTpNS4uTlBhsVs/eTsr9Gj0HW+wowOlYZIy0qwPW4OQA
	qrP5cOI4rR1DV3Zm1Hos7Kmwcjs+iWdwu1xoB5JyN2pSvjzlKOfnq7KWqcNMrLdhYFm95so7oRQ
	6zVzN+RIPiTWE9fgRWc9WH2DD+jIqOw88BjNrJ/h1+v0BdllYRtg7m8BwGfg0EmNK5bU/bfjXq8
	qPvbU1EMBJBgLyenlRIi/SxH0vplAnsVu4QcZJhuEPsJ8Jr6LCmaFc6jVvgfq0bxHPhTGird/Er
	lWpolD9xwc61sG7CAPr5XuNO0ORmS0OibIuAFhjEZCRSoMsEzs4RO1Dn/LAOg5RqvkmsW4RWBcq
	UGE7Lk478xU6kG7iav4aFvhatysTrx58WUrMGjL/gz5IdYuCTK3ON5GhDprQAX43hGJkHkc/pw=
	=
X-Received: by 2002:a05:600c:3e83:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bdb28a93d2mr62372015e9.9.1797764104703;
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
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
Subject: [PATCH can-next v3 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 11:55:00 +0100
Message-ID: <20261220105501.3650171-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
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
Changes v2 -> v3:
- none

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


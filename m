Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937034;
	b=ea0rtJPT48L63n+DPiIiOeZk4XXIH0+491seonivNtiWH9qih4G9hE0Oma4zx+EcK01g
	 yOBq95OJoBgbUgZEQYizl8dYU+ygU4icCwfFpfIDNEBJ6Mh+dLrbSZ40g1MTGDB/SH3C5
	 mSF4DiNEiWiM06wzdMSLyk/86KjU4I5BOmLGxcdAbX60h6wpcC6dwWEGDdiJEiUTzKJko
	 3bxmaHpv+/J/7b8bYGjeFQYXoa2laIwGDI9kSPNp8ljqZeLxjuf4WU9eMo8P5LkfHgTTj
	 1s5eF+uK4h1xVgN1emp4k9SR/sNGDGv+zsJfC+NmX/kgMw1tvDgbzM9+0kf10PwTuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
	b=ykSIlWJKUTDpZrgQOgcCZcGHPq3TsC1+NyBkUcGK+S6HJeneMDEhwkeOlON34UtpBDTK
	 VZi296I2JrInF/n/fnYnkvmwude2dC/FD+DX3BuFaxOxHZSJPsWyRnSPI8f1nv0SAwELt
	 oEAu9jsvSSR2Ha/T8u9nM58rE+vYBSEoZLsJG4+Xq/+Oe/P7VNZenBbNFs9qpo27b1lEA
	 vi1TYUmLExiW/wITt90A3SjUivHzUhCN/lqcV4PTJc9sa72SiPOUtNTks9ausm6QdQTXr
	 51f4KiS8fCLMz7CufjiXdqQwdo8Z2JqUU+BeZl9l6wDQNZGYceZa2b17SwMw2fz7WVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T5y/+7Qy";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0899606A337
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 10:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0899606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5y/+7Qy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso497358f8f.1
        for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 02:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937032; x=1798541832; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=T5y/+7QyOdxEszSjcgMi/SU+K1UViSrtkTmj3J4hAR+sX5LcrFvX5+Zird6dOKAFBg
         EcOYSCtRMieX1SMvEWCI5syM8lGdvHhhQe1ZPBfmeKAyhVTb9mZqje+UPhYD9azkPotb
         4Jh+WQj1beXlLpw2nCQfPrRG+svnyi1qi36/TYOQkKu0XDOsUJyZ/7W5XggbacxcQkWy
         fnp8UqWOxzAWwUrWu0FmKF3OqQS5JENc+PXfSJs3JI3CApLveYOHEOcHBwPK5IO1vwcl
         f/2K6i675GHIEtMEnv0VEcKtRSB6F2BD5LotmNIZqZqYQuPtpRqSLGjWWdRHCmElbJVk
         y8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937032; x=1798541832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=s95iGMlrkLXe5zHoZYqdl2Vsi1rW+FyXNaUMvuZKyambSssIuUcHdebdhcvhRXshwy
         wv/6hQD1tf4SuAriheSd21zbQcfIH0WJpcKGrcN77GYUOM1x7zcmuVPRdF9lILzF76K9
         3sdOnU70y+GrXSMTP52vtc+Fkciyza5WriiP0yu/0eKiditPMRmVlXSdl7t16imnAdBV
         UeU7ZC5AqWOtpsNPMCc6K/Uw8l4FkFtej0AVRcg6zyTjDqrKqWZ2ihf+ZFlZ4KZZXNbw
         ogqsXpIUBwLnetcE5C/G9sp19jABIUBkM4OqJygfThXdYSxcdCZkbESujB/9QRsDIzKi
         Y5Ig==
X-Forwarded-Encrypted: i=1; AL+hErHUzwKTCsOuAvojhWcDkjqUHOkjrOdrd4ExUzTPhx3U0MnLVzwgBTRnbMj8H1qBpDzR9lkQvHi+p6xdSA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqTlcgCxhhdc2K2PaBje9vVOE8OsJ9L0kwhYx+gxTpIJnyTRx1
	PdRpMqXJGaINlVGJSRkOX7hFv3e/jQzjhH7xwvwS02q1punAmlrljn6n
X-Gm-Gg: AZFdTZfvaVbqJF0aLB/RMbc9sAB2121/loggmxqPa0sUrg9yVtWGQ43MXT1vBouD76h
	hSKFdFGzsPZ2OldUMg3jppFuNjWSm9qtWAJ80hFj+P3ikkuRD9mafw47QvMt50P4ArYvpUwLeVz
	vcWJtWpVUM0Wq8qHqJvNST1n2EMbFz4ER701eCzOcRTYlV2vYJcere+NHoTlQtROltE8ZYyFx2l
	T1tz32MBnWATJ02HrLmR4HVnn+lWoHNP3EFIYZXxGGJxHpABvKTEJ+JKjFKnx7M0V1GjjPmnL9x
	yL3FDXSTjjibqeeje6OCadQ597FAy3bRhyjy+0CM1LD/sKlIyDdEl/VIjjtJ+E7NgAZtd/S8ag6
	Q1uvaaXlRgSxPaSxAeyopHRIW0mPyv0MUAEV31Fm9Tooe6y3x+4WT1RSF66rZc8XCtZLZ8xbUMh
	2sfgqTbOYDl0zA77PK/cUGhrRkS9gJ71P+oAoo6f/XBa96/e+CsFHk5O4ICltfxWlMLE6XwJF5g
	lX+SANrAxkwPFg1zsLA/9WkxQxqE8cJ/b68Z0yGdf9FcpXoxz3m6Ye6q1vFnNSvyEb0DMEf3FKv
	JvEVEwduuIevq0TL6za0VpMCflG6jjVrXry87HZRZpxOPRoGOCCcQXDFXgFlRhcAAIMwxqyUapj
	tOcXXUNCENBegloBb/g==
X-Received: by 2002:a05:6000:611:b0:4ef:fae8:75ca with SMTP id ffacd0b85a97d-4f00e1d9813mr2936278f8f.56.1797937032062;
        Tue, 22 Dec 2026 02:57:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:11 -0800 (PST)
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
Subject: [PATCH can-next v4 1/2] can: dev: export can_flush_echo_skb()
Date: Tue, 22 Dec 2026 11:57:07 +0100
Message-ID: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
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

Add its kernel-doc too, with the rules for the caller.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- add the kernel-doc of the function (Sashiko review)

Changes v2 -> v3:
- none

Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..33c1d2e5e9f29 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -24,6 +24,19 @@ MODULE_AUTHOR("Wolfgang Grandegger <wg@grandegger.com>");
  * the IFF_ECHO remains clear in dev->flags. This causes the PF_CAN core
  * to perform the echo as a fallback solution.
  */
+
+/**
+ * can_flush_echo_skb() - Free all the pending echo skbs
+ * @dev: CAN network device
+ *
+ * Each freed skb is counted in tx_dropped and tx_aborted_errors.
+ *
+ * The caller must make sure that no xmit and no TX completion use the
+ * echo skbs at the same time. A driver with BQL must also call
+ * netdev_reset_queue().
+ *
+ * Context: Process or softirq context.
+ */
 void can_flush_echo_skb(struct net_device *dev)
 {
 	struct can_priv *priv = netdev_priv(dev);
@@ -39,6 +52,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361481;
	b=TlxqCbtSH0N47Q3ozhek+N+mpgR88/eeWQHAE2SEyLUNyaKJJJ64RX7+/WQENPCEpJwp
	 qiFU7XRGP6TppvHC4m/qJrPzftjgxrvRRxmBghcn4RyTm4bwGldJD9dbaTRK6nS6r+FyL
	 Oa0vWaW/zqMMgXKzDn+BDQpdwi0xPFUyY8u4KiZDvtdm3oYJhSxG5GWxW7gEF/DPd6Vuf
	 raVGEToyi83s7BJUPWuHHnya/aB8vsIQqdwQUHg0aXzzWJzLUzg4jNbw2lNjblYybyuNT
	 JxNXdH4fP508U0cHjm1tBzA9dd2B45cc4prmuE73hvhqWUlHEGClwezTZgi7/wVBrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
	b=YpPVXpHPAKFld2Kl9NWO4zKiDZP5koZl1g7MwH8BMVIM1m+ZBEVE5C4gPN0z2EUlNSEY
	 Q3ZT/DsZQv4TfiOvynSRChbKapgPIfU6iFyKEFa/befaGGSCXu6QvOhY4nqRY+RkO7zwE
	 67GR9X/Hi64gTkPJLpo2BsBqXK39MLs4thQANpRCeNnQkrBhqOU/Ick/7gwfeY39B9zr8
	 MyFdKBayyN8dH0PwxYlamRB/AJZ9/tkz0gkBwonRW5PLXpA+UWRcUurEjJHiYNqJds0HW
	 RMpG0kIdaCTRaTlpdN98X7mtAKzeE19qBp1HUpqIJ5wGDELjWnMmlg/Dch85N+DJCxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBn0xx2z;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D47606A331
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D47606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBn0xx2z
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-844a8bf7e25so613569a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361480; x=1797966280; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=sBn0xx2zs2fbXhWXAJX5v0nSNEiD/NMkN3xbOc6IvR/qSNoGk1sPOSY6dIcCWfj4gl
         Ikm55JV5TUgvwFLTabMEktIuVsrauLK7tnKb6M/R2lgjLXI6yG+GpQhuI2aMrolFEzvt
         4U97uwtKJdf5dflpXKUqsTx2MESeCkZRGlD1MKWoApm1QakldIPLoBu37nH5pSEmtyjC
         r45J+ZP+PCb/ZyYyakhy2I66c5kUwlvf9wfivt6Hv8J0bwBNsuf84KbdNIUG4IMaKmkV
         m75pPH+nPRkDSxft1QPBT4/Cbkit3yQI4maaBgOU4HIheOi0fsqEHTN1HmjyJJh9CSgO
         zKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361480; x=1797966280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DzmyO11wjwLisrNsrJYLJ73iuWs59SIccVfd6HWwkHc=;
        b=sKE21Pz7Ix84rZgJ6j+7pOMcMTYwfO9WkVJ9uM0P86Sz4h60cise5/C1cUCo5UtNcm
         RGvMZ1cikWJPLXKjiDAPGGuolu3Kob7Khni49eXK5M0Toe9o1uw7WVQEX9HJgtVC6kUJ
         Wsl6zcQzfneofcIde0qR5WKuZvjvLRB+r2ketKCWu38hv+0EHJXJI99S36M4nqFRVuEs
         SwPDvvxKEUGXGCaSaqPjTKFdfiKcAY0ZOnCJbY/+6y2uAZmU9Y0YCLnZ9iLBDOsNKind
         iOGGghvlc58VUmYpYvq2ir4U7M7TcFleV3kTCdxnhtU5o9LZa/clN8t5OIpQ4092a5Nq
         VF0A==
X-Forwarded-Encrypted: i=1; AL+hErEPT6te5nWYlJqKZ/h5GWvDd/C1TPrPxi+BKaD+jgT9nZdZotTmCZ4LB+p1B7J5Et6GeRQ82iVOhd6otA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIno5fR0Xk5DzR2c2F6rBC9UCpI+ExIUuEFk4wxq7oAOsyLX2S
	d4AxVmLFEc0BAJ/fvUUwwH377gxfVJeL3ttJHsm4mNQk1/9Z/c+vB2lK
X-Gm-Gg: AZFdTZc2Upm0EQ1nHdCSkHXwToAGOAeUmy91bZI0A4/Ews7R1rMyxRcn8jshbSGYcQZ
	HdwvZ1PfUjLFl/TXiWvverTsPNbnx1si2R98sQBNM50a/iyxYiGQcASvDmuYc8VJyjqo/WZGlHD
	H6bnJu9Iyn87G8qFiJhuGeL3MC59JDeRC5ssCPBaBa6V+VEPMGS3s23+m29O6f3URMr8HEuFIsl
	DlQXP7zhJJHdA+mtw0bcKbP4GEt75YtAHnB/C/dPfmcCUG9p/W4kYCdxcyVWE4suIwHIaU7ejpm
	FlvWxHYgCIjr4U+Tx8tgmyNTHjyaV2iPU96R9V8NaN1AOkfdMyHIpWmCgr07x8YLDP6QzSC2QkQ
	xAMSrAWwDLObH1cdmn8dvm0UWMF0yVVZxoa+8C9nUEPwBKaJvV4B2yPNjxS6tI9sb5s3AjmSCOq
	yQHMfWGQ9OABEHFifu34BOW2rPyjQ1s3PoBLPLou5k3wFFSBaR5/jVOfx8apsPu0gUljVLyIEef
	UWv8xBg3UREra+3leAc0rNo6BQyVWpIC/MCNDAI9dmrmMkuwedroiLMda6OjkOFmlnn+T51cydA
	zvDaylySTV7C2aMI6cZcM/LQHk9NShBHmzcYTNCtzh21C5xhmXbd/s4ZAT+vjNtOm31j+GgiG9H
	voFAajGKn7uCdtUP1IyIPvRe3EGRuLnrnCGd0YaRq0ylX/IyN2ciFuBL64ATDdGRDGS+Otd8a+3
	J+6z7jJJx/1n7ZaR0iB082KusR0Y8KpMLI3qEY1onVGN7/RGzYRLi0Aavei1DNPnclx6uOdz5d1
	Zw2
X-Received: by 2002:a05:6830:2546:b0:862:e9e6:6297 with SMTP id 46e09a7af769-866197092a7mr234004a34.18.1797361480093;
        Tue, 15 Dec 2026 11:04:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:31 -0700
Subject: [PATCH net-next v6 3/7] net: stmmac: dwmac-sun8i: align EMAC_RX_MD
 with tabs
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-3-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Use tabs to align the receive mode bit with the receive error and
threshold definitions in the same register.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index 90acbec394d4..c5b65b76abd0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -196,7 +196,7 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 #define EMAC_FRM_FLT_MULTICAST          BIT(16)
 
 /* Used in RX_CTL1*/
-#define EMAC_RX_MD              BIT(1)
+#define EMAC_RX_MD		BIT(1)
 #define EMAC_RX_ERR_FRM		BIT(3)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
 #define EMAC_RX_TH_32		0

-- 
2.53.0


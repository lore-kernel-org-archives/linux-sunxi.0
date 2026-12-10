Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894636;
	b=E0xQDgl6eRxYlt+XTdFkGzF3jQFvxFw3yEd75Yf8RYo44IsaUBhiuCecopwboD6tfRSM
	 +Wrt3d/AszVDJq0ZnZa5ANjJc5xt6do18VH0gL3S1grVMX0n9FVG3nT0M6yXKyoMXRvyJ
	 Z+i1ZID1cJ+V7X3JMO07bl6LwgtpP9slQ5CDYRaIjaLbKP9AS5UvzmedM8SEXn8C6NUhH
	 rmpkXkU84H8ar5vG5vmfkRVANrcumlmk+QF2JaoaoXuATUxl1iHPNehISQrn/LtHpUdwF
	 jkih54ZGqFzXc7aDR7AoqBHC0c2gUW6QD1UGOMqFHxDD3eo0Xw8L24F78iOoxDHuCiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
	b=TcmTcraP3xIJ2Bu19cZFYznt8+RE/8TnLX+k2By7LET3dBZKGLyX4IbdrjkeqvMDvT74
	 p/sXXBo6Etax/HzbHydy+W5yF/k7pQhUYSCBXGpGAWMUNs8EaeblO9qQrZIg9aXlajOYo
	 OquZL4CEk6hcyoWRJJdpgBI0YDYhsaGbeL58MH+cwKBZtsFbfPr7UX+Kj1qeOjxUmYBIm
	 pjdkz6rUnLKhRlJOmU2FYPDozBatS08zG8Up4tuYjLKu1VJ0HdrvdY7f0Y99MiEWZ3lKe
	 Xo52TZk9eT30E+QKq0rgB4Inhgf/PjVTe7plgUu/6BRfltmcOclWk2vH7mk/yzH57bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpDWIwzU;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD89606A698
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD89606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpDWIwzU
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8633b750a12so978893a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894634; x=1797499434; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=SpDWIwzUnr5A1+9c7CMjzW6saBjnUD+9TBmYKL3rGktgQaONju70e8sB+bAslXJdpM
         RF1nUFPBuZQVr0biTJpXs/SAwZgRyPI84mB4KA7D4cNu4KOFDFrTxz0oFCOlj2SxbmCd
         W1gbOznU4AOccYL+rI1UhwQzmE+zKr1oWZH8ZrAtBSeDPlTM3sHjmyOhSQPkcHCFJJAD
         qqt0cd4sbXPCtC8YFpndsFm3fdWK+/hnkZEkB/UM9Y7dvcTrLHRRcjfovMGdgGy5Aelc
         5oZXvZ+GDY4stQNrgLZVbMzblXMtxUi1ur6soej+cjVTo3CMF4E2y2VLektqVgp54giT
         jnQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894634; x=1797499434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=qDMMJcd27L2GpIlTwiJ726gsl4YMVQBFBWdMLrdDx/LcGXSMMuVhQy5IGySdHL/gZt
         iz9ZffTE8PmBVjE5/FnmGaK1oGry8843Yfvr9odjNImmGZjymDb5pN2FhMsVtEyOsvEg
         Vjyq898b+StfJdS6W4g4ShoMLrjDIblbAqp4/fpL6LtrNOSUZKetH7VHbBTT5HCch6fY
         aCmVZAcvftLkJj9WGOfAy1/X+xaYA0Aqa0HgB6KzIZ3qLVMmHLDEUiafGtcph1tDc5iO
         Z4c/T1TmMWEAuWtNxYTJWfoUc0o/rDbEsTo8uUuZApQRApiUMfEa2l8ZjhDWHN7LS1je
         e9WA==
X-Forwarded-Encrypted: i=1; AL+hErHJg2E1pbIjVV5tb2/xXsm+VEm4wivnmrIywFKckJQ5/NV0ObyB5uQ1gb7Nr7vUTgSzugKdta7lY+JRcw==@lists.linux.dev
X-Gm-Message-State: APuU4Z85cQtM8uzIoLQ7eh14zGje/i5MHQZPNHQRAd6vaLjLvzwy3bMh
	YgEF/jkUg0nG9NEndAJ1zDyTuMtNOMg3VNCdpFT1VwWflHOY1rncBtQc
X-Gm-Gg: AZFdTZeeNEP9ETm3vHoDOeEsfcbV7WxajI4LiR1Nsz81liAvq0QxjSJiuehy7QYKDNZ
	KzEW/31ozsmiwiIwkxGn0AkiN5s2Zhq/hCdllx079Sq5RhrtnkHJzQFt6V5U81iUO3P9U3T3JWY
	3CDAK8ndqPxpN7weZzNK8wJmwqNqNjS6WnzYQSrT9P2NDZCzIEMP8n6P6mKCOSldKrG+lQvxeFu
	n3LRibEPwR/h7aKXj4BG35q0DCBiacJibcr3bUP23FPlvq8tvlxdZfg7ZOxsq+U8ncK44c6WMf6
	ZOzWOC/iceX6IYb0D8hT3LLAm6qiY3o11s8w6AGm5HjxuGTwZb7bw5ivF4pGYcyBtBRiikWfhBn
	tYF9KH3380W11ii0gCcq0qC86WE9KmUSYtXC6OjhbiwF8WOJQwZzUH1OHh5C6vpLRY47XIBjYL7
	ZgA3JRY6oDxjqIRQDzO2/ALlBI6nvAxPuX4Oqdw4cmrkth2BoQv6BqWs0M+/l9z8KBudn5VVvvz
	JDoee04HCemibfc3t0yGZ19FU11nV33VHUJ2L7Qr7kbQGoqppKPmGRimd9NOxyZvbwhwjJeFyPs
	99ufZ/c3k+q6QIwjEE6L7xilk2a5Ig4rxeEuMvcfKpW1X6AMMFKWYV/XzSKyTDW+ivHXawyTcn5
	lvQu79HaKf9rGYkAl30v85aJA2nfRxvi7CqSCyorCCqe+ATCU7alNWCCqWWyLJaP4SXEH+qC/YH
	6LdakKVsuy8tggJaQM5ds3CL6koMUjOd4bG+pp3vZqlQvRzpR7PJQsXkFzyNd1UUrcaIZTNJrkO
	sQ=
X-Received: by 2002:a05:6830:6815:b0:864:5046:a40c with SMTP id 46e09a7af769-8645046a4c0mr1336632a34.30.1796894634363;
        Thu, 10 Dec 2026 01:23:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:03 -0700
Subject: [PATCH v11 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-4-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0


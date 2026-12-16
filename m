Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391750;
	b=YmW9+YkFMQzurbDbKisPOGis7UFmXZ6roYgW9GGD7WyJG7HJnXO9WQ5xwbGIhJGtrd+Z
	 OwKDA51dqN6bx7kLCMasgXxhUMyEhc8a73s39FvWSUBFZuAiEI6Pz2H9IXtwFTYQE+PsG
	 lDK8uGNgjwf2JMbk/ZZXRVZbFEMqht9SMfAdWHifCBxvoG1Ickvl1SKNaXBzIfl2CxRoi
	 6Iks6OtXEl3R8eDo8WfkHWrgvjOtslrdEwShd9++ICQVya8YiuaSOXDse1b/IlU8p6Lwq
	 qR+tx6yJNe9+i5/n95uSmmF4yC5HNlv4uBg3W0hh4L5tuBbaK1P1nzo1WsXfMX+7Cng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
	b=AxbNRaa2oDBdiRVkzR4HU0OFrXWE+NGhJhUQQQ7jBpR3kDecPBKBULx5Qx9Djuva8H3Y
	 K2CzEHzyVTZPMscy5atJZ6XcR7owfqmCchk1h8wpRE3tmDjIKPDpSw+8fUoCFk37qFdhE
	 xDjaQ25ClzOhYdEExg2DEyleB2fBmD0QtdLSGdo1QwU49PNG32Jp0G0T9xYsGpRhJMc8p
	 WCqwpO03ENAhwT17X5RyIVPDMItZz0lwNNAlXSEqDkLaH+RH6vSFpw2vsPcSqgM/7Nyzi
	 2GX5lDJhlY0Tk+wKwTp/gscsgUJwHc9wIt2vVi2aUP+uIMx1w4YvqPZJw+Nn1q8YGFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+xsdj++;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C90606A684
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C90606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+xsdj++
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-85a5455bd3cso882102a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391749; x=1797996549; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=a+xsdj++eWDIozjG99T/2jqEHFyhfr+s8guIOsdL9W6BHI5gPUgIy0Dfw6uJHydSFl
         /fObasbW5+vIyZsh3RXV+GsY14fqqnuIyCY9HLSjVrOZv9QG2BUBv7ZebkwXwxGIt217
         A4oRoQmLigZx/7ueQNqfZFU6rnKJRHoWam1ApKJX9RbyYKzgpX2mNdO+69QoSEh0A5NQ
         v2Snv1uuZWKzscf4jKF672BU0u4+fI1svMR60oIF8v7VOBv7oIJ2yLXALa8UimWn314z
         pNieS9zPytXpdlQpTJYiXVHyC+vWzPTSLqEHwXKsZt/qeQKo51iuT46ObjR4wG+V45fy
         GcZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391749; x=1797996549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=siaH5KCy41ymMd4y3w4VA11pZbqe0MV8s8YURCHilf2lanOom/6I2TvIr4CzD5V8bx
         GTM8+SrkMKDKFSVjOKDuyNUXK63k7Qptz9M3lSrjU6AiO8qvl+vn3L1INtAILYy2eRlv
         5Bv6YQHMebJARjRgFRAfx1nX5BI6o2I5RRelPGlIgxDsbOwSfQS5r2d2qpJH8FgzAjsY
         UgQGfUh0NRDcUZW1rFRJ3+nsc/+4Jm6vDsSgkiABx+Xj1INgKoSbKP0LSGoafXuE4A26
         JhoYTkyERGaTu+M6OFXkFPiJdV6/FXMyMY3Ykswvma3rOKcM/azGMf4K7uVZIZ/fpERv
         WZow==
X-Forwarded-Encrypted: i=1; AL+hErHTLXYCTjsklBQKLgJ49NfRWcK+Hqupw0sbVerq9JFqnRicRnFMo5PgTFWiqepyr3mraKOHKnNv9LxMnw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGW3CXQ3opF5wG+ZWSaKypSLQ6U+f4lqJ6uMZcQBBIbeu/s58e/
	0rvI9Jb3YPnVrKINr80Gznxzkict06AbpDDtuDv+Q+fj4hPuoD1x9vhmaJovfLJB9Wg=
X-Gm-Gg: AZFdTZfgY9RwylQG/XMU7V5ZG3qO8J2YG6F99CIOUfVWFS2uK6iyPJa/QqrSPOKfnTH
	j1Eth0/A+McaTZKGWrJ+dFXk3EL9R5sWGG/nfx+7p0GrhlcsQK01xbcM/1mhgymu3JrAGdxi5Ot
	FkvOcH2hH5gAWLo5NSeJZDj2HeLT3T4+VUoGHr8ZgZbidtS5RF6WhcjipbiV6kRZrtFS5JDtbCg
	NCABvZ2SZocc8mbOoru/vNUYpQHiVBgUCu/piUy7p93fTzBQhH82rRD4Z/RGcsWdJ1fcTlcFCn6
	BLqpAtM0QtfYcXxiefqhF5LrwdaCV4YETCMEfFZ0DI4rG41g8PQ0+NVOvPaSG5jWUl0x3sL/DGw
	A9xVtIF60NMRJ8Cfj5FGIFGE3xTRAxom+MlCkaOgLIOzk+ntzpLVOZpAy8M4SKPQU+YmhRUMEqG
	TGT/jOtZhgHwuJIUzcFombFbDGo4yKO2tqjCzReTTjwKfHVOkNLkez8miAaaSY0RYc+ic4mWjYJ
	9sVinODkLQnFOzFpuqdm9Dw1KuJ+cwZpLtVqs28Tb+73AfzL2ugG6XnG+3YgDlBm+BEuqECtDWg
	uJ7qnXGuj3b4ONbHjTwGJTSjiYjuuK8mpnBfjVNMZX8c/PrFvFcVqHV60ZtcCP5l1/qOadqFxHx
	wI5RQNg1DzxKbbWc8e1woH+sH4ZGwAa/q7N/9U91M48xBI47jhJLGQmE8T8ny0E5MjxbT+trTaS
	g+Wmh8vni4wPQWXo4Tw/uGba0yc92Uo9JfmL0aLoiayqDQldAUIMLpfKyRuh2mW4GyjL7mXmxOi
	VU=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-8661cc8ee3fmr651927a34.20.1797391749234;
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:59 -0700
Subject: [PATCH v14 02/13] serial: 8250_mxpcie: bound the RX trigger by the
 hardware FIFO size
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-2-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If TIOCSSERIAL raises the configured FIFO size above 128 bytes, a
write to rx_trig_bytes can select a threshold the MUEx50 receive FIFO
can never reach.

The driver checks only port->fifosize, which uart_set_info() can replace
with the user-supplied xmit_fifo_size. Check the physical FIFO depth as
well as the configured size before writing RTL or updating the cached
trigger.

Fixes: 4412f9d0df9d ("serial: 8250_mxpcie: implement rx_trig_bytes callbacks via MUEx50 RTL")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mxpcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3be75d2da1e0 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -261,7 +262,7 @@ static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);

-- 
2.53.0


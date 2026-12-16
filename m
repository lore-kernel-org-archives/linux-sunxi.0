Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391755;
	b=nX182C4Y+g5lAjtmrdF7Xib2HBPRFqggGgY7pwO9AANbgOtDNgdAQTX3trLz7IpwSYeC
	 0ea0G3Dka7BQODYWj5EokzLFJnwUZui8iPDUmRm13amcOln4Wpeyaisd988HVaP6LcDyj
	 dd+9aKAZ+QPTkkJ+RI0A7rgo4s+a8YEBS+f1qZijfpqX9z7XEJyobgdAAgd8idCnxlnJe
	 xFtfFGox0btMC7CXtSlfUV7+5JegkvFAwcfcVxQxvJt8KWlnP9ELOSVGkDqt0H0M48vUn
	 Yi3baojdLhzM1H5Jg4WjgtwipXxzOMypQLoKzg2f7czCBkP697RJPxkG9cT4pUnfbyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
	b=Ek+mt+zF82HYSKUe9XN2JQqVyRVvwZmd8z/q6mOGXAYI8X/VxFxY5N3EG1JFdUb9ppCq
	 NxY+OrCeKExfUUI0RT6ArUyvAbm5G+lrVseRiBgSP3mwtBRmm7KM45tn/m4TPc3ciVB+Z
	 LrY7FJpupEXrWESh9t3Kdw3TZrwRR8h/ogZM3TP/A7k1Y+Q8YxXz60Vg2RMDclCTmqk2J
	 tUsGlWLp8GPU1TQb3p9dEXHgc329dGVFxaUztTpDF3VptgVZXsiiVBktzlg8rXmE6pHWU
	 hNTgj42AOQMX2ZJVoNnD28ZWGhpwzSd3ynt7K1kz68LrNCn17627RZF46J0efNbftkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5kFgh4x;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28D2606A324
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28D2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5kFgh4x
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b7b706946so700510eaf.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391754; x=1797996554; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=c5kFgh4xEq/dEFDCZO9Ct2Slac/kYhkQlH0sJ7LN1bxNOVbEYPjjvu3ZOV8BTWb7U6
         6KUezRaIneuwvPMQyViG8Vswe4CZfLldKddquQ3j2jzahl977wrWQ6MjaN3WlgKQLlEf
         r+0xC6YL7OoI3zdVOMrny7sK+wwAtCy0nrAwtGKKDSo+PhJlZ2iVEXq3ACxlJqpfGOi9
         luOPWNUcBaFh3in8GQZ1SmiDQvJgYxpqKpMpzn65UQwEDwIVk3MnsDBhtviOoOsSZla3
         k344+oOIQIoFvpRCg8i1icGPYEATi1my7SLqIxjzwn1uCSjMOq91t3iEW7okNULpYorp
         rmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391754; x=1797996554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECjmxlE9Ar95gxib0tLXdF8AlHXSCsDT87wB0r09olM=;
        b=gxum3OZ2F4NCov8wcS5qv7A6StQquNLQA46UdlpqhVxId3+qe2DOLtYeyqtwwWTUZs
         cpSEo3GqZWnh9ihLTji2TzPCQ0mxLBk3YFFbaMMnQLRuhIAGeXUiqbG352wi2Hu30zgC
         5F5uRQXW1R1jjJvpXcfbwsIZwQrEsf3PVwvRqodKY8gyN5VDiZ2+itd3CQHvJAYYd3c3
         h2/0Fe8R58MIhlOlDWBblQHWpWDcE9ZNJ5/ZOmawBkaFI86yHTEkPfz41Y77gk/MZZqR
         1AJ+5a7+26rWYvWXf5zfra2tMXlq2xlfu9PGuQNTv11KH/GvMQYs/6j7DUYU9tivbZAw
         CA/w==
X-Forwarded-Encrypted: i=1; AL+hErE1hglYK3cbPH61svthsduWNibWwBZKK5zez+tsbQuHQ28jedPtxl6NH4VZpL+NHoh8stG7DFswxGrMBw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHTTRj1Rk0XPOGxPi+oz/JdXq8coBmcfLX8pcI+AcGWu+mMFLtz
	JEO9fOlhZfBZtiBOXC0clLY7QeQ8g3/pb+jGIJolN04hTZni02QfW2GhNcjTPKXt0d8=
X-Gm-Gg: AZFdTZc7IyGkAjGy5pUxfyoSFmHKzGKqPdmDLWVhO9gc5wjJQWVI+ktmwyiQt8Ntz4d
	SqJZQsVlWzGs0/sh/eMIwXqWqL668/NAdvPY1WT0YQUKI7CyjduJlNRuKbSC7rtxqx+xEEZ0Oy/
	3ZOkweVfqadLCVgmdOnAYBjpAtES3gH6NpABhLsDE4VU3pYSL8KkWDbZQxM5BsFu+NL+i+pLbgb
	+OC0Cvv0N/BJFcSiTg+/d3XAkJnoA9GpUGFpfPVMLnYjNEuC1Z8MX660IOBV81BeeGNgA8zrWri
	F4Hmxv5h4NBypnfJvq6z5BRQPwzPElpKTVsjB9YH1FGCbhiHjGmITKZMzpc0LgNRbBL/DNHohXY
	dWXlDAStHkTrwQ/I8yMQyRwNeouXCGSOqmSXQ02vIXuEI2OlkISKkLKApwp5XhdDSyV8knkKoOo
	eL4Zy2tF+cfk7W7Q9tCsm/sQfWbtldaAEeK/RnisNSLe89LdVYnAfxa2QMHGTbDhOcEAVOI8i8e
	SzsQZRWLmRJQ82jZRiv7elD/SzfeQLMDqpxt9TCmIMC1No3rEzZGUlHfoTWBI8T/g/46/kzvFXz
	cQiRVChzygZoR6jgy4w/i45ofr5X3IdNRB77Dh9G+ncZqCDOdg5fiEidXvZshPlJpQ22Glti6j2
	UDc5GdPKMoReCNuFOmzfe670HtFczs/c7HXrlRejPnnLluT7Wb5uLaqgAs/t3gK2ggsctD7spuA
	rjh36XtFYUKMR0GA7mPHi1kE+cYR/341R09bjbbtXHP3YnwCQhwynNX8uTjGkzW0isV7c1IVIcB
	po=
X-Received: by 2002:a05:6820:4a14:b0:71d:ffa0:b7da with SMTP id 006d021491bc7-71ff1e307f5mr585245eaf.30.1797391753926;
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:03 -0700
Subject: [PATCH v14 06/13] serial: 8250: share the RX trigger conversion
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-6-5236b215cfdb@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1da89dece800..a546c2c09807 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -74,6 +74,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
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
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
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

